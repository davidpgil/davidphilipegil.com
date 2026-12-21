# Configuration

Site content lives in two JSON files under `src/`.

## `src/content.json`

- `marquee`: tool names shown in the scrolling strip.
- `capabilities`: the home page capability cards (`title`, `text`).
- `resume`: the resume page content.
  - `summary`: the resume summary paragraph.
  - `skills`: list of `{name, text}` rows.
  - `jobs`: list of `{title, company, when, where, points}` entries.
  - `education`: list of education lines.

The resume page headline and lede are set in `src/templates/resume.html`, not in `content.json`.

## `src/projects.json`

`projects` is a list of project objects. Each project has:

- `slug`: output file name under `projects/`.
- `title`, `category`, `summary`, `tools`.
- `cover`, `hero`: image path and dimensions, with alt text.
- `pixel`, `contain`, `tile_class`, `hero_fit`: display options.
- `tile`, `home_tile`: grid classes for the work and home pages.
- `blocks`: ordered media blocks (`note`, `links`, `images`).

The first six projects are the home page featured set, in file order.
