<!-- LEAGUES level1 level2 level3 -->
<div id="statement_back" class="statement_back" style="display:none"></div>
<div class="statement-body">
  <!-- LEAGUE ALERT -->
  <div style="color: #7cc576; background-color: rgba(124, 197, 118,.1); padding: 20px; margin-bottom: 15px; text-align: left">
    <!-- BEGIN level1 -->
    <p style="margin-bottom: 0"><b>Wood 3 League:</b> Command <b>2 FIGHTER heroes</b> to explore the dungeon, battle rival fighters, and collect unguarded Relic Chests. Additional hero classes and dungeon hazards will unlock in higher divisions.</p>
    <!-- END -->
    <!-- BEGIN level2 -->
    <p style="margin-bottom: 0"><b>Wood 2 League:</b> Your party expands to <b>3 heroes (FIGHTER + MAGE + CLERIC)</b>, unlocking arcane <action>FIREBALL</action> and divine <action>HEAL</action> spells!</p>
    <!-- END -->
    <!-- BEGIN level3 -->
    <p style="margin-bottom: 0"><b>Wood 1 League:</b> <b>Undead Guardians</b> (<const>14</const> Hit Points (HP)) now protect every Relic Chest! Slay them first to claim the treasure and earn bonus points.</p>
    <!-- END -->
  </div>

  <!-- GOAL -->
  <div class="statement-section statement-goal">
    <h1><span class="icon icon-goal">&nbsp;</span><span>The Goal</span></h1>
    <div class="statement-goal-content">
      <!-- BEGIN level1 -->
      Command a tactical Role-Playing Game (RPG) squad of <b>Fighters</b> in Nerdna's dungeon. Claim ancient Relic Chests and outscore the opposing squad over <const>100</const> turns.
      <!-- END -->
      <!-- BEGIN level2 -->
      Command a full tactical Role-Playing Game (RPG) party (<b>Fighter</b>, <b>Mage</b>, <b>Cleric</b>) in Nerdna's dungeon. Claim ancient Relic Chests and outscore the opposing party over <const>100</const> turns.
      <!-- END -->
      <!-- BEGIN level3 -->
      Command a full tactical Role-Playing Game (RPG) party (<b>Fighter</b>, <b>Mage</b>, <b>Cleric</b>) in Nerdna's dungeon. Defeat Undead Guardians, claim ancient Relic Chests, and outscore the opposing party over <const>100</const> turns.
      <!-- END -->
    </div>
  </div>

  <!-- RULES -->
  <div class="statement-section statement-rules">
    <h1><span class="icon icon-rules">&nbsp;</span><span>Rules</span></h1>
    <div class="statement-rules-content">
      <p>The battle takes place on a rotational symmetric <const>11</const>&times;<const>11</const> dungeon grid, where <var>x</var> increases to the right, <var>y</var> increases downwards, and <const>(0, 0)</const> is the top-left corner. Each cell is either:</p>
      <ul>
        <li><const>.</const> : Walkable stone floor tile.</li>
        <li><const>#</const> : Indestructible dungeon pillar (impassable obstacle).</li>
      </ul>

      <h3 style="font-size: 16px; font-weight: 700; padding-top: 10px">Hero Classes &amp; Abilities</h3>
      <p>All ranges and distances mentioned in this section are measured using Manhattan distance, ignoring obstacles.</p>
      <ul>
        <!-- BEGIN level1 level2 -->
        <li><b>FIGHTER</b> (<const>36</const> Max Hit Points (HP), <const>9</const> Base damage): Frontline warrior.
        <!-- END -->
        <!-- BEGIN level3 -->
        <li><b>FIGHTER</b> (<const>36</const> Max HP, <const>9</const> Base damage): Frontline warrior.
        <!-- END -->
          <ul>
            <li><action>SLASH</action> <var>targetId</var> (no cooldown, range <const>1</const>, usable by any hero class for its own base damage): Strikes an orthogonally adjacent enemy hero for <const>9</const> damage (<const>4</const> as Mage, <const>6</const> as Cleric), awarding <const>+3</const> points.</li>
            <li><action>GUARD</action> <var>allyId</var> (Fighter only, no cooldown, range &le; <const>1</const>): Shields both the Fighter and an orthogonally adjacent friendly hero (or self), reducing all damage taken by each guarded hero during the turn by <const>3</const> per hit (minimum <const>1</const> damage per hit).</li>
          </ul>
        </li>
        <!-- BEGIN level2 -->
        <li class="statement-new-league-rule"><b>MAGE</b> (<const>22</const> Max HP, <const>4</const> Base damage): Arcane spellcaster.
          <ul>
            <li><action>FIREBALL</action> <var>tx</var> <var>ty</var> (<i>MAHALITO</i>, cooldown <const>2</const>, range &le; <const>3</const>): Hurls an explosive fireball at target tile (<var>tx</var>, <var>ty</var>), dealing <const>8</const> Area of Effect (AoE) damage to all enemy heroes within distance &le; <const>1</const> of (<var>tx</var>, <var>ty</var>). Awards <const>+4</const> points per enemy hero hit.</li>
          </ul>
        </li>
        <li class="statement-new-league-rule"><b>CLERIC</b> (<const>28</const> Max HP, <const>6</const> Base damage): Divine healer.
          <ul>
            <li><action>HEAL</action> <var>allyId</var> (<i>DIOS</i>, cooldown <const>2</const>, range &le; <const>3</const>): Restores up to <const>10</const> HP (capped at Max HP) to a living friendly hero (or self) within distance &le; <const>3</const>. Awards <const>+2</const> points if at least <const>1</const> HP is restored.</li>
          </ul>
        </li>
        <!-- END -->
        <!-- BEGIN level3 -->
        <li><b>MAGE</b> (<const>22</const> Max HP, <const>4</const> Base damage): Arcane spellcaster.
          <ul>
            <li><action>FIREBALL</action> <var>tx</var> <var>ty</var> (<i>MAHALITO</i>, cooldown <const>2</const>, range &le; <const>3</const>): Hurls an explosive fireball at target tile (<var>tx</var>, <var>ty</var>), dealing <const>8</const> Area of Effect (AoE) damage to all enemy heroes and Undead Guardians within distance &le; <const>1</const> of (<var>tx</var>, <var>ty</var>). Awards <const>+4</const> points per enemy hero hit (and <const>+10</const> points if an Undead Guardian is slain).</li>
          </ul>
        </li>
        <li><b>CLERIC</b> (<const>28</const> Max HP, <const>6</const> Base damage): Divine healer.
          <ul>
            <li><action>HEAL</action> <var>allyId</var> (<i>DIOS</i>, cooldown <const>2</const>, range &le; <const>3</const>): Restores up to <const>10</const> HP (capped at Max HP) to a living friendly hero (or self) within distance &le; <const>3</const>. Awards <const>+2</const> points if at least <const>1</const> HP is restored.</li>
          </ul>
        </li>
        <!-- END -->
      </ul>

      <h3 style="font-size: 16px; font-weight: 700; padding-top: 10px">Turn Resolution Order</h3>
      <ol>
        <li><b>Cooldown Tick &amp; Simultaneous Movement (<action>MOVE</action> <var>x</var> <var>y</var> / <action>WAIT</action>):</b> All active cooldowns decrease by <const>1</const>. Each hero given <action>MOVE</action> advances <const>1</const> orthogonal step along a shortest walkable path toward (<var>x</var>, <var>y</var>). If two heroes attempt to enter the same tile or swap tiles, both stay in place.</li>
        <li><b>Protective Stances (<action>GUARD</action>):</b> Fighter guard stances are applied before damage resolution.</li>
        <!-- BEGIN level1 -->
        <li><b>Combat (<action>SLASH</action>):</b> Attacks resolve simultaneously: all hit damage and <action>SLASH</action> points (<const>+3</const> per hit) are accumulated before checking eliminations. Eliminating an opposing hero (i.e. reducing the hero's HP to <const>0</const> or below) awards <b>+<const>15</const> points</b> (once per eliminated hero).</li>
        <li><b>Relic Chests:</b> Any living hero standing on an uncollected Relic Chest collects it immediately and earns its <var>relicValue</var> (<b>+<const>15</const></b> to <b>+<const>25</const> points</b>).</li>
        <!-- END -->
        <!-- BEGIN level2 -->
        <li><b>Combat (<action>SLASH</action>, <action>FIREBALL</action>):</b> Attacks and fireballs resolve simultaneously: all damage and hit points (<const>+3</const> per <action>SLASH</action>, <const>+4</const> per enemy hit by <action>FIREBALL</action>) are accumulated before checking eliminations. Eliminating an opposing hero (i.e. reducing the hero's HP to <const>0</const> or below) awards <b>+<const>15</const> points</b> (once per eliminated hero).</li>
        <li><b>Healing (<action>HEAL</action>):</b> Healing resolves <b>after</b> combat. A hero eliminated during combat can neither cast <action>HEAL</action> nor be healed. Restoring HP to a living friendly hero (or self) whose HP is below Max HP awards <b>+<const>2</const> points</b>; casting <action>HEAL</action> on an ally already at Max HP still sets <var>cooldown</var> to <const>2</const>, but awards <const>0</const> points.</li>
        <li><b>Relic Chests:</b> Any living hero standing on an uncollected Relic Chest collects it immediately and earns its <var>relicValue</var> (<b>+<const>15</const></b> to <b>+<const>25</const> points</b>).</li>
        <!-- END -->
        <!-- BEGIN level3 -->
        <li><b>Combat (<action>SLASH</action>, <action>FIREBALL</action>):</b> Attacks and fireballs resolve simultaneously: all damage and hit points (<const>+3</const> per <action>SLASH</action>, <const>+4</const> per enemy hit by <action>FIREBALL</action>) are accumulated before checking eliminations. Eliminating an opposing hero (i.e. reducing the hero's HP to <const>0</const> or below) awards <b>+<const>15</const> points</b> (once per eliminated hero). If one or more <action>FIREBALL</action> spells reduce an Undead Guardian's HP to <const>0</const>, every player whose Mage contributed damage receives <b>+<const>10</const> points</b>.</li>
        <li><b>Healing (<action>HEAL</action>):</b> Healing resolves <b>after</b> combat. A hero eliminated during combat can neither cast <action>HEAL</action> nor be healed. Restoring HP to a living friendly hero (or self) whose HP is below Max HP awards <b>+<const>2</const> points</b>; casting <action>HEAL</action> on an ally already at Max HP still sets <var>cooldown</var> to <const>2</const>, but awards <const>0</const> points.</li>
        <li class="statement-new-league-rule"><b>Undead Guardians &amp; Relic Chests:</b> Each Relic Chest begins guarded by an <b>Undead Guardian</b> (<var>guardianHp</var> = <const>14</const>). All Relic Chests spawn at Manhattan distance &ge; <const>2</const> from hero starting positions and at least <const>3</const> apart from one another, so a hero is never adjacent to more than one chest at once. Any living hero within Manhattan distance &le; <const>1</const> of a guarded chest automatically deals its base damage to that Guardian simultaneously. Every player whose hero(es) contributed damage when a Guardian's HP reaches <const>0</const> is awarded <b>+<const>10</const> points</b>. If the Undead Guardian survives (<var>guardianHp</var> &gt; <const>0</const>), it retaliates immediately for <const>4</const> damage against every living hero within Manhattan distance &le; <const>1</const> (reduced to <const>1</const> if guarded by <action>GUARD</action>; heroes eliminated by a Guardian do not award the <const>+15</const> elimination bonus to the opponent). Once <var>guardianHp</var> = <const>0</const>, any living hero already standing on that Relic Chest tile immediately collects it for its <var>relicValue</var> (<b>+<const>15</const></b> to <b>+<const>25</const> points</b>).</li>
        <!-- END -->
        <li><b>End of Game Conditions:</b> If all heroes of a player are eliminated, the match ends immediately and the surviving party receives <b>+<const>20</const> bonus points</b> per alive hero. The match also ends early if all Relic Chests have been collected and the score difference exceeds <const>30</const> points; otherwise it runs for <const>100</const> turns.</li>
      </ol>

      <h3 style="font-size: 16px; font-weight: 700; padding-top: 10px">Invalid &amp; Unexecutable Commands</h3>
      <ul>
        <li><b>Invalid commands</b> are commands that do not follow the required syntax (such as an empty line, missing output lines for alive heroes, an unrecognized command or ability name, non-integer parameters, or unexpected extra tokens). Outputting an invalid command causes immediate disqualification (score <const>-1</const> and defeat).</li>
        <li><b>Unexecutable commands</b> are syntactically valid commands whose preconditions are not met (for example: moving outside the grid or onto a <const>#</const> pillar, casting an ability while <var>cooldown</var> &gt; <const>0</const>, targeting an out-of-range or invalid hero/tile, or using a class/division-unavailable ability). Unexecutable commands are simply ignored without penalty and do not trigger cooldowns.</li>
      </ul>

      <h3 style="font-size: 16px; font-weight: 700; padding-top: 10px">Viewer Debug Mode</h3>
      <p>Use the <b>RENDER MODE</b> toggle in the viewer settings menu (gear icon) to switch dynamically between <b>RPG SPRITES</b> and <b>GEOMETRIC DEBUG</b>.</p>

      <div class="statement-victory-conditions">
        <div class="icon victory"></div>
        <div class="blk">
          <div class="title">Victory Conditions</div>
          <div class="text"><ul style="padding-bottom:0"><li>Have more points than your opponent at the end of the game.</li></ul></div>
        </div>
      </div>
      <div class="statement-lose-conditions">
        <div class="icon lose"></div>
        <div class="blk">
          <div class="title">Defeat Conditions</div>
          <div class="text"><ul style="padding-bottom:0"><li>Have fewer points than your opponent at the end of the game.</li><li>Your program times out or outputs an invalid command.</li></ul></div>
        </div>
      </div>
    </div>
  </div>

  <!-- PROTOCOL -->
  <div class="statement-section statement-protocol">
    <h1><span class="icon icon-protocol">&nbsp;</span><span>Game Protocol</span></h1>
    <div class="blk">
      <div class="title">Initialization Input</div>
      <div class="text">
        <p><span class="statement-lineno">Line 1:</span> 3 space-separated integers <var>width</var>, <var>height</var> and <var>leagueLevel</var>, the dimensions of the dungeon grid (<const>11</const>&times;<const>11</const>) and the current Wood division (<const>3</const> for Wood 3, <const>2</const> for Wood 2, <const>1</const> for Wood 1).</p>
      </div>
    </div>
    <div class="blk">
      <div class="title">Input for One Game Turn</div>
      <div class="text">
        <p><span class="statement-lineno"><var>height</var> lines:</span> a string <var>row</var> of length <var>width</var> representing one row of the dungeon (<const>.</const> for a walkable floor tile, <const>#</const> for an impassable pillar).</p>
        <p><span class="statement-lineno">Next line:</span> an integer <var>heroCount</var>, the total number of alive heroes on the grid.</p>
        <p><span class="statement-lineno">Next <var>heroCount</var> lines:</span> 7 space-separated values <var>heroId</var>, <var>owner</var>, <var>role</var>, <var>x</var>, <var>y</var>, <var>hp</var> and <var>cooldown</var>:</p>
        <ul>
          <li><var>heroId</var>: unique integer identifier of the hero.</li>
          <li><var>owner</var>: <const>0</const> if the hero belongs to you (your heroes are always listed first), <const>1</const> if it belongs to your opponent.</li>
          <!-- BEGIN level1 -->
          <li><var>role</var>: string indicating the hero class (<const>FIGHTER</const>).</li>
          <!-- END -->
          <!-- BEGIN level2 level3 -->
          <li><var>role</var>: string indicating the hero class (<const>FIGHTER</const>, <const>MAGE</const> or <const>CLERIC</const>).</li>
          <!-- END -->
          <li><var>x</var>, <var>y</var>: integer coordinates of the hero on the grid.</li>
          <li><var>hp</var>: integer representing the current HP of the hero.</li>
          <li><var>cooldown</var>: integer turns remaining before the hero is ready to use an ability (<const>0</const> = ready).</li>
        </ul>
        <p><span class="statement-lineno">Next line:</span> an integer <var>relicCount</var>, the number of uncollected Relic Chests.</p>
        <!-- BEGIN level1 level2 -->
        <p><span class="statement-lineno">Next <var>relicCount</var> lines:</span> 5 space-separated integers <var>relicId</var>, <var>rx</var>, <var>ry</var>, <var>relicValue</var> and <var>guardianHp</var>, the unique ID, coordinates, point value, and guardian HP (always <const>0</const> in this division) of each Relic Chest.</p>
        <!-- END -->
        <!-- BEGIN level3 -->
        <p><span class="statement-lineno">Next <var>relicCount</var> lines:</span> 5 space-separated integers <var>relicId</var>, <var>rx</var>, <var>ry</var>, <var>relicValue</var> and <var>guardianHp</var>, the unique ID, coordinates, point value, and remaining Undead Guardian HP (<const>0</const> if unguarded) of each Relic Chest.</p>
        <!-- END -->
      </div>
    </div>
    <div class="blk">
      <div class="title">Output for One Game Turn</div>
      <div class="text">
        <p><span class="statement-lineno">One line per alive hero you own</span> (in the exact order they appear in the input), containing one movement command:</p>
        <ul>
          <li><action>MOVE</action> <var>x</var> <var>y</var> to move the hero toward the integer target coordinates (<var>x</var>, <var>y</var>).</li>
          <li><action>WAIT</action> to keep the hero stationary.</li>
        </ul>
        <p>A <action>MOVE</action> or <action>WAIT</action> command may optionally be followed by one ability:</p>
        <ul>
          <li><action>SLASH</action> <var>targetId</var> to strike an enemy hero whose <var>heroId</var> is <var>targetId</var>. Usable by any hero class.</li>
          <li><action>GUARD</action> <var>allyId</var> to guard the friendly hero whose <var>heroId</var> is <var>allyId</var>. Fighter only.</li>
          <!-- BEGIN level2 level3 -->
          <li><action>FIREBALL</action> <var>tx</var> <var>ty</var> to hurl a fireball centered at the integer coordinates (<var>tx</var>, <var>ty</var>). Mage only.</li>
          <li><action>HEAL</action> <var>allyId</var> to heal the friendly hero whose <var>heroId</var> is <var>allyId</var>. Cleric only.</li>
          <!-- END -->
        </ul>
        <!-- BEGIN level1 -->
        <p>Example: <action>MOVE 5 5 SLASH 2</action></p>
        <!-- END -->
        <!-- BEGIN level2 level3 -->
        <p>Example: <action>MOVE 5 5 FIREBALL 6 5</action></p>
        <!-- END -->
      </div>
    </div>
    <div class="blk">
      <div class="title">Constraints</div>
      <div class="text">
        <var>width</var> = <const>11</const>, <var>height</var> = <const>11</const><br>
        <!-- BEGIN level1 -->
        <const>1</const> &le; <var>heroCount</var> &le; <const>4</const><br>
        <!-- END -->
        <!-- BEGIN level2 level3 -->
        <const>1</const> &le; <var>heroCount</var> &le; <const>6</const><br>
        <!-- END -->
        <const>0</const> &le; <var>relicCount</var> &le; <const>5</const> (starts at <const>5</const>; reaches <const>0</const> only if all chests are collected while the point difference is &le; <const>30</const>)<br>
        Response time for the first turn &le; <const>1000</const> ms<br>
        Response time per turn &le; <const>50</const> ms<br>
        Maximum number of turns: <const>100</const>
      </div>
    </div>
  </div>

  <!-- SOURCE CODE -->
  <div class="statement-section statement-examples">
    <h1><span class="icon icon-example">&nbsp;</span><span>Source Code</span></h1>
    <div class="statement-examples-text">
      The complete source code of the referee, Dual-Mode PixiJS viewer, and reference bots is available on GitHub:
      <a href="https://github.com/CGphilRG/codingame-proving-grounds-nerdna" target="_blank" rel="noopener noreferrer">https://github.com/CGphilRG/codingame-proving-grounds-nerdna</a>
    </div>
  </div>

  <!-- CREDITS -->
  <div class="statement-section statement-examples">
    <h1><span class="icon icon-example">&nbsp;</span><span>Credits</span></h1>
    <div class="statement-examples-text">
      <p>Inspired by classic turn-based party dungeon crawlers, notably <i>Wizardry: Proving Grounds of the Mad Overlord</i> (created by <b>Andrew Greenberg</b> and <b>Robert Woodhead</b>, Sir-Tech), including classic spell homages (<i>MAHALITO</i>, <i>DIOS</i>). Dungeon sprite tileset assets by <b>Kenney</b> (CC0 1.0). Built with the official <b>CodinGame Game Engine SDK</b>.</p>
    </div>
  </div>
</div>
