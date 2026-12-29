<!-- LEAGUES level1 level2 level3 -->
<div id="statement_back" class="statement_back" style="display:none"></div>
<div class="statement-body">
  <!-- LEAGUE ALERT -->
  <!-- BEGIN level1 -->
  <div style="color: #7cc576; background-color: rgba(124, 197, 118,.1); padding: 20px; margin-bottom: 15px; text-align: left">
    <p style="margin-bottom: 0"><b>Ligue Bois 3 :</b> Contrôlez <b>1 unité</b> pour capturer les Chrono-Balises sur une arène <const>9</const>&times;<const>9</const>, <const>11</const>&times;<const>9</const> ou <const>11</const>&times;<const>11</const>. Des compétences tactiques spéciales seront débloquées dans les divisions supérieures.</p>
  </div>
  <!-- END -->
  <!-- BEGIN level2 -->
  <div style="color: #7cc576; background-color: rgba(124, 197, 118,.1); padding: 20px; margin-bottom: 15px; text-align: left">
    <p style="margin-bottom: 0"><b>Ligue Bois 2 :</b> Vous contrôlez désormais <b>2 unités</b> sur des arènes plus vastes (jusqu'à <const>13</const>&times;<const>11</const>) et débloquez l'action <action>BOMB</action> (portée &le; <const>2</const>, recharge <const>2</const> tours) pour dégrader les cases et faire s'effondrer les ponts !</p>
  </div>
  <!-- END -->
  <!-- BEGIN level3 -->
  <div style="color: #7cc576; background-color: rgba(124, 197, 118,.1); padding: 20px; margin-bottom: 15px; text-align: left">
    <p style="margin-bottom: 0"><b>Ligue Bois 1 :</b> Vous contrôlez désormais <b>2 à 4 unités</b> (selon la taille de l'arène, jusqu'à <const>13</const>&times;<const>13</const>), débloquez l'action <action>PUSH</action> (portée <const>1</const>, recharge <const>2</const> tours) pour pousser les unités adjacentes dans l'abîme, et l'anneau extérieur de l'arène se dégrade tous les <const>20</const> tours !</p>
  </div>
  <!-- END -->

  <!-- GOAL -->
  <div class="statement-section statement-goal">
    <h1><span class="icon icon-goal">&nbsp;</span><span>Objectif</span></h1>
    <div class="statement-goal-content">
      <!-- BEGIN level1 -->
      Obtenez un score supérieur à votre adversaire en <const>120</const> tours en capturant les <b>Chrono-Balises</b> sur une arène en grille.
      <!-- END -->
      <!-- BEGIN level2 level3 -->
      Obtenez un score supérieur à votre adversaire en <const>120</const> tours en capturant les <b>Chrono-Balises</b> et en maintenant votre escouade tactique en vie sur une arène qui s'effondre.
      <!-- END -->
    </div>
  </div>

  <!-- RULES -->
  <div class="statement-section statement-rules">
    <h1><span class="icon icon-rules">&nbsp;</span><span>Règles</span></h1>
    <div class="statement-rules-content">
      <p>La partie se déroule sur une grille de dimensions impaires <var>width</var>&times;<var>height</var> à symétrie centrale. Les coordonnées suivent la convention standard : <var>x</var> croît vers la droite, <var>y</var> croît vers le bas et <const>(0, 0)</const> correspond au coin supérieur gauche. Chaque case possède l'un des états suivants :</p>
      <ul>
        <!-- BEGIN level1 -->
        <li><const>0</const> : Gouffre / Vide (infranchissable ; les unités ne peuvent pas s'y déplacer volontairement).</li>
        <li><const>1</const>, <const>2</const>, <const>3</const> : Case praticable (les valeurs d'intégrité n'ont aucun effet en Bois 3, car les cases ne s'effondrent pas dans cette division).</li>
        <!-- END -->
        <!-- BEGIN level2 level3 -->
        <li><const>0</const> : Gouffre / Vide (infranchissable ; les unités ne peuvent pas s'y déplacer volontairement et toute unité se retrouvant sur une case <const>0</const> est éliminée).</li>
        <li><const>1</const>, <const>2</const>, <const>3</const> : Case praticable avec son intégrité structurelle actuelle.</li>
        <!-- END -->
        <li><const>#</const> : Pilier indestructible (obstacle infranchissable).</li>
      </ul>

      <h3 style="font-size: 16px; font-weight: 700; padding-top: 10px">Ordre de Résolution d'un Tour</h3>
      <ol>
        <li><b>Déplacement Simultané (<action>MOVE</action> <var>x</var> <var>y</var> ou <action>WAIT</action>) :</b> Chaque unité avance de <const>1</const> case orthogonalement le long du plus court chemin praticable vers (<var>x</var>, <var>y</var>), sans jamais entrer volontairement sur une case vide (<const>0</const>) ou un pilier (<const>#</const>). Si deux unités tentent d'entrer sur la même case ou d'échanger leurs positions, ou si le pas d'une unité est bloqué par une unité immobile, les unités bloquées restent sur place.</li>
        <!-- BEGIN level3 -->
        <li><b>Poussée Tactique (<action>PUSH</action> <var>tx</var> <var>ty</var>) :</b> Toutes les commandes <action>PUSH</action> sont d'abord validées sur les positions post-déplacement (en vérifiant <var>cooldown</var> = <const>0</const> et que (<var>tx</var>, <var>ty</var>) est orthogonalement adjacente à l'unité agissante, soit une distance de Manhattan de <const>1</const>), et chaque pousseur valide voit immédiatement son <var>cooldown</var> passer à <const>2</const>.
          <br>Pour chaque <action>PUSH</action> valide ciblant une unité, la cible et les coordonnées de sa destination sont déterminées lors de la validation :
          <ul>
            <li>La cible est l'unité alliée ou adverse située en (<var>tx</var>, <var>ty</var>).</li>
            <li>La destination se trouve à <const>1</const> case au-delà de la cible, dans la direction allant du pousseur vers la cible.</li>
          </ul>
          Les poussées validées sont ensuite exécutées dans l'ordre des identifiants des unités pousseuses (unités du Joueur 0, puis du Joueur 1). Cependant :
          <ul>
            <li>Si une unité agissante a été éliminée avant d'exécuter sa propre action spéciale (<action>PUSH</action>, ou <action>BOMB</action> à l'étape suivante), cette action est annulée.</li>
            <li>Si la cible a été éliminée avant l'exécution du <action>PUSH</action>, celui-ci est annulé.</li>
          </ul>
          Chaque <action>PUSH</action> agit sur sa cible et utilise la destination déterminée lors de la validation, même si le pousseur ou la cible se sont déplacés entre-temps. Trois issues sont possibles :
          <ul>
            <li>Si elle est poussée contre un pilier (<const>#</const>) ou une autre unité, la cible reste sur place et son <var>cooldown</var> augmente de <const>2</const>.</li>
            <li>Si elle est poussée dans le vide (<const>0</const>) ou hors de la grille, la cible est <b>éliminée</b>. Si elle appartenait à l'adversaire, le pousseur gagne <b>+<const>15</const> points bonus</b> !</li>
            <li>Sinon, la cible est déplacée vers sa destination.</li>
          </ul>
        </li>
        <!-- END -->
        <!-- BEGIN level2 level3 -->
        <li><b>Démolition de Case (<action>BOMB</action> <var>tx</var> <var>ty</var>) :</b> Si <var>cooldown</var> vaut <const>0</const> et que la distance de Manhattan de l'unité agissante vers (<var>tx</var>, <var>ty</var>) vaut <const>1</const> ou <const>2</const>, réduit de <const>1</const> l'intégrité de la case (<var>tx</var>, <var>ty</var>) et passe le <var>cooldown</var> de l'unité à <const>2</const>. Si plusieurs unités bombardent la même case au même tour, les réductions d'intégrité se cumulent. Si l'intégrité tombe à <const>0</const>, la case s'effondre dans le vide : toute balise dessus est détruite et toute unité qui s'y trouve est <b>éliminée</b> !</li>
        <!-- END -->
        <!-- BEGIN level3 -->
        <li><b>Tempête Temporelle (Effondrement Annulaire) :</b> Tous les <const>20</const> tours (à partir du tour <const>20</const>), l'anneau extérieur actif de l'arène se dégrade. Un anneau de profondeur <var>k</var> regroupe toutes les cases telles que <const>min(x, width - 1 - x, y, height - 1 - y) = k</const>, en commençant à <var>k</var> = <const>0</const> au tour <const>20</const> puis en augmentant de <const>1</const> tous les <const>20</const> tours jusqu'à <var>k</var> = <const>height / 2 - 2</const> (<const>3</const> vagues pour hauteur <const>9</const>, <const>4</const> vagues pour hauteur <const>11</const>, et <const>5</const> vagues jusqu'au tour <const>100</const> sur <const>13</const>&times;<const>13</const>, en préservant toujours un sanctuaire central d'au moins <const>3</const>&times;<const>3</const> cases). Sur cet anneau :
          <ul>
            <li>Chaque case praticable (<const>1</const>&ndash;<const>3</const>) perd <const>1</const> point d'intégrité et s'effondre dans le vide (<const>0</const>) si elle atteint <const>0</const>.</li>
            <li>Chaque pilier (<const>#</const>) est fissuré par la tempête et devient une case praticable d'intégrité <const>1</const>.</li>
          </ul>
        </li>
        <!-- END -->
        <!-- BEGIN level1 -->
        <li><b>Capture des Balises &amp; Score :</b> À la fin de chaque tour, une unité située sur une Chrono-Balise active la capture pour son propriétaire. Une fois capturée, la balise reste sous le contrôle de ce joueur même lorsque l'unité quitte la case, jusqu'à ce qu'une unité adverse s'y arrête (transférant le contrôle). À la fin de chaque tour, chaque joueur gagne :
        <!-- END -->
        <!-- BEGIN level2 level3 -->
        <li><b>Capture des Balises &amp; Score :</b> À la fin de chaque tour, une unité située sur une Chrono-Balise active la capture pour son propriétaire. Une fois capturée, la balise reste sous le contrôle de ce joueur même lorsque l'unité quitte la case, jusqu'à ce qu'une unité adverse s'y arrête (transférant le contrôle) ou que la case s'effondre dans le vide. À la fin de chaque tour, chaque joueur gagne :
        <!-- END -->
          <ul>
            <li><b>+<const>2</const> points</b> par Chrono-Balise contrôlée,</li>
            <li><b>+<const>1</const> point</b> par unité en vie.</li>
          </ul>
          <!-- BEGIN level2 level3 -->
          Si toutes les unités d'un joueur sont éliminées, la partie s'arrête immédiatement et le survivant reçoit <b>+<const>20</const> points bonus</b> par unité encore en vie.
          <!-- END -->
        </li>
      </ol>
      <h3 style="font-size: 16px; font-weight: 700; padding-top: 10px">Actions inexécutables</h3>
      <p>Chaque ligne d'unité accepte au maximum une commande de déplacement et une action spéciale facultative ; soumettre plusieurs commandes de déplacement ou plusieurs actions spéciales sur une même ligne est une erreur de syntaxe qui entraîne la défaite.</p>
      <p>Les actions syntaxiquement valides qui ne peuvent pas être exécutées n'entraînent pas la défaite :</p>
      <ul>
        <li><action>MOVE</action> hors de la grille, vers une case vide (<const>0</const>) ou un pilier (<const>#</const>) adjacent, ou vers une case occupée par une unité alliée ou adverse qui ne libère pas la case : ignoré (l'unité reste sur place).</li>
        <!-- BEGIN level2 level3 -->
        <li><action>BOMB</action> avec <var>cooldown</var> &gt; <const>0</const>, hors de la grille ou hors de la distance de Manhattan <const>1</const>&ndash;<const>2</const> : ignoré (ne déclenche pas la recharge). Cibler un pilier (<const>#</const>) ou une case vide (<const>0</const>) à portée avec <var>cooldown</var> = <const>0</const> n'a aucun effet sur la case, mais passe tout de même le <var>cooldown</var> à <const>2</const>.</li>
        <!-- END -->
        <!-- BEGIN level3 -->
        <li><action>PUSH</action> avec <var>cooldown</var> &gt; <const>0</const> ou hors distance de Manhattan <const>1</const> : ignoré (ne déclenche pas la recharge). Cibler une case sans unité à distance de Manhattan <const>1</const> avec <var>cooldown</var> = <const>0</const> n'a aucun effet sur le plateau, mais passe tout de même le <var>cooldown</var> à <const>2</const>. Pousser une unité contre un pilier (<const>#</const>) ou une autre unité est valide (comme indiqué ci-dessus, la cible reste sur place et son <var>cooldown</var> augmente de <const>2</const>).</li>
        <!-- END -->
      </ul>

      <!-- VICTORY CONDITIONS -->
      <div class="statement-victory-conditions">
        <div class="icon victory"></div>
        <div class="blk">
          <div class="title">Conditions de Victoire</div>
          <div class="text">
            <ul style="padding-bottom:0">
              <!-- BEGIN level1 -->
              <li>Vous avez plus de points que votre adversaire à la fin de la partie (après <const>120</const> tours).</li>
              <!-- END -->
              <!-- BEGIN level2 level3 -->
              <li>Vous avez plus de points que votre adversaire à la fin de la partie (après <const>120</const> tours ou lorsqu'une escouade est éliminée).</li>
              <!-- END -->
            </ul>
          </div>
        </div>
      </div>

      <!-- DEFEAT CONDITIONS -->
      <div class="statement-lose-conditions">
        <div class="icon lose"></div>
        <div class="blk">
          <div class="title">Conditions de Défaite</div>
          <div class="text">
            <ul style="padding-bottom:0">
              <li>Vous avez moins de points que votre adversaire à la fin de la partie.</li>
              <li>Votre programme ne répond pas dans le temps imparti ou affiche une commande mal formée / non reconnue.</li>
            </ul>
          </div>
        </div>
      </div>
    </div>
  </div>

  <!-- PROTOCOL -->
  <div class="statement-section statement-protocol">
    <h1><span class="icon icon-protocol">&nbsp;</span><span>Entrées &amp; Sorties du Jeu</span></h1>
    <div class="blk">
      <div class="title">Entrées d'Initialisation</div>
      <div class="text">
        <p><span class="statement-lineno">Ligne 1 :</span> 3 entiers séparés par des espaces <var>width</var>, <var>height</var> et <var>leagueLevel</var>, la largeur et la hauteur de la grille ainsi que la division Bois actuelle (<const>3</const> pour Bois 3, <const>2</const> pour Bois 2, <const>1</const> pour Bois 1).</p>
      </div>
    </div>
    <div class="blk">
      <div class="title">Entrées pour un Tour de Jeu</div>
      <div class="text">
        <p><span class="statement-lineno">Ligne 1 :</span> un entier <var>turn</var>, le numéro du tour courant (<const>1</const> à <const>120</const>).</p>
        <p><span class="statement-lineno">Les <var>height</var> lignes suivantes :</span> une chaîne de caractères <var>row</var> de longueur <var>width</var> représentant une ligne de la grille (<const>0</const> pour le vide, <const>1</const>&ndash;<const>3</const> pour l'intégrité d'une case, ou <const>#</const> pour un pilier indestructible).</p>
        <p><span class="statement-lineno">Ligne suivante :</span> un entier <var>unitCount</var>, le nombre total d'unités en vie sur la grille.</p>
        <p><span class="statement-lineno">Les <var>unitCount</var> lignes suivantes :</span> 5 entiers séparés par des espaces <var>unitId</var>, <var>owner</var>, <var>x</var>, <var>y</var> et <var>cooldown</var> :</p>
        <ul>
          <li><var>unitId</var> : identifiant unique de l'unité.</li>
          <li><var>owner</var> : <const>0</const> si l'unité vous appartient (vos unités sont toujours listées en premier), <const>1</const> si elle appartient à votre adversaire.</li>
          <li><var>x</var>, <var>y</var> : coordonnées de l'unité sur la grille.</li>
          <!-- BEGIN level1 -->
          <li><var>cooldown</var> : vaut toujours <const>0</const> en Bois 3, les actions spéciales n'étant pas disponibles dans cette division.</li>
          <!-- END -->
          <!-- BEGIN level2 level3 -->
          <li><var>cooldown</var> : nombre de tours restants avant que cette unité puisse utiliser une action spéciale.</li>
          <!-- END -->
        </ul>
        <p><span class="statement-lineno">Ligne suivante :</span> un entier <var>beaconCount</var>, le nombre de Chrono-Balises actives.</p>
        <p><span class="statement-lineno">Les <var>beaconCount</var> lignes suivantes :</span> 3 entiers séparés par des espaces <var>bx</var>, <var>by</var> et <var>beaconOwner</var>, les coordonnées de la balise et son propriétaire (<const>-1</const> si neutre, <const>0</const> si elle est à vous, <const>1</const> si elle est à l'adversaire).</p>
      </div>
    </div>
    <div class="blk">
      <div class="title">Sortie pour un Tour de Jeu</div>
      <div class="text">
        <p><span class="statement-lineno">Une ligne par unité en vie que vous possédez</span> (dans l'ordre exact où elles apparaissent en entrée), contenant une commande de déplacement :</p>
        <ul>
          <li><action>MOVE</action> <var>x</var> <var>y</var> pour déplacer l'unité vers les coordonnées entières (<var>x</var>, <var>y</var>).</li>
          <li><action>WAIT</action> pour laisser l'unité immobile.</li>
        </ul>
        <!-- BEGIN level2 -->
        <p>Une commande <action>MOVE</action> ou <action>WAIT</action> peut être suivie d'une action spéciale :</p>
        <ul>
          <li><action>BOMB</action> <var>tx</var> <var>ty</var> pour bombarder la case aux coordonnées entières (<var>tx</var>, <var>ty</var>).</li>
        </ul>
        <!-- END -->
        <!-- BEGIN level3 -->
        <p>Une commande <action>MOVE</action> ou <action>WAIT</action> peut être suivie d'une action spéciale :</p>
        <ul>
          <li><action>BOMB</action> <var>tx</var> <var>ty</var> pour bombarder la case aux coordonnées entières (<var>tx</var>, <var>ty</var>).</li>
          <li><action>PUSH</action> <var>tx</var> <var>ty</var> pour pousser une unité aux coordonnées entières (<var>tx</var>, <var>ty</var>).</li>
        </ul>
        <!-- END -->
        <!-- BEGIN level1 -->
        <p>Exemple : <action>MOVE 5 5</action></p>
        <!-- END -->
        <!-- BEGIN level2 level3 -->
        <p>Exemple : <action>MOVE 5 5 BOMB 6 5</action></p>
        <!-- END -->
        <p>Vous pouvez facultativement ajouter <action>MSG</action> <var>text</var> en fin de ligne pour afficher un message dans le viewer.</p>
      </div>
    </div>
    <div class="blk">
      <div class="title">Contraintes</div>
      <div class="text">
        <!-- BEGIN level1 -->
        <var>width</var> &isin; {<const>9</const>, <const>11</const>}, <var>height</var> &isin; {<const>9</const>, <const>11</const>} (<const>9</const>&times;<const>9</const>, <const>11</const>&times;<const>9</const> ou <const>11</const>&times;<const>11</const>)<br>
        <var>unitCount</var> = <const>2</const> (<const>1</const> par joueur, fixe)<br>
        <var>beaconCount</var> &isin; {<const>5</const>, <const>7</const>} (<const>5</const> sur <const>9</const>&times;<const>9</const>, <const>7</const> sur <const>11</const>&times;<const>9</const> / <const>11</const>&times;<const>11</const>, fixe pendant la partie)<br>
        <!-- END -->
        <!-- BEGIN level2 -->
        <var>width</var> &isin; {<const>9</const>, <const>11</const>, <const>13</const>}, <var>height</var> &isin; {<const>9</const>, <const>11</const>} (<const>9</const>&times;<const>9</const>, <const>11</const>&times;<const>9</const>, <const>11</const>&times;<const>11</const>, <const>13</const>&times;<const>9</const> ou <const>13</const>&times;<const>11</const>)<br>
        <const>2</const> &le; <var>unitCount</var> &le; <const>4</const> (fixe à <const>4</const> au départ : <const>2</const> par joueur)<br>
        <const>0</const> &le; <var>beaconCount</var> &le; <const>9</const> (démarre à <const>5</const>, <const>7</const> ou <const>9</const> selon la taille de l'arène)<br>
        <!-- END -->
        <!-- BEGIN level3 -->
        <var>width</var> &isin; {<const>9</const>, <const>11</const>, <const>13</const>}, <var>height</var> &isin; {<const>9</const>, <const>11</const>, <const>13</const>} (<const>9</const>&times;<const>9</const>, <const>11</const>&times;<const>9</const>, <const>11</const>&times;<const>11</const>, <const>13</const>&times;<const>9</const>, <const>13</const>&times;<const>11</const> ou <const>13</const>&times;<const>13</const>)<br>
        <const>2</const> &le; <var>unitCount</var> &le; <const>8</const> (démarre à <const>4</const>, <const>6</const> ou <const>8</const> selon la taille de l'arène : <const>2</const>, <const>3</const> ou <const>4</const> par joueur)<br>
        <const>0</const> &le; <var>beaconCount</var> &le; <const>9</const> (démarre à <const>5</const>, <const>7</const> ou <const>9</const> selon la taille de l'arène)<br>
        <!-- END -->
        Temps de réponse pour le premier tour &le; <const>1000</const> ms<br>
        Temps de réponse par tour &le; <const>50</const> ms<br>
        Nombre maximum de tours : <const>120</const>
      </div>
    </div>
  </div>

  <!-- CODE SOURCE -->
  <div class="statement-section statement-examples">
    <h1><span class="icon icon-example">&nbsp;</span><span>Code Source</span></h1>
    <div class="statement-examples-text">
      <p>Le code source de l'arbitre (Referee) et du viewer est disponible sur GitHub :
        <a href="https://github.com/CGphilRG/codingame-chrono-tactics" target="_blank" rel="noopener noreferrer">https://github.com/CGphilRG/codingame-chrono-tactics</a>
      </p>
    </div>
  </div>

  <!-- CRÉDITS -->
  <div class="statement-section statement-examples">
    <h1><span class="icon icon-example">&nbsp;</span><span>Crédits</span></h1>
    <div class="statement-examples-text">
      <p>Conception originale inspirée des jeux tactiques au tour par tour sur grille, notamment <i>Into the Breach</i> de <b>Subset Games</b> (mécaniques de poussée positionnelle et dangers environnementaux) et des jeux d'arène qui se rétrécit. Développé avec le SDK officiel <b>CodinGame Game Engine</b>.</p>
    </div>
  </div>
</div>
