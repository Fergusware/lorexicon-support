# Project Guidance

## Project Overview

Lorexicon is a GM assistant for Pathfinder 2e Remaster, available as both a **Foundry VTT module** and a standalone **web application** (Lorexicon Web at https://app.fergusware.com). This **public repository** is the support and documentation hub; the actual codebase is proprietary and hosted privately. This repo handles:

- User-facing documentation (Jekyll site hosted on GitHub Pages)
- Issue tracking (bug reports, feature requests)
- Release distribution (module manifest + zip downloads)
- Community discussion

## Repository Structure

- `docs/` — Jekyll documentation site (guides, FAQ, examples, prompt inspiration)
- `docs/_layouts/`, `docs/_includes/`, `docs/css/` — Jekyll templating and styling
- `docs/examples/` — Sample creations showcasing module capabilities
- `docs/inspiration/` — Prompt idea starters organized by creation type
- `manifests/module.json` — Foundry module manifest (version, compatibility, download URLs)
- `.github/ISSUE_TEMPLATE/` — Bug report and feature request templates

## Documentation Site

Built with Jekyll using the `pages-themes/minimal@v0.2.0` remote theme. Config is in `docs/_config.yml`. Deployed via GitHub Pages at https://support.fergusware.com/lorexicon-support/.

The site automatically rebuilds and deploys whenever changes are merged to `main`. This is configured on the GitHub side (Settings > Pages), not in the repository.

## Formatting

- Prettier is the formatter (VS Code default formatter: `esbenp.prettier-vscode`)
- 2-space indentation, format-on-save for JS, JSON, Markdown, HTML, CSS
- ESLint auto-fix on save
- `docs/_layouts/default.html` is excluded from Prettier (see `.prettierignore`)

## Release Process

When updating a release:
1. Update version in `manifests/module.json` (version field, download URL)
2. Update `CHANGELOG.md` with the new version's changes
3. Commit and tag the release

The manifest download URL follows the pattern:
`https://github.com/Fergusware/lorexicon-support/releases/download/v{VERSION}/lorexicon-{VERSION}.zip`

## Module Compatibility

- Foundry VTT module: minimum v12, verified v13.351, maximum v13
- Pathfinder 2e System: minimum v6.12.4
- Lorexicon Web: any modern browser + Patreon account (no Foundry required)

## Writing Style

All user-facing text must follow the project's distinctive Renaissance Faire barker voice — theatrical, warm, and steeped in RPG metaphor while remaining clear and accurate.

- Use theatrical but accessible phrasing ("Aye," "Fear not," "Behold") without sacrificing clarity. Treat readers as brave travelers or intrepid GMs; never talk down to them.
- Translate technical concepts into fantasy equivalents when it helps: API calls are rituals, monthly quotas are spell slots, authentication is forging a Patreon pact, data is runes, and features are arcane arts. Keep the real meaning clear and vary metaphors rather than repeating them in nearby sentences.
- Be confident but honest about product capabilities and limitations.
- Use title case headings; they may include one thematic emoji. FAQ questions stay direct and modern; answers may use the barker voice. Guides use numbered chapters. Keep table content concise and literal. Add brief italicized encouragement at section ends when it fits.
- Preserve technical accuracy for version numbers, character limits, and policies. Avoid "thee/thou/thy" in guides and FAQs, invented lore that contradicts the product, and generic assistant phrases such as "I'd be happy to help" or "Great question!"
Never add terms like "AI-powered," "AI-driven," or "artificial intelligence" to user-facing Lorexicon text. The RPG community is broadly hostile to overt AI branding. The existing FAQ handles the technical reality delicately in its "Technical & Models" section — that is sufficient. Everywhere else, use the project's fantasy vocabulary ("arcane engine," "forge," "enchanted quill") and avoid drawing attention to the AI backend.
