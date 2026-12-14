# Omarchy gallery submission

The [upstream submission guide](https://github.com/omacom/omarchy-site#adding-your-theme) asks for an alphabetized entry in `themes/index.html` and a real desktop screenshot in `assets/themes/`. The patch places Anime Bunny Girl between Amstrad CPC 464 and Apexer and assumes the theme will be published at `yourksatra/anime-bunny-girl-theme`.

The draft WebP shows the wallpaper and desktop shell. For the PR, capture a fresh 16:9 screenshot with the theme active and a terminal and editor open. Keep the cursor, notifications, and personal content out of the capture. Confirm the wallpaper can be redistributed before publishing the theme and screenshot.

From a checkout of your `omarchy-site` fork, use a feature branch and apply the patch.

```bash
git switch -c add-anime-bunny-girl
git apply --check /path/to/theme/gallery-submission/themes-index.patch &&
  git apply /path/to/theme/gallery-submission/themes-index.patch
magick /path/to/desktop-screenshot.png -strip -resize '1200>' -quality 80 \
  assets/themes/anime-bunny-girl.webp
magick identify -format '%wx%h %b\n' assets/themes/anime-bunny-girl.webp
git diff --check
```

Aim for 1200 × 675 and about 100 KB or less. If needed, lower WebP quality. Confirm both links in the entry open the published theme repository. Use the heading and text in [PR.md](PR.md) for the pull request to `omacom/omarchy-site:master`.
