# Kasete wallpapers

The following three user-supplied images are the initial Kasete OS wallpaper set:

1. `kasete-logo.webp` — the Kasete OS logo over the purple/cyan gradient; intended as the default.
2. `kasete-paes-textura.jpeg` — the bread texture; alternate wallpaper.
3. `kasete-paes-cesto.webp` — the basket of bread; alternate wallpaper.

The image files are imported into the ISO overlay with:

```bash
./build/import-wallpapers.sh /path/to/logo.webp /path/to/bread-texture.jpeg /path/to/bread-basket.webp
```

They are installed under `/usr/share/backgrounds/kasete/` and copied into the installed root filesystem during the ISO build. The files are not embedded in this first source commit; run the import script with the original image files before building to include them.
