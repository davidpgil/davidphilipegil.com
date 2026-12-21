# Using the site

The site is a static portfolio with these pages:

- **Home** (`index.html`): hero, featured projects, and a short capabilities section.
- **Work** (`projects.html`): every project with category filters.
- **Project pages** (`projects/<slug>.html`): one page per project, with a summary, tools, and media.
- **Resume** (`resume.html`): the resume content as a web page, plus a link to the PDF.
- **Contact** (`contact.html`): email, LinkedIn, and GitHub.
- **Not found** (`404.html`): the custom error page.

The resume PDF is served at `/David_Philipe_Gil_Resume.pdf` and is linked from the navigation and the resume page.

The featured projects on the home page follow the order of `src/projects.json`: Hermes Stage first in the large slot, then the next entries in file order.
