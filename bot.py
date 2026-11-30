from __future__ import annotations

import itertools
import math
import sys
from collections import deque
from dataclasses import dataclass

DIRS: tuple[tuple[int, int], ...] = (
    (0, -1),  # North
    (1, 0),   # East
    (0, 1),   # South
    (-1, 0),  # West
)


@dataclass(frozen=True)
class Pos:
    x: int
    y: int

    def manhattan(self, other: Pos) -> int:
        return abs(self.x - other.x) + abs(self.y - other.y)


@dataclass(frozen=True)
class RoleStats:
    name: str
    max_hp: int
    atk: int


ROLE_STATS: dict[str, RoleStats] = {
    "FIGHTER": RoleStats("FIGHTER", max_hp=36, atk=9),
    "MAGE": RoleStats("MAGE", max_hp=22, atk=4),
    "CLERIC": RoleStats("CLERIC", max_hp=28, atk=6),
}


@dataclass(frozen=True)
class Hero:
    id: int
    owner: int  # 0 = mine, 1 = opponent
    role: str
    pos: Pos
    hp: int
    cooldown: int

    @property
    def stats(self) -> RoleStats:
        return ROLE_STATS[self.role]


@dataclass(frozen=True)
class Relic:
    id: int
    pos: Pos
    value: int
    guardian_hp: int


@dataclass(frozen=True)
class GameConfig:
    width: int
    height: int
    league_level: int


@dataclass(frozen=True)
class TurnState:
    grid: tuple[str, ...]
    my_heroes: tuple[Hero, ...]
    opp_heroes: tuple[Hero, ...]
    relics: tuple[Relic, ...]


def is_walkable(pos: Pos, grid: tuple[str, ...], width: int, height: int) -> bool:
    return 0 <= pos.x < width and 0 <= pos.y < height and grid[pos.y][pos.x] == "."


def walkable_neighbors(
    pos: Pos, grid: tuple[str, ...], width: int, height: int
) -> list[Pos]:
    result: list[Pos] = []
    for dx, dy in DIRS:
        nxt = Pos(pos.x + dx, pos.y + dy)
        if is_walkable(nxt, grid, width, height):
            result.append(nxt)
    return result


def bfs_distances(
    start: Pos, grid: tuple[str, ...], width: int, height: int
) -> dict[Pos, int]:
    dist: dict[Pos, int] = {start: 0}
    queue: deque[Pos] = deque([start])
    while queue:
        cur = queue.popleft()
        nd = dist[cur] + 1
        for nxt in walkable_neighbors(cur, grid, width, height):
            if nxt not in dist:
                dist[nxt] = nd
                queue.append(nxt)
    return dist


def referee_next_step(
    start: Pos, target: Pos, grid: tuple[str, ...], width: int, height: int
) -> Pos:
    """Exact mirror of Referee.nextStep(sx, sy, tx, ty)."""
    if start == target:
        return start
    dist: dict[Pos, int] = {start: 0}
    first: dict[Pos, Pos] = {}
    queue: deque[Pos] = deque([start])
    best = start
    best_m = start.manhattan(target)

    while queue:
        cur = queue.popleft()
        if cur == target:
            return first[cur]
        for nxt in walkable_neighbors(cur, grid, width, height):
            if nxt not in dist:
                dist[nxt] = dist[cur] + 1
                first_step = nxt if cur == start else first[cur]
                first[nxt] = first_step
                queue.append(nxt)
                m = nxt.manhattan(target)
                if m < best_m:
                    best_m = m
                    best = first_step
    return best


def predict_enemy_positions(state: TurnState, cfg: GameConfig) -> dict[int, Pos]:
    """Predict each enemy hero's 1-step movement toward closest relic or friendly hero."""
    desired: dict[int, Pos] = {}
    for enemy in state.opp_heroes:
        target = enemy.pos
        if state.relics:
            best_r = min(
                state.relics, key=lambda r: (enemy.pos.manhattan(r.pos), r.id)
            )
            target = best_r.pos
        elif state.my_heroes:
            best_h = min(
                state.my_heroes, key=lambda h: (enemy.pos.manhattan(h.pos), h.hp)
            )
            target = best_h.pos
        desired[enemy.id] = referee_next_step(
            enemy.pos, target, state.grid, cfg.width, cfg.height
        )

    enemies = list(state.opp_heroes)
    changed = True
    while changed:
        changed = False
        for i in range(len(enemies)):
            e1 = enemies[i]
            p1 = desired[e1.id]
            for j in range(i + 1, len(enemies)):
                e2 = enemies[j]
                p2 = desired[e2.id]
                swap = p1 == e2.pos and p2 == e1.pos
                if p1 == p2 or swap:
                    if p1 != e1.pos:
                        desired[e1.id] = e1.pos
                        p1 = e1.pos
                        changed = True
                    if p2 != e2.pos:
                        desired[e2.id] = e2.pos
                        changed = True
    return desired


def pick_focus_enemy(
    state: TurnState, anchor_pos: Pos, dist_maps: dict[Pos, dict[Pos, int]]
) -> Hero | None:
    if not state.opp_heroes:
        return None
    a_dist = dist_maps[anchor_pos]

    def score(enemy: Hero) -> tuple[float, int, int]:
        d = a_dist.get(enemy.pos, enemy.pos.manhattan(anchor_pos))
        role_prio = 0 if enemy.role == "MAGE" else (1 if enemy.role == "CLERIC" else 2)
        return (d * 2.1 + enemy.hp * 0.65 + role_prio * 1.5, enemy.hp, enemy.id)

    return min(state.opp_heroes, key=score)


def assign_relics(
    state: TurnState,
    cfg: GameConfig,
    dist_maps: dict[Pos, dict[Pos, int]],
) -> dict[int, Relic]:
    """Assign each relic to at most one hero cleanly, balancing race speed and safety."""
    if not state.relics or not state.my_heroes:
        return {}

    opp_min_dist: dict[int, int] = {
        r.id: min((dist_maps[r.pos].get(e.pos, 99) for e in state.opp_heroes), default=99)
        for r in state.relics
    }

    def pair_value(hero: Hero, relic: Relic) -> float:
        d = dist_maps[relic.pos].get(hero.pos, 99)
        if d >= 90:
            return -1e6

        guard_turns = (
            math.ceil(relic.guardian_hp / hero.stats.atk) if relic.guardian_hp > 0 else 0
        )
        role_fit = 0.0
        if relic.guardian_hp > 0:
            if hero.role == "FIGHTER":
                role_fit = 8.0
            elif hero.role == "CLERIC":
                role_fit = 1.0
            elif hero.role == "MAGE":
                role_fit = 3.0 if hero.cooldown == 0 else -6.0

        enemy_d = opp_min_dist[relic.id]
        contest_bonus = 0.0
        if d < enemy_d:
            contest_bonus = 10.0
        elif d == enemy_d:
            contest_bonus = 4.0
        elif relic.guardian_hp == 0 and d > enemy_d + 1:
            # Unguarded relic is likely already lost; don't run across the map for nothing.
            contest_bonus = -relic.value * 0.65

        # In Wood 3 (leagueLevel == 3), avoid sending Fighters wandering far if brawl started.
        if cfg.league_level == 3 and any(hero.pos.manhattan(e.pos) <= 3 for e in state.opp_heroes):
            if d >= 3:
                return -10.0

        guardian_bonus = 10.0 if relic.guardian_hp > 0 else 0.0
        return (
            relic.value
            + guardian_bonus
            + role_fit
            + contest_bonus
            - d * 3.1
            - guard_turns * 2.0
        )

    heroes = list(state.my_heroes)
    relics = list(state.relics)
    best_total = -1e9
    best_assign: dict[int, Relic] = {}

    max_assign = min(len(heroes), len(relics))
    for k in range(1, max_assign + 1):
        for hero_subset in itertools.combinations(range(len(heroes)), k):
            for relic_perm in itertools.permutations(range(len(relics)), k):
                total = 0.0
                valid = True
                for hi, ri in zip(hero_subset, relic_perm):
                    val = pair_value(heroes[hi], relics[ri])
                    if val <= 0:
                        valid = False
                        break
                    total += val
                if valid and total > best_total:
                    best_total = total
                    best_assign = {
                        heroes[hi].id: relics[ri]
                        for hi, ri in zip(hero_subset, relic_perm)
                    }

    # Spare Mage with Fireball or Cleric can support guarded relic / injured ally
    if len(best_assign) < len(heroes):
        assigned_rids = {r.id for r in best_assign.values()}
        for h in heroes:
            if h.id in best_assign:
                continue
            if h.role == "MAGE":
                guarded = [r for r in relics if r.id in assigned_rids and r.guardian_hp > 0]
                if guarded:
                    closest_g = min(guarded, key=lambda r: dist_maps[r.pos].get(h.pos, 99))
                    if dist_maps[closest_g.pos].get(h.pos, 99) <= 5:
                        best_assign[h.id] = closest_g

    return best_assign


def choose_mage_goal(
    mage: Hero,
    focus: Hero,
    state: TurnState,
    cfg: GameConfig,
) -> Pos:
    """Keep Mage in Fireball range (2-3) while kiting away from melee Fighters."""
    opp_fighters = [e for e in state.opp_heroes if e.role == "FIGHTER"]
    cur_danger = any(f.pos.manhattan(mage.pos) <= 1 for f in opp_fighters)
    if cur_danger and (mage.cooldown > 0 or mage.hp <= 15):
        opts = walkable_neighbors(mage.pos, state.grid, cfg.width, cfg.height)
        if opts:
            return max(
                opts,
                key=lambda p: (
                    min(p.manhattan(f.pos) for f in opp_fighters),
                    -abs(p.manhattan(focus.pos) - 2),
                ),
            )
    d = mage.pos.manhattan(focus.pos)
    if 2 <= d <= 3 and not cur_danger:
        return mage.pos
    return focus.pos


def assign_goals(
    state: TurnState,
    cfg: GameConfig,
    dist_maps: dict[Pos, dict[Pos, int]],
) -> tuple[dict[int, Pos], set[int]]:
    """Combine optimal Relic collection with coordinated squad combat."""
    if not state.my_heroes:
        return {}, set()

    anchor = max(
        state.my_heroes, key=lambda h: (1 if h.role == "FIGHTER" else 0, h.hp)
    )
    relic_assign = assign_relics(state, cfg, dist_maps)
    goals: dict[int, Pos] = {}
    relic_collectors: set[int] = set(relic_assign.keys())

    focus = pick_focus_enemy(state, anchor.pos, dist_maps)

    for h in state.my_heroes:
        # Urgent Cleric rescue overrides far side-quests
        if (
            cfg.league_level <= 2
            and h.role == "CLERIC"
            and h.cooldown <= 1
        ):
            wounded = [a for a in state.my_heroes if a.hp <= a.stats.max_hp - 9]
            if wounded:
                needy = min(wounded, key=lambda a: (a.hp, dist_maps[h.pos].get(a.pos, 99)))
                if h.pos.manhattan(needy.pos) > 3:
                    goals[h.id] = needy.pos
                    relic_collectors.discard(h.id)
                    continue

        if h.id in relic_assign:
            goals[h.id] = relic_assign[h.id].pos
            continue

        if focus is None:
            if state.relics:
                closest_r = min(
                    state.relics, key=lambda r: dist_maps[r.pos].get(h.pos, 99)
                )
                goals[h.id] = closest_r.pos
                relic_collectors.add(h.id)
            else:
                goals[h.id] = Pos(cfg.width // 2, cfg.height // 2)
        elif h.role == "MAGE" and cfg.league_level <= 2:
            goals[h.id] = choose_mage_goal(h, focus, state, cfg)
        elif h.role == "CLERIC" and cfg.league_level <= 2 and h.pos.manhattan(anchor.pos) > 3:
            goals[h.id] = anchor.pos
        else:
            goals[h.id] = focus.pos

    return goals, relic_collectors


def plan_moves(
    state: TurnState,
    cfg: GameConfig,
    goals: dict[int, Pos],
    relic_collectors: set[int],
    dist_maps: dict[Pos, dict[Pos, int]],
    enemy_pred: dict[int, Pos],
) -> dict[int, Pos]:
    """Plan collision-free 1-step movements avoiding deadlocks and unsafe Mage tiles."""
    heroes_ordered = sorted(
        state.my_heroes,
        key=lambda h: (
            0 if h.role == "FIGHTER" else 1,
            dist_maps[goals[h.id]].get(h.pos, 99),
            h.id,
        ),
    )

    reserved_dests: set[Pos] = set()
    planned_step: dict[int, Pos] = {}
    opp_fighters = [e for e in state.opp_heroes if e.role == "FIGHTER"]
    enemy_pred_tiles = set(enemy_pred.values())

    for idx, h in enumerate(heroes_ordered):
        goal = goals[h.id]
        goal_dist = dist_maps[goal]
        desired = referee_next_step(h.pos, goal, state.grid, cfg.width, cfg.height)

        friendly_conflict = desired in reserved_dests or any(
            planned_step[other.id] == h.pos and desired == other.pos
            for other in heroes_ordered[:idx]
        )

        # Head-on collision / tile swap with predicted enemy movement (including on Relics).
        enemy_bounce = (
            desired != h.pos and desired in enemy_pred_tiles
        ) or any(
            enemy_pred[e.id] == h.pos and desired == e.pos for e in state.opp_heroes
        )

        # Mage avoids stepping adjacent to a healthy enemy Fighter unless claiming an unguarded Relic.
        stepping_on_free_relic = any(
            r.pos == desired and r.guardian_hp == 0 for r in state.relics
        )
        mage_unsafe = (
            cfg.league_level <= 2
            and h.role == "MAGE"
            and not stepping_on_free_relic
            and any(
                (desired.manhattan(f.pos) <= 1 or desired.manhattan(enemy_pred.get(f.id, f.pos)) <= 1)
                and f.hp > 8
                for f in opp_fighters
            )
        )

        # Free first-strike SLASH: if holding puts us adjacent to `enemy_pred`, enemy doesn't
        # predict our hold and forfeits SLASH on that turn while we SLASH them!
        free_first_strike_wait = (
            h.role == "FIGHTER"
            and enemy_bounce
            and not stepping_on_free_relic
            and h.pos not in reserved_dests
            and any(h.pos.manhattan(enemy_pred[e.id]) <= 1 for e in state.opp_heroes)
        )
        if free_first_strike_wait:
            planned_step[h.id] = h.pos
            reserved_dests.add(h.pos)
            continue

        if not friendly_conflict and not enemy_bounce and not mage_unsafe:
            planned_step[h.id] = desired
            reserved_dests.add(desired)
            continue

        candidates = walkable_neighbors(h.pos, state.grid, cfg.width, cfg.height) + [h.pos]
        valid: list[Pos] = []
        for cand in candidates:
            if cand in reserved_dests:
                continue
            swap_hit = any(
                planned_step[other.id] == h.pos and cand == other.pos
                for other in heroes_ordered[:idx]
            )
            if not swap_hit:
                valid.append(cand)

        if not valid:
            chosen = h.pos
        else:
            def effective_enemy_pos(e: Hero) -> Pos:
                ep = enemy_pred.get(e.id, e.pos)
                return e.pos if ep in reserved_dests else ep

            def step_rank(p: Pos) -> tuple[int, int, int, int, int]:
                e_bounce = (
                    1
                    if (
                        (p != h.pos and p in enemy_pred_tiles)
                        or any(enemy_pred[e.id] == h.pos and p == e.pos for e in state.opp_heroes)
                    )
                    else 0
                )
                on_free_r = any(r.pos == p and r.guardian_hp == 0 for r in state.relics)
                danger = (
                    1
                    if (
                        cfg.league_level <= 2
                        and h.role == "MAGE"
                        and not on_free_r
                        and any(
                            (p.manhattan(f.pos) <= 1 or p.manhattan(effective_enemy_pos(f)) <= 1)
                            and f.hp > 8
                            for f in opp_fighters
                        )
                    )
                    else 0
                )
                adj_enemy_bonus = (
                    0
                    if any(
                        p.manhattan(effective_enemy_pos(e)) <= 1
                        for e in state.opp_heroes
                    )
                    else 1
                )
                stay_pen = 1 if (p == h.pos and p != goal and adj_enemy_bonus == 1) else 0
                return (
                    danger,
                    e_bounce,
                    adj_enemy_bonus if not state.relics or h.role == "FIGHTER" else 0,
                    goal_dist.get(p, 99),
                    stay_pen,
                )

            chosen = min(valid, key=step_rank)

        planned_step[h.id] = chosen
        reserved_dests.add(chosen)

    return planned_step


def friendly_relic_damage_at(
    relic: Relic, my_next: dict[int, Pos], state: TurnState
) -> int:
    return sum(
        h.stats.atk for h in state.my_heroes if my_next[h.id].manhattan(relic.pos) <= 1
    )


def choose_fireball_target(
    mage: Hero,
    mage_next: Pos,
    state: TurnState,
    cfg: GameConfig,
    my_next: dict[int, Pos],
    enemy_pred: dict[int, Pos],
) -> Pos | None:
    if cfg.league_level > 2 or mage.cooldown != 0:
        return None

    best_score = 0
    best_cell: Pos | None = None

    for dy in range(-3, 4):
        for dx in range(-3, 4):
            if abs(dx) + abs(dy) > 3:
                continue
            tx, ty = mage_next.x + dx, mage_next.y + dy
            if not (0 <= tx < cfg.width and 0 <= ty < cfg.height):
                continue
            cell = Pos(tx, ty)
            score = 0

            for e in state.opp_heroes:
                ep = enemy_pred.get(e.id, e.pos)
                hit_pred = ep.manhattan(cell) <= 1
                hit_cur = e.pos.manhattan(cell) <= 1
                if hit_pred:
                    score += (
                        38
                        + (30 if e.hp <= 8 else 0)
                        + (6 if e.role in ("MAGE", "CLERIC") else 0)
                    )
                elif hit_cur:
                    score += 14

            for r in state.relics:
                if r.guardian_hp > 0 and r.pos.manhattan(cell) <= 1:
                    if r.guardian_hp <= 8:
                        score += 45
                    else:
                        ally_dmg = friendly_relic_damage_at(r, my_next, state)
                        score += 36 if r.guardian_hp - 8 <= ally_dmg else 18

            if score > best_score or (
                score == best_score
                and best_cell is not None
                and cell.manhattan(mage_next) < best_cell.manhattan(mage_next)
            ):
                best_score = score
                best_cell = cell

    return best_cell if best_score >= 16 else None


def choose_heal_target(
    cleric: Hero,
    cleric_next: Pos,
    state: TurnState,
    cfg: GameConfig,
    my_next: dict[int, Pos],
    enemy_pred: dict[int, Pos],
    can_slash: bool,
    slash_target: Hero | None,
) -> Hero | None:
    if cfg.league_level > 2 or cleric.cooldown != 0:
        return None

    in_range = [
        a for a in state.my_heroes if cleric_next.manhattan(my_next[a.id]) <= 3
    ]
    if not in_range:
        return None

    def heal_priority(ally: Hero) -> tuple[int, int, int]:
        missing = ally.stats.max_hp - ally.hp
        ap = my_next[ally.id]
        threatened = any(
            enemy_pred.get(e.id, e.pos).manhattan(ap) <= 2 or e.pos.manhattan(ap) <= 2
            for e in state.opp_heroes
        )
        urgency = 0 if (missing >= 8 or (ally.hp <= 18 and threatened)) else 1
        return (urgency, -min(10, missing), ally.hp)

    best_ally = min(in_range, key=heal_priority)
    missing = best_ally.stats.max_hp - best_ally.hp

    # Never waste HEAL cooldown on a full-HP party early when combat is looming!
    if missing == 0:
        if state.opp_heroes:
            return None
        return best_ally

    if can_slash and slash_target is not None:
        if slash_target.hp <= cleric.stats.atk:
            return None
        if missing < 8 and best_ally.hp > 18:
            return None
    if missing >= 5 or (missing >= 2 and not state.opp_heroes):
        return best_ally
    return None


def choose_slash_target(
    hero: Hero,
    hero_next: Pos,
    state: TurnState,
    enemy_pred: dict[int, Pos],
) -> Hero | None:
    candidates: list[tuple[tuple[int, int, int, int], Hero]] = []
    for e in state.opp_heroes:
        ep = enemy_pred.get(e.id, e.pos)
        adj_pred = ep.manhattan(hero_next) <= 1
        adj_cur = e.pos.manhattan(hero_next) <= 1
        if not (adj_pred or adj_cur):
            continue
        killable = 0 if e.hp <= hero.stats.atk else 1
        likely_hit = 0 if adj_pred else 1
        role_prio = 0 if e.role == "MAGE" else (1 if e.role == "CLERIC" else 2)
        candidates.append(((likely_hit, killable, e.hp, role_prio), e))

    if not candidates:
        return None
    candidates.sort(key=lambda item: item[0])
    return candidates[0][1]


def choose_guard_target(
    fighter: Hero,
    fighter_next: Pos,
    state: TurnState,
    cfg: GameConfig,
    my_next: dict[int, Pos],
    enemy_pred: dict[int, Pos],
) -> Hero | None:
    if fighter.role != "FIGHTER":
        return None

    # In Wood 1, if Fighter is next to a surviving Undead Guardian, self/ally GUARD cuts
    # counter-attack damage from 4 down to 1!
    surviving_guardian_near = any(
        r.guardian_hp > friendly_relic_damage_at(r, my_next, state)
        and fighter_next.manhattan(r.pos) <= 1
        for r in state.relics
        if r.guardian_hp > 0
    )

    adj_allies = [
        a
        for a in state.my_heroes
        if a.id != fighter.id and fighter_next.manhattan(my_next[a.id]) <= 1
    ]
    if not adj_allies:
        return fighter if surviving_guardian_near else None

    def threat_score(ally: Hero) -> tuple[int, int]:
        ap = my_next[ally.id]
        near = min(
            (
                min(enemy_pred.get(e.id, e.pos).manhattan(ap), e.pos.manhattan(ap))
                for e in state.opp_heroes
            ),
            default=99,
        )
        return (near, ally.hp)

    best_ally = min(adj_allies, key=threat_score)
    min_dist = min(
        (
            min(
                enemy_pred.get(e.id, e.pos).manhattan(fighter_next),
                e.pos.manhattan(fighter_next),
                enemy_pred.get(e.id, e.pos).manhattan(my_next[best_ally.id]),
                e.pos.manhattan(my_next[best_ally.id]),
            )
            for e in state.opp_heroes
        ),
        default=99,
    )
    if min_dist <= 4 or surviving_guardian_near:
        return best_ally
    return None


def plan_turn(cfg: GameConfig, state: TurnState) -> list[str]:
    if not state.my_heroes:
        return ["WAIT"]

    dist_maps: dict[Pos, dict[Pos, int]] = {}
    for h in state.my_heroes:
        if h.pos not in dist_maps:
            dist_maps[h.pos] = bfs_distances(h.pos, state.grid, cfg.width, cfg.height)
    for r in state.relics:
        if r.pos not in dist_maps:
            dist_maps[r.pos] = bfs_distances(r.pos, state.grid, cfg.width, cfg.height)

    goals, relic_collectors = assign_goals(state, cfg, dist_maps)
    for g in goals.values():
        if g not in dist_maps:
            dist_maps[g] = bfs_distances(g, state.grid, cfg.width, cfg.height)

    enemy_pred = predict_enemy_positions(state, cfg)
    my_next = plan_moves(state, cfg, goals, relic_collectors, dist_maps, enemy_pred)

    lines: list[str] = []
    for h in state.my_heroes:
        dest = my_next[h.id]
        move_cmd = "WAIT" if dest == h.pos else f"MOVE {dest.x} {dest.y}"
        slash_target = choose_slash_target(h, dest, state, enemy_pred)

        action_str = ""
        if h.role == "MAGE":
            fb = choose_fireball_target(h, dest, state, cfg, my_next, enemy_pred)
            if fb is not None:
                action_str = f" FIREBALL {fb.x} {fb.y}"
            elif slash_target is not None:
                action_str = f" SLASH {slash_target.id}"
        elif h.role == "CLERIC":
            heal_ally = choose_heal_target(
                h,
                dest,
                state,
                cfg,
                my_next,
                enemy_pred,
                can_slash=(slash_target is not None),
                slash_target=slash_target,
            )
            if heal_ally is not None:
                action_str = f" HEAL {heal_ally.id}"
            elif slash_target is not None:
                action_str = f" SLASH {slash_target.id}"
        else:
            if slash_target is not None:
                action_str = f" SLASH {slash_target.id}"
            else:
                guard_ally = choose_guard_target(h, dest, state, cfg, my_next, enemy_pred)
                if guard_ally is not None:
                    action_str = f" GUARD {guard_ally.id}"

        lines.append(f"{move_cmd}{action_str}")

    return lines


def read_config() -> GameConfig:
    width, height, league_level = map(int, sys.stdin.readline().split())
    return GameConfig(width=width, height=height, league_level=league_level)


def read_turn_state(cfg: GameConfig) -> TurnState | None:
    first_row = sys.stdin.readline()
    if not first_row:
        return None
    rows = [first_row.strip()] + [
        sys.stdin.readline().strip() for _ in range(cfg.height - 1)
    ]

    hero_count = int(sys.stdin.readline())
    my_heroes: list[Hero] = []
    opp_heroes: list[Hero] = []
    for _ in range(hero_count):
        parts = sys.stdin.readline().split()
        hid = int(parts[0])
        owner = int(parts[1])
        role = parts[2]
        hx, hy, hp, cd = int(parts[3]), int(parts[4]), int(parts[5]), int(parts[6])
        hero = Hero(hid, owner, role, Pos(hx, hy), hp, cd)
        if owner == 0:
            my_heroes.append(hero)
        else:
            opp_heroes.append(hero)

    relic_count = int(sys.stdin.readline())
    relics: list[Relic] = []
    for _ in range(relic_count):
        rid, rx, ry, val, guard_hp = map(int, sys.stdin.readline().split())
        relics.append(Relic(rid, Pos(rx, ry), val, guard_hp))

    return TurnState(
        grid=tuple(rows),
        my_heroes=tuple(my_heroes),
        opp_heroes=tuple(opp_heroes),
        relics=tuple(relics),
    )


def main() -> None:
    cfg = read_config()
    while True:
        state = read_turn_state(cfg)
        if state is None:
            break
        for line in plan_turn(cfg, state):
            print(line, flush=True)


if __name__ == "__main__":
    main()
