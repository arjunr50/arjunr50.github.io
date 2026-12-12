# arjunr50.github.io

My personal portfolio: **[arjunr50.github.io](https://arjunr50.github.io)**

A fast, statically generated site written in Dart with [Jaspr](https://jaspr.site). Content is
fetched from a small API at build time and pre-rendered to plain HTML, so the page loads instantly
and ships no framework runtime to the browser.

## Features

- **Static pre-rendering**: every page is plain HTML and CSS, fully indexable by search engines
- **No client framework**: about 5 KB of vanilla JavaScript for the interactive bits
- **Dark and light themes** with a circular reveal transition, remembered between visits
- **Responsive layout** for phones, tablets and desktops
- **Skill icons** from [Devicon](https://devicon.dev), downloaded and inlined at build time
- **Accessible**: semantic HTML, keyboard navigation, and support for reduced motion
- **Automatic deploys** to GitHub Pages with GitHub Actions, plus a daily content refresh

## Tech stack

| Area | Tools |
|---|---|
| Site | [Dart](https://dart.dev), [Jaspr](https://jaspr.site) (static mode), [jaspr_router](https://pub.dev/packages/jaspr_router) |
| Styling | Plain CSS with custom properties for theming |
| Interactivity | Vanilla JavaScript |
| Content | Node.js + Express + MongoDB API (separate repository) |
| Hosting | GitHub Pages, deployed with GitHub Actions |

## Getting started

### Prerequisites

- [Dart SDK](https://dart.dev/get-dart) 3.10 or later
- The Jaspr CLI:

  ```sh
  dart pub global activate jaspr_cli
  ```

### Run locally

The content API needs a key, which is read from the `PORTFOLIO_API_KEY` environment variable
and is never stored in this repository.

```sh
dart pub get

# macOS / Linux
export PORTFOLIO_API_KEY=<your-key>

# Windows PowerShell
$env:PORTFOLIO_API_KEY = "<your-key>"

jaspr serve    # dev server with hot reload at http://localhost:8080
jaspr build    # production build in build/jaspr
```

### Run the tests

```sh
dart test
```

## Using this as a template

You are welcome to fork this project for your own portfolio. The content API is private, so point
the site at your own backend by changing `baseUrl` in `lib/core/config/api_config.dart`.

The site expects `GET /portfolio` (with an `X-API-Key` header) to return:

```json
{
  "success": true,
  "data": {
    "personal": {
      "name": "Your Name",
      "title": ["Job title one", "Job title two"],
      "description": "One-line summary shown in the hero",
      "about": "A paragraph for the About section",
      "no_of_projects": 5,
      "exp": 3.4,
      "email": "you@example.com",
      "phone": "+00 0000000000",
      "location": ["City", "Country"],
      "contact": "A short message for the Contact section",
      "github": "https://github.com/you",
      "linkedin": "https://www.linkedin.com/in/you"
    },
    "projects": [
      {
        "title": "Project name",
        "description": "What it does",
        "image": ["https://example.com/cover.png"],
        "url": "https://github.com/you/project",
        "tech_stack": ["Flutter", "Firebase"],
        "category": "Mobile App"
      }
    ],
    "technology": [
      { "name": "Flutter", "icon": "flutter", "category": "Mobile Development" }
    ]
  }
}
```

**Notes on the fields**

- `url` is optional. When set, the whole project card links to it.
- Projects are shown newest first, which is the reverse of the order returned.
- `icon` accepts:
  - a [Devicon](https://devicon.dev) name such as `flutter`, or `firebase/plain` for another style
  - a path to a file in `web/`, such as `/images/tech/sql.svg`
  - a full image URL

## Project structure

The code follows a clean architecture: `presentation → domain ← data`. The domain layer is plain
Dart and does not depend on HTTP or Jaspr.

```
lib/
  main.server.dart        Entry point: loads content, wires dependencies, renders the page
  app.dart                Routes
  core/                   Configuration, HTTP client, shared utilities
  shared/components/      Components used across pages (icons, footer)
  features/
    portfolio/
      domain/             Entities, repository contract, GetPortfolio use case
      data/               JSON models, data sources, repository implementation
      presentation/       Home page, its sections and components
    privacy_policy/       Privacy policy page for the TUDU app
web/
  css/styles.css          All styles, with dark and light theme tokens
  js/main.js              Theme toggle, typewriter, navigation, animations
  images/ fonts/ icons/   Static assets
test/                     Unit tests
```

## Deployment

`.github/workflows/deploy.yml` builds the site and deploys it to GitHub Pages:

- on every push to the `jaspr` branch
- every day, so content changes in the API go live automatically
- manually, from the **Actions** tab

If the API cannot be reached, the build fails and the live site stays as it was.

To set it up in your own fork:

1. In **Settings → Pages**, set **Source** to **GitHub Actions**.
2. In **Settings → Secrets and variables → Actions**, add a secret named `PORTFOLIO_API_KEY`.

## Contact

- GitHub: [@arjunr50](https://github.com/arjunr50)
- LinkedIn: [Arjun R](https://www.linkedin.com/in/arjun-r--/)
