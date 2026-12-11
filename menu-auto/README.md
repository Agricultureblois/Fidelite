# Publication automatique du menu du jour

Chaque matin du lundi au vendredi, une tâche programmée de Claude :

1. lit le menu partagé de l'**Ardoise de l'Agri** (document `ardoise/menu` de l'artefact) ;
2. ne fait rien si la date de ce menu n'est pas celle du jour (menu pas mis à jour) ;
3. génère les deux images avec `node menu-auto/render.js menu.json` :
   `images/AAAA-MM-JJ-post.jpg` (1080×1350) et `images/AAAA-MM-JJ-story.jpg` (1080×1920) ;
   Le fond change chaque jour : rotation parmi les 6 fonds de la saison de l'Ardoise (voir `FONDS` dans `render.js`) ;
4. les pousse sur ce dépôt (seuls les 7 derniers jours sont gardés), d'où Meta les récupère par le lien direct
   `https://raw.githubusercontent.com/agricultureblois/fidelite/main/menu-auto/images/…` ;
5. vers 6h00, appelle la fonction Supabase `publier-ardoise` (projet `agriculture-fidelite`), qui publie directement via l'API Graph de Meta :
   post + story Facebook, story Instagram (pas de post Instagram). Légende : `node menu-auto/caption.js menu.json`.
   Jeton Meta : secret `META_PAGE_TOKEN` de la fonction (jeton utilisateur longue durée, la fonction en déduit le jeton de page),
   `META_IG_ID` = compte Instagram. Metricool n'est plus utilisé depuis le 11/12/2026.

`ardoise.html` est une copie de l'Ardoise : si le design de l'Ardoise change, recopier la nouvelle version ici.
Polices Lora et Inter (SIL Open Font License) incluses dans `fonts/`, car Google Fonts n'est pas joignable depuis la tâche.
