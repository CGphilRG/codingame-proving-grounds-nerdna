<!-- LEAGUES level1 level2 level3 -->
<div id="statement_back" class="statement_back" style="display:none"></div>
<div class="statement-body">
  <!-- LEAGUE ALERT -->
  <div style="color: #7cc576; background-color: rgba(124, 197, 118,.1); padding: 20px; margin-bottom: 15px; text-align: left">
    <!-- BEGIN level1 -->
    <p style="margin-bottom: 0"><b>Ligue Bois 3 :</b> Contrôlez <b>2 héros FIGHTER</b> pour explorer le donjon, affronter les guerriers adverses et récupérer les Coffres de Reliques sans gardien. De nouvelles classes et dangers seront débloqués dans les divisions supérieures.</p>
    <!-- END -->
    <!-- BEGIN level2 -->
    <p style="margin-bottom: 0"><b>Ligue Bois 2 :</b> Votre compagnie passe à <b>3 héros (FIGHTER + MAGE + CLERIC)</b>, débloquant les sorts <action>FIREBALL</action> et <action>HEAL</action> !</p>
    <!-- END -->
    <!-- BEGIN level3 -->
    <p style="margin-bottom: 0"><b>Ligue Bois 1 :</b> Des <b>Gardiens Morts-Vivants</b> (<const>14</const> points de vie (PV)) défendent désormais chaque Coffre de Relique ! Terrassez-les d'abord pour récupérer le trésor et marquer des points bonus.</p>
    <!-- END -->
  </div>

  <!-- GOAL -->
  <div class="statement-section statement-goal">
    <h1><span class="icon icon-goal">&nbsp;</span><span>Objectif</span></h1>
    <div class="statement-goal-content">
      <!-- BEGIN level1 -->
      Dirigez une escouade tactique de jeu de rôle (RPG) composée de <b>Fighters</b> dans le donjon de Nerdna. Récupérez les Coffres de Reliques et obtenez plus de points que votre adversaire en <const>100</const> tours.
      <!-- END -->
      <!-- BEGIN level2 -->
      Dirigez une compagnie tactique de jeu de rôle (RPG) complète (<b>Fighter</b>, <b>Mage</b>, <b>Cleric</b>) dans le donjon de Nerdna. Récupérez les Coffres de Reliques et obtenez plus de points que la compagnie adverse en <const>100</const> tours.
      <!-- END -->
      <!-- BEGIN level3 -->
      Dirigez une compagnie tactique de jeu de rôle (RPG) complète (<b>Fighter</b>, <b>Mage</b>, <b>Cleric</b>) dans le donjon de Nerdna. Terrassez les Gardiens Morts-Vivants, récupérez les Coffres de Reliques et obtenez plus de points que la compagnie adverse en <const>100</const> tours.
      <!-- END -->
    </div>
  </div>

  <!-- RULES -->
  <div class="statement-section statement-rules">
    <h1><span class="icon icon-rules">&nbsp;</span><span>Règles</span></h1>
    <div class="statement-rules-content">
      <p>L'affrontement se déroule sur une grille de donjon <const>11</const>&times;<const>11</const> à symétrie centrale (rotationnelle), où <var>x</var> croît vers la droite, <var>y</var> croît vers le bas et <const>(0, 0)</const> désigne le coin supérieur gauche. Chaque case possède l'un des états suivants :</p>
      <ul>
        <li><const>.</const> : Dalle de pierre praticable.</li>
        <li><const>#</const> : Pilier indestructible du donjon (obstacle infranchissable).</li>
      </ul>

      <h3 style="font-size: 16px; font-weight: 700; padding-top: 10px">Classes de Héros &amp; Compétences</h3>
      <p>Toutes les portées et distances mentionnées dans cette section sont mesurées en distance de Manhattan, sans tenir compte des obstacles.</p>
      <ul>
        <!-- BEGIN level1 level2 -->
        <li><b>FIGHTER</b> (<const>36</const> points de vie (PV) max, <const>9</const> dégâts de base) : Guerrier de première ligne.
        <!-- END -->
        <!-- BEGIN level3 -->
        <li><b>FIGHTER</b> (<const>36</const> PV max, <const>9</const> dégâts de base) : Guerrier de première ligne.
        <!-- END -->
          <ul>
            <li><action>SLASH</action> <var>targetId</var> (sans recharge, portée <const>1</const>, utilisable par toute classe avec ses propres dégâts de base) : Frappe un héros ennemi orthogonalement adjacent en lui infligeant <const>9</const> dégâts (<const>4</const> pour un Mage, <const>6</const> pour un Clerc), octroyant <const>+3</const> points.</li>
            <li><action>GUARD</action> <var>allyId</var> (Fighter uniquement, sans recharge, portée &le; <const>1</const>) : Protège le Fighter ainsi qu'un héros allié orthogonalement adjacent (ou soi-même), réduisant tous les dégâts subis durant le tour par chacun des héros protégés de <const>3</const> par coup (minimum <const>1</const> dégât par coup).</li>
          </ul>
        </li>
        <!-- BEGIN level2 -->
        <li class="statement-new-league-rule"><b>MAGE</b> (<const>22</const> PV max, <const>4</const> dégâts de base) : Mage arcanique.
          <ul>
            <li><action>FIREBALL</action> <var>tx</var> <var>ty</var> (<i>MAHALITO</i>, recharge <const>2</const>, portée &le; <const>3</const>) : Lance une boule de feu explosive sur la case (<var>tx</var>, <var>ty</var>), infligeant <const>8</const> dégâts de zone (Area of Effect, AoE) à tous les héros ennemis situés à une distance &le; <const>1</const> de (<var>tx</var>, <var>ty</var>). Octroie <const>+4</const> points par héros ennemi touché.</li>
          </ul>
        </li>
        <li class="statement-new-league-rule"><b>CLERIC</b> (<const>28</const> PV max, <const>6</const> dégâts de base) : Clerc guérisseur.
          <ul>
            <li><action>HEAL</action> <var>allyId</var> (<i>DIOS</i>, recharge <const>2</const>, portée &le; <const>3</const>) : Restaure jusqu'à <const>10</const> PV (plafonnés aux PV max) à un héros allié en vie (ou soi-même) situé à une distance &le; <const>3</const>. Octroie <const>+2</const> points si au moins <const>1</const> PV est restauré.</li>
          </ul>
        </li>
        <!-- END -->
        <!-- BEGIN level3 -->
        <li><b>MAGE</b> (<const>22</const> PV max, <const>4</const> dégâts de base) : Mage arcanique.
          <ul>
            <li><action>FIREBALL</action> <var>tx</var> <var>ty</var> (<i>MAHALITO</i>, recharge <const>2</const>, portée &le; <const>3</const>) : Lance une boule de feu explosive sur la case (<var>tx</var>, <var>ty</var>), infligeant <const>8</const> dégâts de zone (Area of Effect, AoE) à tous les héros ennemis et Gardiens Morts-Vivants situés à une distance &le; <const>1</const> de (<var>tx</var>, <var>ty</var>). Octroie <const>+4</const> points par héros ennemi touché (et <const>+10</const> points si un Gardien Mort-Vivant est vaincu).</li>
          </ul>
        </li>
        <li><b>CLERIC</b> (<const>28</const> PV max, <const>6</const> dégâts de base) : Clerc guérisseur.
          <ul>
            <li><action>HEAL</action> <var>allyId</var> (<i>DIOS</i>, recharge <const>2</const>, portée &le; <const>3</const>) : Restaure jusqu'à <const>10</const> PV (plafonnés aux PV max) à un héros allié en vie (ou soi-même) situé à une distance &le; <const>3</const>. Octroie <const>+2</const> points si au moins <const>1</const> PV est restauré.</li>
          </ul>
        </li>
        <!-- END -->
      </ul>

      <h3 style="font-size: 16px; font-weight: 700; padding-top: 10px">Ordre de Résolution d'un Tour</h3>
      <ol>
        <li><b>Décrémentation des Recharges &amp; Déplacement Simultané (<action>MOVE</action> <var>x</var> <var>y</var> / <action>WAIT</action>) :</b> Tous les temps de recharge actifs diminuent de <const>1</const>. Chaque héros recevant <action>MOVE</action> avance de <const>1</const> case orthogonalement le long d'un plus court chemin praticable vers (<var>x</var>, <var>y</var>). Si deux héros tentent d'entrer sur la même case ou d'échanger leurs cases, aucun des deux ne bouge.</li>
        <li><b>Postures Défensives (<action>GUARD</action>) :</b> Les postures de garde des Fighters sont appliquées avant la résolution des dégâts.</li>
        <!-- BEGIN level1 -->
        <li><b>Combat (<action>SLASH</action>) :</b> Les attaques sont résolues simultanément : tous les dégâts et points de frappe (<const>+3</const> par <action>SLASH</action>) sont cumulés avant de vérifier les éliminations. Éliminer un héros adverse (c'est-à-dire réduire ses PV à <const>0</const> ou moins) rapporte <b>+<const>15</const> points</b> (une fois par héros éliminé).</li>
        <li><b>Coffres de Reliques :</b> Tout héros en vie se trouvant sur un Coffre de Relique non collecté le ramasse immédiatement et rapporte sa valeur <var>relicValue</var> (<b>+<const>15</const></b> à <b>+<const>25</const> points</b>).</li>
        <!-- END -->
        <!-- BEGIN level2 -->
        <li><b>Combat (<action>SLASH</action>, <action>FIREBALL</action>) :</b> Les attaques et boules de feu sont résolues simultanément : tous les dégâts et points d'impact (<const>+3</const> par <action>SLASH</action>, <const>+4</const> par ennemi touché par <action>FIREBALL</action>) sont cumulés avant de vérifier les éliminations. Éliminer un héros adverse (c'est-à-dire réduire ses PV à <const>0</const> ou moins) rapporte <b>+<const>15</const> points</b> (une fois par héros éliminé).</li>
        <li><b>Soin (<action>HEAL</action>) :</b> Les soins sont résolus <b>après</b> le combat. Un héros éliminé durant le combat ne peut ni lancer <action>HEAL</action> ni être soigné. Restaurer des PV à un héros allié en vie (ou soi-même) sous son maximum rapporte <b>+<const>2</const> points</b> ; lancer <action>HEAL</action> sur un allié déjà au maximum active tout de même le temps de recharge <const>2</const> mais rapporte <const>0</const> point.</li>
        <li><b>Coffres de Reliques :</b> Tout héros en vie se trouvant sur un Coffre de Relique non collecté le ramasse immédiatement et rapporte sa valeur <var>relicValue</var> (<b>+<const>15</const></b> à <b>+<const>25</const> points</b>).</li>
        <!-- END -->
        <!-- BEGIN level3 -->
        <li><b>Combat (<action>SLASH</action>, <action>FIREBALL</action>) :</b> Les attaques et boules de feu sont résolues simultanément : tous les dégâts et points d'impact (<const>+3</const> par <action>SLASH</action>, <const>+4</const> par ennemi touché par <action>FIREBALL</action>) sont cumulés avant de vérifier les éliminations. Éliminer un héros adverse (c'est-à-dire réduire ses PV à <const>0</const> ou moins) rapporte <b>+<const>15</const> points</b> (une fois par héros éliminé). Si un ou plusieurs sorts <action>FIREBALL</action> réduisent les PV d'un Gardien Mort-Vivant à <const>0</const>, chaque joueur dont un Mage a contribué aux dégâts reçoit <b>+<const>10</const> points</b>.</li>
        <li><b>Soin (<action>HEAL</action>) :</b> Les soins sont résolus <b>après</b> le combat. Un héros éliminé durant le combat ne peut ni lancer <action>HEAL</action> ni être soigné. Restaurer des PV à un héros allié en vie (ou soi-même) sous son maximum rapporte <b>+<const>2</const> points</b> ; lancer <action>HEAL</action> sur un allié déjà au maximum active tout de même le temps de recharge <const>2</const> mais rapporte <const>0</const> point.</li>
        <li class="statement-new-league-rule"><b>Gardiens Morts-Vivants &amp; Coffres de Reliques :</b> Chaque Coffre de Relique débute défendu par un <b>Gardien Mort-Vivant</b> (<var>guardianHp</var> = <const>14</const>). Les Coffres apparaissent à distance de Manhattan &ge; <const>2</const> des cases de départ et sont espacés d'au moins <const>3</const> entre eux, empêchant un héros d'être adjacent à deux coffres en même temps. Tout héros en vie à distance de Manhattan &le; <const>1</const> d'un coffre gardé inflige simultanément ses dégâts de base à ce Gardien. Chaque joueur ayant au moins un héros ayant contribué aux dégâts lorsque les PV du Gardien atteignent <const>0</const> reçoit <b>+<const>10</const> points</b>. Si le Gardien survit (<var>guardianHp</var> &gt; <const>0</const>), il riposte immédiatement en infligeant <const>4</const> dégâts à chaque héros en vie à distance de Manhattan &le; <const>1</const> (réduits à <const>1</const> sous l'effet de <action>GUARD</action> ; un héros éliminé par un Gardien ne rapporte pas le bonus de <const>+15</const> points à l'adversaire). Dès que <var>guardianHp</var> = <const>0</const>, tout héros en vie déjà présent sur la case du coffre récupère immédiatement la Relique pour sa valeur <var>relicValue</var> (<b>+<const>15</const></b> à <b>+<const>25</const> points</b>).</li>
        <!-- END -->
        <li><b>Conditions de Fin de Partie :</b> Si tous les héros d'un joueur sont éliminés, la partie s'arrête immédiatement et le survivant reçoit <b>+<const>20</const> points bonus</b> par héros encore en vie. La partie se termine également de manière anticipée si tous les Coffres de Reliques ont été ramassés et que l'écart de score dépasse <const>30</const> points ; sinon elle dure <const>100</const> tours.</li>
      </ol>

      <h3 style="font-size: 16px; font-weight: 700; padding-top: 10px">Commandes Invalides &amp; Inexécutables</h3>
      <ul>
        <li><b>Commandes invalides :</b> Commandes ne respectant pas la syntaxe requise (ligne vide, nombre de lignes insuffisant pour vos héros en vie, commande ou compétence inconnue, paramètres non entiers, ou jetons supplémentaires inattendus). Toute commande invalide entraîne une disqualification immédiate (score <const>-1</const> et défaite).</li>
        <li><b>Commandes inexécutables :</b> Commandes syntaxiquement valides dont les conditions d'exécution ne sont pas remplies (déplacement hors grille ou sur un pilier <const>#</const>, compétence en cours de recharge <var>cooldown</var> &gt; <const>0</const>, cible hors de portée ou invalide, ou compétence indisponible pour la classe/division). Elles sont simplement ignorées sans pénalité et n'activent pas de temps de recharge.</li>
      </ul>

      <h3 style="font-size: 16px; font-weight: 700; padding-top: 10px">Mode Debug du Viewer</h3>
      <p>Utilisez l'option <b>RENDER MODE</b> dans le menu des paramètres du lecteur (icône engrenage) pour basculer dynamiquement entre <b>RPG SPRITES</b> et <b>GEOMETRIC DEBUG</b>.</p>

      <div class="statement-victory-conditions">
        <div class="icon victory"></div>
        <div class="blk">
          <div class="title">Conditions de Victoire</div>
          <div class="text"><ul style="padding-bottom:0"><li>Avoir plus de points que votre adversaire à la fin de la partie.</li></ul></div>
        </div>
      </div>
      <div class="statement-lose-conditions">
        <div class="icon lose"></div>
        <div class="blk">
          <div class="title">Conditions de Défaite</div>
          <div class="text"><ul style="padding-bottom:0"><li>Avoir moins de points que votre adversaire à la fin de la partie.</li><li>Votre programme ne répond pas dans le temps imparti ou affiche une commande invalide.</li></ul></div>
        </div>
      </div>
    </div>
  </div>

  <!-- PROTOCOL -->
  <div class="statement-section statement-protocol">
    <h1><span class="icon icon-protocol">&nbsp;</span><span>Protocole de Jeu</span></h1>
    <div class="blk">
      <div class="title">Entrées d'Initialisation</div>
      <div class="text">
        <p><span class="statement-lineno">Ligne 1 :</span> 3 entiers séparés par des espaces <var>width</var>, <var>height</var> et <var>leagueLevel</var>, les dimensions du donjon (<const>11</const>&times;<const>11</const>) ainsi que la division Bois actuelle (<const>3</const> pour Bois 3, <const>2</const> pour Bois 2, <const>1</const> pour Bois 1).</p>
      </div>
    </div>
    <div class="blk">
      <div class="title">Entrées pour un Tour de Jeu</div>
      <div class="text">
        <p><span class="statement-lineno"><var>height</var> lignes :</span> une chaîne de caractères <var>row</var> de longueur <var>width</var> représentant une ligne du donjon (<const>.</const> pour une dalle praticable, <const>#</const> pour un pilier infranchissable).</p>
        <p><span class="statement-lineno">Ligne suivante :</span> un entier <var>heroCount</var>, le nombre total de héros en vie sur la grille.</p>
        <p><span class="statement-lineno">Les <var>heroCount</var> lignes suivantes :</span> 7 valeurs séparées par des espaces <var>heroId</var>, <var>owner</var>, <var>role</var>, <var>x</var>, <var>y</var>, <var>hp</var> et <var>cooldown</var> :</p>
        <ul>
          <li><var>heroId</var> : identifiant entier unique du héros.</li>
          <li><var>owner</var> : <const>0</const> si le héros vous appartient (vos héros sont toujours listés en premier), <const>1</const> s'il appartient à votre adversaire.</li>
          <!-- BEGIN level1 -->
          <li><var>role</var> : chaîne indiquant la classe du héros (<const>FIGHTER</const>).</li>
          <!-- END -->
          <!-- BEGIN level2 level3 -->
          <li><var>role</var> : chaîne indiquant la classe du héros (<const>FIGHTER</const>, <const>MAGE</const> ou <const>CLERIC</const>).</li>
          <!-- END -->
          <li><var>x</var>, <var>y</var> : coordonnées entières du héros sur la grille.</li>
          <li><var>hp</var> : entier indiquant les PV actuels du héros.</li>
          <li><var>cooldown</var> : entier indiquant le nombre de tours restants avant que le héros soit prêt à utiliser une compétence (<const>0</const> = prêt).</li>
        </ul>
        <p><span class="statement-lineno">Ligne suivante :</span> un entier <var>relicCount</var>, le nombre de Coffres de Reliques non collectés.</p>
        <!-- BEGIN level1 level2 -->
        <p><span class="statement-lineno">Les <var>relicCount</var> lignes suivantes :</span> 5 entiers séparés par des espaces <var>relicId</var>, <var>rx</var>, <var>ry</var>, <var>relicValue</var> et <var>guardianHp</var>, l'identifiant unique, les coordonnées, la valeur en points et les PV du gardien (toujours <const>0</const> dans cette division) de chaque Coffre de Relique.</p>
        <!-- END -->
        <!-- BEGIN level3 -->
        <p><span class="statement-lineno">Les <var>relicCount</var> lignes suivantes :</span> 5 entiers séparés par des espaces <var>relicId</var>, <var>rx</var>, <var>ry</var>, <var>relicValue</var> et <var>guardianHp</var>, l'identifiant unique, les coordonnées, la valeur en points et les PV restants du Gardien Mort-Vivant (<const>0</const> si non gardé) de chaque Coffre de Relique.</p>
        <!-- END -->
      </div>
    </div>
    <div class="blk">
      <div class="title">Sortie pour un Tour de Jeu</div>
      <div class="text">
        <p><span class="statement-lineno">Une ligne par héros en vie que vous possédez</span> (dans l'ordre exact où ils apparaissent en entrée), contenant une commande de déplacement :</p>
        <ul>
          <li><action>MOVE</action> <var>x</var> <var>y</var> pour déplacer le héros vers les coordonnées entières cibles (<var>x</var>, <var>y</var>).</li>
          <li><action>WAIT</action> pour garder le héros sur place.</li>
        </ul>
        <p>Une commande <action>MOVE</action> ou <action>WAIT</action> peut éventuellement être suivie d'une compétence :</p>
        <ul>
          <li><action>SLASH</action> <var>targetId</var> pour frapper le héros ennemi d'identifiant <var>targetId</var>. Utilisable par toute classe de héros.</li>
          <li><action>GUARD</action> <var>allyId</var> pour protéger le héros allié d'identifiant <var>allyId</var>. Fighter uniquement.</li>
          <!-- BEGIN level2 level3 -->
          <li><action>FIREBALL</action> <var>tx</var> <var>ty</var> pour lancer une boule de feu centrée sur les coordonnées entières (<var>tx</var>, <var>ty</var>). Mage uniquement.</li>
          <li><action>HEAL</action> <var>allyId</var> pour soigner le héros allié d'identifiant <var>allyId</var>. Cleric uniquement.</li>
          <!-- END -->
        </ul>
        <!-- BEGIN level1 -->
        <p>Exemple : <action>MOVE 5 5 SLASH 2</action></p>
        <!-- END -->
        <!-- BEGIN level2 level3 -->
        <p>Exemple : <action>MOVE 5 5 FIREBALL 6 5</action></p>
        <!-- END -->
      </div>
    </div>
    <div class="blk">
      <div class="title">Contraintes</div>
      <div class="text">
        <var>width</var> = <const>11</const>, <var>height</var> = <const>11</const><br>
        <!-- BEGIN level1 -->
        <const>1</const> &le; <var>heroCount</var> &le; <const>4</const><br>
        <!-- END -->
        <!-- BEGIN level2 level3 -->
        <const>1</const> &le; <var>heroCount</var> &le; <const>6</const><br>
        <!-- END -->
        <const>0</const> &le; <var>relicCount</var> &le; <const>5</const> (démarre à <const>5</const> ; n'atteint <const>0</const> que si tous les coffres sont ramassés avec un écart de points &le; <const>30</const>)<br>
        Temps de réponse pour le premier tour &le; <const>1000</const> ms<br>
        Temps de réponse par tour &le; <const>50</const> ms<br>
        Nombre maximum de tours : <const>100</const>
      </div>
    </div>
  </div>

  <!-- CODE SOURCE -->
  <div class="statement-section statement-examples">
    <h1><span class="icon icon-example">&nbsp;</span><span>Code Source</span></h1>
    <div class="statement-examples-text">
      Le code source complet de l'arbitre (Referee), du viewer PixiJS Dual-Mode et des bots de référence est disponible sur GitHub :
      <a href="https://github.com/CGphilRG/codingame-proving-grounds-nerdna" target="_blank" rel="noopener noreferrer">https://github.com/CGphilRG/codingame-proving-grounds-nerdna</a>
    </div>
  </div>

  <!-- CRÉDITS -->
  <div class="statement-section statement-examples">
    <h1><span class="icon icon-example">&nbsp;</span><span>Crédits</span></h1>
    <div class="statement-examples-text">
      <p>Inspiré des jeux de donjon tactiques au tour par tour classiques, notamment <i>Wizardry: Proving Grounds of the Mad Overlord</i> (créé par <b>Andrew Greenberg</b> et <b>Robert Woodhead</b>, Sir-Tech), dont certains noms de sorts emblématiques (<i>MAHALITO</i>, <i>DIOS</i>). Tuiles et sprites de donjon par <b>Kenney</b> (licence CC0 1.0). Réalisé avec le <b>CodinGame Game Engine SDK</b> officiel.</p>
    </div>
  </div>
</div>
