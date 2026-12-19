# Instructions for AI assistants

This public repo holds one-off web pages for a Thai education office (สพป.ขอนแก่น เขต 2).
`pages/<slug>/index.html` is served at `https://bigdata.kkn2.go.th/p/<slug>/` after a
maintainer merges it. The people asking you are office staff, usually not developers:
reply in Thai, in plain words.

## Making a change

1. Work in the user's own fork, on a new branch. They have no write access here, and do not
   need it. Never ask them for a password or token.
2. Add or edit files under `pages/<slug>/` only. One page per pull request. Leave other
   pages, `.github/`, `check.sh` and the docs alone unless the user asks about them.
3. Run `./check.sh`. It must pass.
4. Open a pull request against `main` of `dcsolution-th/kkn2-pages`. Write in Thai what the
   page is for and who asked for it. A maintainer reviews and merges; do not merge it yourself.

If you cannot open pull requests, give the user the complete `index.html` and this link,
where they can paste it: https://github.com/dcsolution-th/kkn2-pages/new/main/pages
The file name to type is `<slug>/index.html`.

## Page rules

- `<slug>` uses `a-z`, `0-9` and `-` only. The main file is `index.html`.
- Allowed files: html, css, js, png, jpg, jpeg, webp, gif, svg, ico, woff2.
- The server blocks everything loaded from other sites except Google Fonts. No CDN scripts
  (Tailwind, Bootstrap, jQuery), no remote images, no calls to outside APIs, no iframes.
  Put CSS and JS inline or in the same folder. Links to other sites are fine.
- Use `<html lang="th">`, a viewport meta tag, and a layout that works on a phone.
- Keep scripts short and readable. Minified or obfuscated code will be rejected.
- Do not read or link scripts to the complaint forms on the same domain
  (`/complaint`, `/contact`, `/corruption`).

## Never put these in a file, commit or pull request

Everything here is public at once, even in an unmerged pull request, and cannot be fully
removed later. Stop and tell the user if their material contains:

- national ID numbers, personal phone numbers, home addresses
- data or photos of individual students
- anything about a complaint or who sent it
- passwords, tokens, or links to sheets holding any of the above
