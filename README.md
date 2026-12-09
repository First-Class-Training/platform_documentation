# First Class platform docs

User manuals and SACAA compliance guidance for the First Class platform, built with [Zensical](https://zensical.org).

## Working on the docs

```sh
./claude.sh                 # Claude Code with the fc-brand plugin loaded
uv run zensical serve       # live preview at http://localhost:8000
uv run zensical build       # static site in site/
```

`claude.sh` finds the fc-brand plugin in a `control_plane_plugins` checkout beside this repo or beside any folder above it. To use another copy, set `FC_BRAND_PLUGIN_DIR`.

## Layout

- `zensical.toml`: site config and navigation. Add every new page to `nav`.
- `docs/manuals/`: user manuals. Copy `docs/manuals/example.md` to start a new page.
- `docs/sacaa/`: SACAA compliance guidance.
- `docs/stylesheets/brand.css`: the First Class theme (colours, fonts, logo, screenshot and video styles).
- `docs/assets/`: brand assets copied from the fc-brand plugin.

## Conventions

**Screenshots.** Put screenshots in an `images/` folder beside the page that uses them. Mark them `.screenshot` and give each one alt text and a caption:

```markdown
![The cohort page with the Add learner button highlighted](images/cohort-add-learner.png){ .screenshot loading=lazy }
/// caption
The **Add learner** button sits at the top right of the cohort page.
///
```

**Videos.** Wrap YouTube embeds in a `video` div so they scale. Use the `youtube-nocookie.com` domain:

```html
<div class="video">
  <iframe src="https://www.youtube-nocookie.com/embed/VIDEO_ID" title="What the video shows" loading="lazy" allowfullscreen></iframe>
</div>
```

**Writing.** Follow the First Class voice: sentence-case headings, British English, and the Oxford comma. Spell out "approved training organisation (ATO)" the first time it appears on a page. The `fc-brand:brand-voice` and `fc-brand:fix-prose` skills check this for you.

## Brand assets

The files in `docs/assets/` are copied from `control_plane_plugins/plugins/fc-brand-plugin/brand/` so the site builds without that checkout. If the brand changes, update the plugin first, then copy the files across again.

| Here | Source in the plugin |
| :-- | :-- |
| `brand/fc-logo.svg` | `logo/fc vector trimmed.svg` (full colour, for light mode) |
| `brand/fc-logo-white.svg` | `logo/white vector trimmed.svg` (reversed, for dark mode) |
| `brand/favicon.png` | `logo/favicon.png` |
| `fonts/*` | `fonts/` (Outfit, DM Sans, and IBM Plex Mono, with their SIL OFL 1.1 licences) |
