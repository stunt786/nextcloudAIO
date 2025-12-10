How to add custom fonts for ONLYOFFICE (Document Server)

1) Place font files

- Add your .ttf/.otf files into this folder:
  ./onlyoffice-fonts/fonts/

2) Build the custom OnlyOffice image

```bash
# from repository root
docker build -t onlyoffice-custom:7.2.0 ./onlyoffice-fonts
```

3) Use the custom image in your compose file

Option A — Use the pre-built image: update `docker-compose.production.yml` to use `onlyoffice-custom:7.2.0` as the onlyoffice image.

Option B — Use build in compose (recommended for CI): set the onlyoffice service to build from `./onlyoffice-fonts` (example provided in the docs).

4) Restart the stack

```bash
docker compose -f docker-compose.production.yml up -d
```

5) Verify fonts inside container

```bash
# list installed fonts
docker compose exec onlyoffice fc-list | grep -i "YourFontName"

# or check a match
docker compose exec onlyoffice fc-match "YourFontName"
```

6) If you mount fonts at runtime (alternative)

- If you prefer to mount host fonts into the running container (volume), run fc-cache after mounting:

```bash
# mount host ./fonts -> /usr/share/fonts/truetype/custom in compose, then:
docker compose exec onlyoffice fc-cache -f -v
```

Notes

- TTF/OTF are supported; ensure fonts are licensed for your use-case.
- Building a custom image that baked-in fonts avoids needing to run fc-cache at runtime and is reproducible.
- If `fc-cache` is not present, the Dockerfile installs `fontconfig` to ensure font caching works.
- After restart, create/edit a document in Nextcloud and confirm the custom font renders and saves correctly.