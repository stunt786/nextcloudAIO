Place your font files (.ttf or .otf) in this directory.

Examples of font files you might add here:
- YourCustomFont.ttf
- AnotherFont.otf

The directory structure should look like:
/onlyoffice-fonts/
  ├── Dockerfile
  ├── README.md
  └── fonts/
      ├── README.txt (this file)
      ├── YourFont1.ttf
      └── YourFont2.otf

After adding fonts, build the image using:
cd /path/to/nextcloud-onlyoffice
docker build -t onlyoffice-custom:7.2.0 ./onlyoffice-fonts