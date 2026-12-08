Registre paroissial de décès de Rognac, folio 9r (1719-1720)

Double édition XML-TEI, semi-diplomatique et courante, du folio 9r d'un
registre paroissial de décès de la commune de Rognac (Bouches-du-Rhône),
durant l'épidémie de peste de 1720 (neuf actes, du 17 septembre au
2 octobre 1720).

L'édition s'inscrit dans un projet d'étude de l'INED (Institut national
d'études démographiques) sur l'extension de la peste de Marseille aux communes
du pourtour de l'étang de Berre, dans le cadre d'un cours du Master Humanités
Classiques et Patrimoine (HCP) de l'Université Côte d'Azur.

Consulter l'édition en ligne : https://<votre-compte>.github.io/<nom-du-dépôt>/
(l'adresse exacte apparaît dans Settings → Pages une fois le site activé).

Contenu du dépôt







Fichier



Rôle





index.html



Page d'accueil : fac-similé et transcription en parallèle, double édition, index des personnes et des lieux





edition.xml



Transcription encodée en XML-TEI P5 (source de l'édition)





edition.xsl



Feuille XSLT 1.0 régénérant la page HTML à partir du XML-TEI





img/fol_9r.jpg



Photographie du folio 9r (AD Bouches-du-Rhône, 202 E 247-6)





LICENSE



Licence de réutilisation





.nojekyll



Désactive le traitement Jekyll de GitHub Pages (fichier vide)

Principes d'édition

Le texte est transcrit une seule fois selon le principe de la double lecture :





Édition semi-diplomatique : la graphie et les abréviations de l'original
sont conservées (decedé, cinq(uan)te, S(ieu)r), ainsi que les fins de
ligne du manuscrit et les mentions de marge droite ;



Édition courante : abréviations développées et graphie normalisée
(décédé, cinquante, Sieur).

Chaque variante est encodée par un élément choice regroupant
orig/reg (graphie) ou abbr/expan (abréviations). La feuille XSLT
produit les deux lectures dans la même page HTML, avec bascule entre les deux.

Structure de la source TEI





facsimile/surface/zone : photographie du folio et zones alignées sur les
actes, avec renvois start vers les divisions de texte ;



div type="folio" : en-tête du folio (numéro, timbre de la généralité,
titre Tempus pestilentie) ;



div type="act" : un acte de sépulture, avec datation, corps du texte et
mention marginale ;



listPerson et listPlace (dans le teiHeader) : fichiers d'autorités
alimentant les index ;



renvois réciproques entre texte et index par attributs ref et target.

Regénérer la page HTML

xsltproc edition.xsl edition.xml > index.html

(ou avec Saxon : saxon -s:edition.xml -xsl:edition.xsl -o:index.html)

Transcription

Gaëlle Le Dantec. Responsable de l'encodage XML-TEI : étudiant/e de Master 1 HCP.

Droits de diffusion et de reproduction : Gaëlle Le Dantec, CEPAM, UMR 7264,
24 avenue des Diables Bleus, 06300 Nice.

Licence

Contenu textuel (transcription et encodage) : CC BY 4.0
sauf indication contraire.
