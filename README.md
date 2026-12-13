# Mistborne Apps — portfolio

Site vitrine de **Mistborne Apps**, studio indépendant d’applications natives pour l’écosystème Apple.

**En ligne :** https://mbptb94.github.io/mistborne-apps/

| App | Plateformes | Page de présentation |
| --- | --- | --- |
| Mixtape | iPhone, iPad | [site dédié](https://mbptb94.github.io/mixtape/) (dépôt `mixtape`) |
| Stride | iPhone, iPad, Apple Watch | [site dédié](https://mbptb94.github.io/Stride-Landing-Page/) (dépôt `Stride-Landing-Page`) |
| The Last Lantern | iPhone | [`/the-last-lantern/`](https://mbptb94.github.io/mistborne-apps/the-last-lantern/) |
| Écho | iPhone | [`/echo/`](https://mbptb94.github.io/mistborne-apps/echo/) |
| Vitre | Mac | [`/vitre/`](https://mbptb94.github.io/mistborne-apps/vitre/) |

L’accueil sert de point d’entrée : chaque app a un bouton « Découvrir … » vers sa page.
Les apps qui n’avaient pas encore de page en ont une ici, dans le design Mistborne ; Mixtape
et Stride gardent leur site existant pour ne pas maintenir deux versions du même contenu.
Chaque page d’app peut servir d’URL marketing et d’assistance dans App Store Connect.

## Principes techniques

- **Zéro dépendance, zéro build** : HTML, CSS et JavaScript natifs, servis tels quels.
- **Aucune ressource tierce** : pas de police Google, pas de CDN, pas de traqueur. Une politique CSP stricte (`default-src 'self'`) l’impose.
- **Accessibilité** : lien d’évitement, textes alternatifs, focus visible, `prefers-reduced-motion` respecté.
- **Performance** : images redimensionnées (budget de 400 Kio par image, vérifié en CI), chargement différé, dimensions déclarées.
- **SEO / partage** : balises Open Graph, `sitemap.xml`, `robots.txt`, page 404 personnalisée.

## Structure

```text
site/                  Tout ce qui est publié
  index.html           Accueil : présentation du studio et des apps
  the-last-lantern/    Page dédiée de The Last Lantern
  echo/                Page dédiée d’Écho
  vitre/               Page dédiée de Vitre
  404.html             Page « Perdu dans la brume »
  css/styles.css       Thème nuit, lune et brume
  js/init.js           Active les animations si JS est disponible
  js/main.js           En-tête au défilement, apparitions progressives
  assets/brand/        Logos, favicon, image de partage
  assets/apps/         Icônes et captures des applications
scripts/               Outils de vérification et d’optimisation
.github/workflows/     CI et déploiement
```

## Travailler en local

```bash
python3 -m http.server 8000 --directory site
```

Puis ouvrir http://localhost:8000.

Vérifications identiques à la CI (les deux premières nécessitent Node.js) :

```bash
npx html-validate "site/**/*.html"
npx stylelint --config .stylelintrc.json "site/**/*.css"
bash scripts/check-links.sh site
bash scripts/check-assets.sh site 400
```

### Ajouter une application

1. Optimiser les visuels :
   ```bash
   scripts/optimize-images.sh icon chemin/AppIcon.png site/assets/apps/mon-app-icon.png
   scripts/optimize-images.sh shot chemin/capture.png site/assets/apps/mon-app-shot.jpg
   ```
2. Dupliquer un bloc `<article class="app">` dans `site/index.html` et lui donner un `data-app`.
3. Déclarer sa couleur d’accent dans `site/css/styles.css` (`.app[data-app="…"]` et `body[data-app="…"]`).
4. Copier un dossier de page d’app (par exemple `site/echo/`), adapter les textes, puis l’ajouter à `sitemap.xml`
   et à la liste « Les autres apps » des autres pages.

## Intégration et déploiement

Le workflow [`.github/workflows/deploy.yml`](.github/workflows/deploy.yml) :

1. **Vérifications** (chaque push et pull request) : validation HTML, CSS, liens et ancres locales, budget de poids des images.
2. **Lighthouse** : audit de l’accueil et des pages d’app. Échec si accessibilité < 95, SEO < 90 ou bonnes pratiques < 90 ; alerte si performance < 85. Les rapports sont téléchargeables dans les artefacts du run ([`lighthouserc.json`](lighthouserc.json)).
3. **Déploiement** (branche `main` uniquement, après vérifications) : publication de `site/` sur GitHub Pages.
4. **Test de fumée** : le site publié doit répondre HTTP 200 et contenir « Mistborne Apps ».

Dependabot tient les actions GitHub à jour chaque mois.

## Droits

© Mistborne Apps. Logos, captures et contenus : tous droits réservés.
