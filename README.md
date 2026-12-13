# Inspire: A Charlotte Mason Gathering

A website for the April 24, 2027 gathering at Metropolitan Bible Church in Ottawa, using the selected Library design.

- `index.html` — the main invitation, event details, gathering description, and contact link.
- `save-the-date.html` — the minimal invitation with the Library photo, Charlotte Mason quote, and a Google Maps link to the church at 2176 Prince of Wales Drive, Ottawa.
- `living-library.html` — redirects older preview links to the main page, preserving section links.

Plain HTML and CSS, with locally hosted fonts and images. No build step, accounts, analytics, or backend. Serve the repository root locally with `python -m http.server 4173`. GitHub Pages publishes the root of `main` at https://inspirecm.ca/.

Event name, date, city, and venue are confirmed. Registration, hours, and pricing are unannounced. The contact address is inspirecmgathering@gmail.com.

## Assets

Photos from Unsplash, stored locally:
- Library: [Alfons Morales](https://unsplash.com/photos/ylswjsy7stw), image `photo-1507842217343-583bb7270b66`.
- Coffee with friends: [Nathan Dumlao](https://unsplash.com/photos/6VhPY27jdps), image `photo-1495474472287-4d71bcdd2085`.

The Save the Date page uses the Library photo credited above, with the Charlotte Mason quote, attribution, and ornament displayed over it. Its existing social preview still uses [Books near Cup of Coffee by Suzy Hazelwood](https://www.pexels.com/photo/books-near-cup-of-coffee-12687087/), retained as `assets/vintage-books-and-coffee.jpg`. That photo is free for website and social media use under the [Pexels License](https://www.pexels.com/license/); attribution is not required. Run `scripts/create-save-date-image.ps1` to rebuild the existing `assets/save-the-date-vintage-social.jpg` preview.

Earlier design images are retained as unused assets.

Botanical illustrations and favicon are project-native SVG. Cormorant Garamond, DM Sans, and Lora are locally hosted Google Fonts; see the font license files in `assets/`.
