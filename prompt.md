# Prompt, Debug & Table Archive

Chronological log of website prompts, results, and debugging notes. Entries 1–51 are exported from the curated archive in [`mywebsite.html`](./mywebsite.html); later follow-up prompts and the latest gallery/export work are included below. This file is a local download and is not published to GitHub.

## Website tables

### Story chronology

| # | Game | Story beat |
|---:|---|---|
| 1 | Union χ | The ancient Keyblade War scatters wielders into different futures. |
| 2 | Dark Road | Young Xehanort and Eraqus investigate the disappearance of Keyblade wielders. |
| 3 | Birth by Sleep | Terra, Aqua, and Ventus face Master Xehanort's plan. |
| 4 | 0.2 Birth by Sleep | Aqua struggles to survive in the Realm of Darkness. |
| 5 | Kingdom Hearts | Sora begins his search for Riku and Kairi after the islands fall. |
| 6 | Chain of Memories | Castle Oblivion reshapes Sora's memories and tests his trust. |
| 7 | 358/2 Days | Roxas, Axel, and Xion form a friendship inside Organization XIII. |
| 8 | Kingdom Hearts II | Sora wakes and confronts Organization XIII's plan for Kingdom Hearts. |
| 9 | Re:coded | A message hidden in Jiminy's journal leads to a digital investigation. |
| 10 | Dream Drop Distance | Sora and Riku's Mark of Mastery exam reveals Xehanort's return. |
| 11 | Kingdom Hearts III | The guardians of light reunite for the final clash with Xehanort. |
| 12 | Melody of Memory | Kairi follows her memories to uncover a path toward Sora. |

### Game image gallery

| Game | Representative image | Source and credits |
|---|---|---|
| Union χ | Anniversary promotional artwork | [File page](https://www.khwiki.com/File:Promotional_Art_10_KHUX.png) |
| Dark Road | Key art | [File page](https://www.khwiki.com/File:Key_Art_%28transparent%29_KHDR.png) |
| Birth by Sleep | Official game logo | [File page](https://www.khwiki.com/File:Kingdom_Hearts_Birth_by_Sleep_Logo_KHBBS.png) |
| 0.2 Birth by Sleep | Official game logo | [File page](https://www.khwiki.com/File:Kingdom_Hearts_0.2_Birth_by_Sleep_-A_fragmentary_passage-_Logo_KH0.2.png) |
| Kingdom Hearts | Official game logo | [File page](https://www.khwiki.com/File:Kingdom_Hearts_Logo_KH.png) |
| Chain of Memories | Official game logo | [File page](https://www.khwiki.com/File:Kingdom_Hearts_Chain_of_Memories_Logo_KHCOM.png) |
| 358/2 Days | Official game logo | [File page](https://www.khwiki.com/File:Kingdom_Hearts_358-2_Days_Logo_KHD.png) |
| Kingdom Hearts II | Official game logo | [File page](https://www.khwiki.com/File:Kingdom_Hearts_II_Logo_KHII.png) |
| Re:coded | Official game logo | [File page](https://www.khwiki.com/File:Kingdom_Hearts_Recoded_Logo_KHREC.png) |
| Dream Drop Distance | Official game logo | [File page](https://www.khwiki.com/File:Kingdom_Hearts_Dream_Drop_Distance_Logo_KH3D.png) |
| Kingdom Hearts III | Official game logo | [File page](https://www.khwiki.com/File:Kingdom_Hearts_III_Logo_KHIII.png) |
| Melody of Memory | Official game logo | [File page](https://www.khwiki.com/File:Kingdom_Hearts_Melody_of_Memory_Logo_KHMOM.png) |

## Prompts and results

### 1. 2026-12-03 19:57

**Session:** `dc257115-101b-42b7-b54d-ff36449246ac`

**Prompt:** make code for a Kingdom Hearts wiki with only story elements and add images from the games showing the exents

**Result / debug notes:**

Created a responsive, story-only Kingdom Hearts timeline with spoiler notices, story filters, and search in mywebsite.html. The visuals are original CSS illustrations; the page explains how to add game screenshots you have permission to use.

Validation passed: HTML parsing, embedded JavaScript syntax check, and `git diff --check`.

### 2. 2026-12-03 19:58

**Session:** `dc257115-101b-42b7-b54d-ff36449246ac`

**Prompt:** make image screenshots from the dev's page of Kingdom Hearts

**Result / debug notes:**

I can’t copy or create Kingdom Hearts game screenshots from a developer’s website. The page already uses original placeholder illustrations and supports adding screenshots you have permission to use via `--story-image` in mywebsite.html.

### 3. 2026-12-03 20:01

**Session:** `eb1ebe93-b755-447e-a944-85968a5c1093`

**Prompt:** make the timeline in chronological order starting from Union Cross

**Result / debug notes:**

Reordered the timeline to start with *Union χ*, followed by *Dark Road* and *Birth by Sleep*. Moved *0.2 Birth by Sleep* after *Birth by Sleep* and before *Kingdom Hearts*, then kept the later entries in story order in mywebsite.html.

Verified the timeline order, JavaScript syntax, and `git diff --check`.

### 4. 2026-12-03 20:18

**Session:** `768c2ba1-fb41-42cd-abd1-795d6ffae827`

**Prompt:** make a good background based on Kingdom Hearts and make a link to the current code that leads to a new wiki, make the website live-service so that other people can update it in a seperate space from the main one

**Result / debug notes:**

No assistant result was recorded for this turn.

### 5. 2026-12-03 20:19

**Session:** `768c2ba1-fb41-42cd-abd1-795d6ffae827`

**Prompt:** make the process more clear and be able to onlyy view the website as a guest with a sign-in system, make the url more clear

**Result / debug notes:**

Updated the site with a clearer **guest → sign in → contribute** flow. Guests can read pages without an account; email-link sign-in reveals the controls to add or edit pages.

The wiki now has the clearer **`/community-wiki/`** route, linked from the archive. Its guest access, editing permissions, revision history, and live updates use Supabase, separate from the curated timeline.

Validated the HTML structure, JavaScript syntax, and wiki link target. **Live shared data still needs setup:** add your Supabase URL and public key, run the schema, and deploy both pages. Instructions are in README.md.

- Main archive
- Community wiki
- Supabase schema

### 6. 2026-12-03 20:25

**Session:** `768c2ba1-fb41-42cd-abd1-795d6ffae827`

**Prompt:** make the enter website require little to no setup

**Result / debug notes:**

The site now opens without backend credentials or build steps. Run `python3 -m http.server` from the project folder and visit `http://localhost:8000/mywebsite.html`. The community wiki starts in **read-only guest preview mode** with sample pages.

To enable shared sign-in and live edits, Supabase setup is still required: run the SQL once and add the project URL and public key in config.js. The README has the steps.

HTML, JavaScript, and wiki-route checks pass.

### 7. 2026-12-04 19:45

**Session:** `bafe9159-c5b3-4a54-9913-7d52c722c051`

**Prompt:** make the website appear as .com instead of .html and add the option of color changing the page with a dark and light mode, remove liveservice

**Result / debug notes:**

- Added a root index.html so the site opens without an `.html` suffix; mywebsite.html redirects to it. A custom `.com` domain still requires hosting and DNS setup.
- Added a dark/light mode toggle to the archive.
- Removed realtime wiki updates and status UI. Sign-in and page editing remain; rerun schema.sql to remove the existing realtime publication.
- Updated README.md with the new URL and setup notes.

Validated HTML and JavaScript syntax, checked for stale realtime references, and ran `git diff --check`.

### 8. 2026-12-04 19:51

**Session:** `bafe9159-c5b3-4a54-9913-7d52c722c051`

**Prompt:** remove the sign-in function and add a voting system that rotates every day like favorite kh game or favorite kh character, then make the page background based on Ventus, Vanitas, and Roxas

**Result / debug notes:**

- Removed wiki sign-in and editing; the community wiki is now read-only in community-wiki/index.html.
- Added an alternating daily poll for favorite KH games and characters. It rotates at midnight UTC; votes are stored only in the visitor’s browser and aren’t shared.
- Updated the archive background with Ventus-inspired blue, Vanitas-inspired red, and Roxas-inspired violet accents in index.html. Updated README.md to explain the changes.

HTML/JavaScript syntax checks and a test of voting and next-day rotation passed.

### 9. 2026-12-04 20:09

**Session:** `bafe9159-c5b3-4a54-9913-7d52c722c051`

**Prompt:** change the website name to be .com instead of .html and check for errors

**Result / debug notes:**

Prepared the repo for `kings.com`: added a `CNAME`, set the canonical URL in index.html, and updated README.md. The root page already serves without an `.html` suffix, and the old mywebsite.html redirects to it.

**The domain isn’t live yet:** GitHub Pages is not enabled for this repository, and GitHub denied permission to enable it (403). A repository admin needs to enable Pages from `main` and configure the domain’s DNS to point to GitHub Pages.

Markup and JavaScript syntax, internal links, and whitespace checks passed.

### 10. 2026-12-07 19:38

**Session:** `a3628bf9-7a54-4835-a7ee-4fd39fdd83f0`

**Prompt:** add images to the website

**Result / debug notes:**

Added 12 original SVG artworks to the story timeline cards in index.html. Updated the labels and removed the placeholder instructions. Verified the page serves successfully with HTTP 200.

### 11. 2026-12-07 19:50

**Session:** `c12d33fa-6586-4963-94db-c0c982edd707`

**Prompt:** make sure website works 100% of the time

**Result / debug notes:**

Updated the website for stronger reliability:

- Theme preference now persists safely across visits.
- Daily poll uses UTC consistently and refreshes when the tab becomes visible.
- Community wiki falls back to preview pages if live data is unavailable or times out.
- Improved handling for blocked storage and invalid dates.

Verified both pages return HTTP 200 and JavaScript passes syntax checks.

### 12. 2026-12-07 19:53

**Session:** `c12d33fa-6586-4963-94db-c0c982edd707`

**Prompt:** make votes public

**Result / debug notes:**

Votes are now configured for public Supabase-backed counting.

- Shared vote counts appear beside poll options.
- Browser IDs prevent repeated voting.
- Public backend setup is documented in README.md.
- Supabase credentials belong in config.js.

Without configured Supabase credentials, the site clearly identifies voting as local-only.

### 13. 2026-12-07 19:55

**Session:** `c12d33fa-6586-4963-94db-c0c982edd707`

**Prompt:** make the best images you're allowed to for the website

**Result / debug notes:**

Enhanced the artwork with:

- A new original glowing heart constellation hero illustration
- Better vignette and atmospheric overlays
- Subtle zoom and color effects on hover
- Consistent original SVG artwork throughout the timeline

The site remains available at http://localhost:4173.

### 14. 2026-12-07 19:58

**Session:** `c12d33fa-6586-4963-94db-c0c982edd707`

**Prompt:** add more voting options

**Result / debug notes:**

Added more voting options:

- 15 Kingdom Hearts games or releases
- 20 characters
- Expanded both daily poll categories

The site remains available at http://localhost:4173.

### 15. 2026-12-07 20:00

**Session:** `c12d33fa-6586-4963-94db-c0c982edd707`

**Prompt:** make the ui like a traditional wiki

**Result / debug notes:**

Converted the UI to a traditional wiki layout:

- Added a sticky left navigation sidebar
- Article-style header and content area
- Simplified article tabs and navigation
- Added wiki-style category links
- Improved responsive behavior for mobile

Verified the updated page is serving and JavaScript syntax is valid.

### 16. 2026-12-07 20:00

**Session:** `c12d33fa-6586-4963-94db-c0c982edd707`

**Prompt:** add a power scale section

**Result / debug notes:**

Added a responsive Power Scale section with:

- S, A, B, and C character tiers
- Major Kingdom Hearts character examples
- A clear subjective-ranking disclaimer
- Sidebar and top navigation links
- Mobile-friendly tier layout

### 17. 2026-12-07 20:03

**Session:** `c12d33fa-6586-4963-94db-c0c982edd707`

**Prompt:** add more to community wiki

**Result / debug notes:**

Expanded the Community Wiki with:

- Eight local preview pages
- Character, world, organization, and lore categories
- Search and category filtering
- Responsive two-column page layout
- Live page count
- Empty-state handling

Verified the community wiki route and JavaScript syntax successfully.

### 18. 2026-12-07 20:06

**Session:** `c12d33fa-6586-4963-94db-c0c982edd707`

**Prompt:** add more lore to the whole cast

**Result / debug notes:**

Added a new Cast Lore archive with:

- 21 major character entries
- Heroes, villains, Nobodies, replicas, and Masters
- Relationships, identities, and story turning points
- Wiki navigation links
- Responsive two-column layout

Verified the home and community wiki routes return successfully.

### 19. 2026-12-07 20:11

**Session:** `c12d33fa-6586-4963-94db-c0c982edd707`

**Prompt:** incorporate union cross and dark road lore into characters that appeasred in those games

**Result / debug notes:**

Added Union χ and Dark Road lore throughout the cast:

- Added Ephemer, Skuld, Brain, Luxu, the Foretellers, Dandelions, and Chirithy
- Added Dark Road characters Hermod, Bragi, Urd, and Vor
- Expanded Xehanort, Eraqus, Strelitzia, Lauriam, and Elrena lore
- Updated the timeline entries
- Added Union χ and Dark Road pages to the Community Wiki

Verified the scripts and both website routes.

### 20. 2026-12-07 20:16

**Session:** `c12d33fa-6586-4963-94db-c0c982edd707`

**Prompt:** add a tier for lower wielders

**Result / debug notes:**

Added a new **D — Lower Wielders** tier with:

- Union χ characters
- Dark Road students
- Chirithy
- The Player
- Dandelion and Foreteller representatives

Updated the power-scale layout to accommodate the longer tier label.

### 21. 2026-12-07 20:27

**Session:** `c12d33fa-6586-4963-94db-c0c982edd707`

**Prompt:** make a theories section

**Result / debug notes:**

Added a dedicated Theories section featuring:

- Strelitzia and Quadratum
- Luxu and the Master of Masters
- Foreteller reincarnation
- Dark Road students
- Ava's future role
- The next saga’s reality-shifting plot

Each theory includes evidence, confidence, unknowns, or counterpoints.

### 22. 2026-12-07 20:29

**Session:** `c12d33fa-6586-4963-94db-c0c982edd707`

**Prompt:** make an option to make new theories

**Result / debug notes:**

Added a theory creator to the Theories section:

- Title and confidence fields
- Evidence and counterpoint fields
- Save and remove controls
- Browser-local persistence
- New theories appear immediately in the theory grid
- Validation and status feedback

The site is still available at http://localhost:4173.

### 23. 2026-12-08 19:48

**Session:** `95070bf7-30f0-48ad-a405-850a4aa73a7d`

**Prompt:** make the website live service with no setup and add a comment section to wikis

**Result / debug notes:**

Added per-page comment sections to the community wiki, with shared Supabase comments, realtime updates, and safe text rendering. Added the table, RLS policy, and Realtime setup instructions to README.md.

**Shared comments aren’t live yet:** config.js is still blank because the supplied backend values weren’t valid, and the comments SQL hasn’t been applied. The site’s existing hosting wasn’t changed. Validation passed: JavaScript syntax check and `git diff --check`.

Anonymous comments are public, with length limits but no account-based moderation or spam prevention.

### 24. 2026-12-08 20:15

**Session:** `95070bf7-30f0-48ad-a405-850a4aa73a7d`

**Prompt:** apply all live service features in the website

**Result / debug notes:**

Implemented the site’s shared-service features: Supabase-backed wiki pages and comments, shared theory submissions, and realtime updates for comments, theories, and poll counts. Added a one-run schema/seed script at setup.sql, updated index.html, community-wiki/index.html, and documented setup in README.md.

**They aren’t live yet.** The Supabase config is blank, and the supplied backend values weren’t valid. GitHub Pages also returns 404 for this repo; `kings.com` currently redirects to NBA. I left those external settings unchanged rather than point the site at an unverified backend or domain. The README explains what’s needed to activate the service.

JavaScript syntax and diff checks pass. I couldn’t run the SQL against a database because no Supabase project is configured.

### 25. 2026-12-08 20:01

**Session:** `075ac5e8-af72-41f3-baf7-2337ad9a3180`

**Prompt:** add all live service featiures and add better images

**Result / debug notes:**

Added:
- Live realtime updates for wiki pages, comments, theories, and polls.
- Realtime publication for `wiki_pages` in setup.sql.
- Enhanced story and community wiki artwork.
- Improved category visuals for wiki cards.
- Updated live-service documentation in README.md.
- Verified both pages load locally and JavaScript syntax passes.

### 26. 2026-12-08 20:05

**Session:** `075ac5e8-af72-41f3-baf7-2337ad9a3180`

**Prompt:** improve design and color of the website

**Result / debug notes:**

Updated the site with a coordinated midnight, champagne, and cyan palette, clearer visual hierarchy, softer panels, rounded cards, and refined hover and focus states. The homepage light theme remains supported.

Validated both pages serve successfully, their CSS parses, and inline JavaScript syntax checks pass.

Files: index.html · community-wiki/index.html

### 27. 2026-12-08 20:08

**Session:** `075ac5e8-af72-41f3-baf7-2337ad9a3180`

**Prompt:** add color options for light and dark mode

**Result / debug notes:**

Added a **Color palette** selector with Classic, Amethyst, Rose, and Mint options. Each palette has colors tuned for both light and dark modes, and your choices persist across the archive and community wiki. The wiki now has a matching light/dark toggle.

Verified both pages load, stylesheets parse, and inline scripts pass syntax checks.

Updated index.html and community-wiki/index.html.

### 28. 2026-12-08 20:10

**Session:** `582e3b7a-27a3-489f-a916-e083d7430d58`

**Prompt:** make the colors clearer

**Result / debug notes:**

No assistant result was recorded for this turn.

### 29. 2026-12-08 20:11

**Session:** `582e3b7a-27a3-489f-a916-e083d7430d58`

**Prompt:** add more colors when you're done

**Result / debug notes:**

Updated both pages with clearer text contrast and brighter dark/light palettes.

Added two accent choices:
- Ocean
- Sunset

### 30. 2026-12-08 20:14

**Session:** `582e3b7a-27a3-489f-a916-e083d7430d58`

**Prompt:** make a better background and make colors clearer by affecting the page for both modes

**Result / debug notes:**

Updated the background and color contrast for both dark and light modes on the home page and community wiki.

Also improved:
- Page background depth
- Panel and card contrast
- Body text and secondary text
- Borders and input fields
- Light-mode decorative background elements

### 31. 2026-12-08 20:17

**Session:** `ccd9bb10-d439-41e4-90a3-5328652544b7`

**Prompt:** make a better background based on Dive to the Heart in KH2 Roxas fight

**Result / debug notes:**

No assistant result was recorded for this turn.

### 32. 2026-12-08 20:18

**Session:** `ccd9bb10-d439-41e4-90a3-5328652544b7`

**Prompt:** \

**Result / debug notes:**

Updated the homepage background with a subtle stained-glass medallion, twilight gold/blue panes, and concentric rings inspired by Roxas’s Dive to the Heart arena. It adapts for light mode and uses no external artwork.

Validated HTML parsing and `git diff --check`. Updated index.html.

### 33. 2026-12-08 20:20

**Session:** `ccd9bb10-d439-41e4-90a3-5328652544b7`

**Prompt:** make the background based on Orginization 13

**Result / debug notes:**

Reworked the background in index.html with a near-black sky, pale moon, and subtle crimson haze inspired by Organization XIII. Light mode keeps a muted version of the same palette.

HTML parsing and `git diff --check` pass.

### 34. 2026-12-08 20:22

**Session:** `ccd9bb10-d439-41e4-90a3-5328652544b7`

**Prompt:** make the background based on Ventus

**Result / debug notes:**

Updated the homepage background to a Ventus-inspired blue-and-gold dawn, with a warm central glow and soft wind-like rings. Light mode has a matching, subdued palette. HTML parsing and `git diff --check` pass.

Changed index.html.

### 35. 2026-12-08 20:23

**Session:** `ccd9bb10-d439-41e4-90a3-5328652544b7`

**Prompt:** light mode is barely readable

**Result / debug notes:**

Improved light-mode readability in index.html: darkened primary and secondary text, strengthened borders, made panels solid white, and softened the background decoration. HTML parsing and `git diff --check` pass.

### 36. 2026-12-08 20:25

**Session:** `ccd9bb10-d439-41e4-90a3-5328652544b7`

**Prompt:** light mode is still not readable

**Result / debug notes:**

Strengthened light mode again in index.html: darker text and accents, clearer borders, and much subtler background decoration. The updated text colors measure at least 9:1 contrast against white panels; HTML parsing and `git diff --check` pass.

### 37. 2026-12-08 20:26

**Session:** `ccd9bb10-d439-41e4-90a3-5328652544b7`

**Prompt:** make light mode a different color

**Result / debug notes:**

No assistant result was recorded for this turn.

### 38. 2026-12-08 20:27

**Session:** `ccd9bb10-d439-41e4-90a3-5328652544b7`

**Prompt:** make the dark mode azure colored and the light mode purple

**Result / debug notes:**

Updated the homepage theme in index.html: dark mode is now deep azure, and light mode uses lavender surfaces and purple accents. Light-mode text still meets strong contrast against its panels. HTML parsing and `git diff --check` pass.

### 39. 2026-12-08 20:29

**Session:** `ccd9bb10-d439-41e4-90a3-5328652544b7`

**Prompt:** make the page play rage awakened from KH2 and the lore pages play the other Promise

**Result / debug notes:**

Added official Apple Music players for “Rage Awakened” on the main page and “The Other Promise” on the community lore wiki. Playback starts when visitors press play; the embeds also link to Apple Music.

Both pages parse as HTML, and the embed pages respond. Updated index.html and community-wiki/index.html.

### 40. 2026-12-09 19:47

**Session:** `51e0a3dc-2aee-46c2-8baa-30e4c7253421`

**Prompt:** make the logo better

**Result / debug notes:**

Updated the logo on both pages with:

- A custom orbit-and-star SVG emblem
- A stronger two-line wordmark
- Accent-aware colors and glow effects
- A subtle hover rotation and highlight

Changes are in index.html and community-wiki/index.html.

### 41. 2026-12-09 19:50

**Session:** `51e0a3dc-2aee-46c2-8baa-30e4c7253421`

**Prompt:** code for opening website permanetly

**Result / debug notes:**

Added automatic GitHub Pages deployment in pages.yml. After you push to `main`, it deploys the site without needing your computer or a terminal to stay open.

One-time setup: in the repository, go to **Settings → Pages → Build and deployment**, choose **GitHub Actions**, and configure `kings.com` DNS to point to GitHub Pages. I also updated the setup steps in README.md. After setup and deployment, the site should be available at https://kings.com.

### 42. 2026-12-10 19:37

**Session:** `e2458def-eaa3-42f8-ad30-bc552ab31b69`

**Prompt:** make a table compiled of every prompt you've had from every session with results, date, prompt, and changes made

**Result / debug notes:**

Compiled this prompt archive in mywebsite.html; included prior prompts and recorded assistant results where available.

### 43. 2026-12-10 20:17

**Session:** `current`

**Prompt:** fix issue with not being able to open website.html

**Result / debug notes:**

Restored the missing mywebsite.html page and added website.html as a redirect to the homepage. Verified both pages and index.html return HTTP 200 locally.

### 44. 2026-12-10 20:19

**Session:** `current`

**Prompt:** make the archive table downloadable or pastable and readable

**Result / debug notes:**

Added a Word download and a copy-table control to the archive, with print-friendly formatting. Generated a Word document containing the archive rows.

### 45. 2026-12-10 20:21

**Session:** `current`

**Prompt:** make the table pastable while making it readable

**Result / debug notes:**

Updated copy-table to copy a formatted HTML table for Word, with readable borders and alternating row colors, plus plain-text fallback. Copying honors the active search filter.

### 46. 2026-12-10 20:24

**Session:** `current`

**Prompt:** remove duplicates and website tutorials; keep website development history and add more website progress as we go

**Result / debug notes:**

Pruned repeated and support-only entries, retained distinct website development work, and added the recent opening, archive-export, and clipboard improvements. Continue adding relevant website development changes as they are made.

### 47. 2026-12-11 19:42

**Session:** `current`

**Prompt:** collect my prompts, debugs, and make an image slideshow

**Result / debug notes:**

Added an accessible six-slide visual slideshow to the archive, using original inline SVG artwork to summarize the prompt and debugging history. Included previous/next controls, selectable dots, auto-advance, pause/play, and mobile layout. Added this request to the searchable archive.

### 48. 2026-12-11 19:44

**Session:** `current`

**Prompt:** make Rage Awakened and the Other Promise only from their spotify versions and playable

**Result / debug notes:**

Replaced the Apple Music players with Spotify-only links for “Rage Awakened” and “The Other Promise.” The links open Spotify search for the matching Yoko Shimomura soundtrack recordings.

### 49. 2026-12-11 19:52

**Session:** `current`

**Prompt:** publish website to github pages and change music to youtube versions and make tables for the website

**Result / debug notes:**

Added embedded YouTube Topic players for “Rage Awakened” and “The Other Promise” and a filter-aware story chronology table on the main site. Published through GitHub Pages.

### 50. 2026-12-11 20:02

**Session:** `current`

**Prompt:** The Other Promise is not visible

**Result / debug notes:**

Added “The Other Promise” to the main homepage as well as the community wiki, and set explicit player dimensions and YouTube origin/referrer details so the embed displays consistently.

### 51. 2026-12-11 20:09

**Session:** `current`

**Prompt:** the creator told me it's ok to use their images for showcase purposes on the main page

**Result / debug notes:**

Added a main-page artwork showcase using three images credited to Tetsuya Nomura. Each entry links to its source file on the Kingdom Hearts Wiki.

### 52. 2026-12-11 20:25

**Session:** `current`

**Prompt:** how to publish website

**Result / debug notes:**

Explained that the site is already live on GitHub Pages; future changes publish after committing and pushing to main. The kings.com custom domain is not connected.

### 53. 2026-12-11 20:27

**Session:** `current`

**Prompt:** collect prompts, debugs, and asked tables into a prompt.md file

**Result / debug notes:**

Exported the curated prompt and change archive to this Markdown file, with separate indexes for debugging and table-related requests.

### 54. 2026-12-12 08:03

**Session:** `current`

**Prompt:** commit and sync all changes to the website and add images from all games to the website; the creator said it is okay

**Result / debug notes:**

Added a 12-entry image gallery on the main page, with one representative image for every game in the story chronology. Each image links to its Kingdom Hearts Wiki file page and credit information. All 12 image URLs returned HTTP 200; commit `cccbc6e` was pushed to `main`, and the GitHub Pages deployment succeeded.

### 55. 2026-12-12 08:09

**Session:** `current`

**Prompt:** put the tables, prompts, and debugs into a prompt.md file; do not push it to GitHub; make it downloadable and pastable in Word

**Result / debug notes:**

Updated this local Markdown archive with the website chronology and image gallery tables, refreshed the prompt and debugging indexes, and generated a Word-compatible document. The Markdown and Word files remain local and are not committed or pushed to GitHub.

## Debugging and reliability prompts

Selected entries focused on troubleshooting, readability, or verification:

- **#9 — 2026-12-04 20:09:** change the website name to be .com instead of .html and check for errors
- **#11 — 2026-12-07 19:50:** make sure website works 100% of the time
- **#35 — 2026-12-08 20:23:** light mode is barely readable
- **#36 — 2026-12-08 20:25:** light mode is still not readable
- **#43 — 2026-12-10 20:17:** fix issue with not being able to open website.html
- **#50 — 2026-12-11 20:02:** The Other Promise is not visible
- **#54 — 2026-12-12 08:03:** add images from all games; all 12 image URLs returned HTTP 200 and GitHub Pages deployment succeeded

## Table-related prompts

- **#42 — 2026-12-10 19:37:** make a table compiled of every prompt you've had from every session with results, date, prompt, and changes made
  - Result: Compiled this prompt archive in mywebsite.html; included prior prompts and recorded assistant results where available.
- **#44 — 2026-12-10 20:19:** make the archive table downloadable or pastable and readable
  - Result: Added a Word download and a copy-table control to the archive, with print-friendly formatting. Generated a Word document containing the archive rows.
- **#45 — 2026-12-10 20:21:** make the table pastable while making it readable
  - Result: Updated copy-table to copy a formatted HTML table for Word, with readable borders and alternating row colors, plus plain-text fallback. Copying honors the active search filter.
- **#49 — 2026-12-11 19:52:** publish website to github pages and change music to youtube versions and make tables for the website
  - Result: Added embedded YouTube Topic players for “Rage Awakened” and “The Other Promise” and a filter-aware story chronology table on the main site. Published through GitHub Pages.
- **#55 — 2026-12-12 08:09:** put the tables, prompts, and debugs into a prompt.md file; make it downloadable and pastable in Word
  - Result: Added Markdown tables for the game chronology and image gallery and created a Word-compatible copy. Kept both files local and out of GitHub.
