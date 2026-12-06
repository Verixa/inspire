# Inspire: A Charlotte Mason Gathering

A public design exploration for the April 24, 2027 gathering at Metropolitan Bible Church in Ottawa. The front page links to two complete visual directions:

- `living-library.html` — The Living Library
- `around-the-table.html` — Around the Table

`save-the-date.html` is the minimal public invitation in the Living Library style. Share https://inspirecm.ca/save-the-date.html on social media; it includes a dedicated preview image and a Google Maps link to the church at 2176 Prince of Wales Drive, Ottawa. The home page remains the two-option design chooser.

`save-the-date-table.html` is the same minimal invitation in the Around the Table style, with warm clay colours, modern typography, and the existing books-and-pastries image. Share https://inspirecm.ca/save-the-date-table.html. Rebuild its social preview with `scripts/create-save-date-image.ps1 -Style table`.

Plain HTML, CSS, and a small script for copying design links. No build step, accounts, analytics, or backend. Serve the repository root locally with `python -m http.server 4173`. GitHub Pages publishes the root of `main`.

Event name, date, city, and venue are confirmed. All other prose is proposed copy. Registration, hours, pricing, and programme are intentionally unannounced. The contact email comes from the supplied previous invitation. Review pages ask search engines not to index them while the design is being chosen.

## Assets

Photos from Unsplash, stored locally:
- Library: [Alfons Morales](https://unsplash.com/photos/ylswjsy7stw), image `photo-1507842217343-583bb7270b66`.
- Coffee with friends: [Nathan Dumlao](https://unsplash.com/photos/6VhPY27jdps), image `photo-1495474472287-4d71bcdd2085`.

The Save the Date page and its current social preview use [Books near Cup of Coffee by Suzy Hazelwood](https://www.pexels.com/photo/books-near-cup-of-coffee-12687087/), downloaded from Pexels as `assets/vintage-books-and-coffee.jpg`. It is free for website and social media use under the [Pexels License](https://www.pexels.com/license/); attribution is not required. The source photo is framed without cropping to keep both the vintage books and the coffee visible. Run `scripts/create-save-date-image.ps1` to rebuild `assets/save-the-date-vintage-social.jpg`.

The current Around the Table hero, `assets/books-and-pastries.jpg`, is an illustrative photograph generated with the built-in image-generation tool, not a photograph of a past event. Its [generation prompt](assets/books-and-pastries-prompt.txt) is retained with the asset. The original coffee image is retained as an earlier design asset.

Botanical illustrations and favicon are project-native SVG. Cormorant Garamond, DM Sans, and Lora are locally hosted Google Fonts; see the font license files in `assets/`.
