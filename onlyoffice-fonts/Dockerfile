FROM onlyoffice/documentserver:7.2.0

# Use root to install fonts and update cache
USER root

# Install fontconfig if missing (safe-guard)
RUN apt-get update \
 && apt-get install -y --no-install-recommends fontconfig \
 && rm -rf /var/lib/apt/lists/*

# Create font directory and set permissions
RUN mkdir -p /usr/share/fonts/truetype/custom && \
    chmod 755 /usr/share/fonts/truetype/custom

# Copy fonts and configuration
COPY fonts/*.ttf fonts/*.TTF fonts/*.otf /usr/share/fonts/truetype/custom/
COPY fonts.conf /etc/fonts/conf.d/99-custom.conf
COPY fonts.js /var/www/onlyoffice/documentserver/sdkjs/common/AllFonts.js
COPY fonts.js /var/www/onlyoffice/documentserver/server/FileConverter/bin/AllFonts.js

# Configure fonts and permissions
RUN chmod 644 /usr/share/fonts/truetype/custom/* && \
    chmod 644 /etc/fonts/conf.d/99-custom.conf && \
    chmod 644 /var/www/onlyoffice/documentserver/sdkjs/common/AllFonts.js && \
    chmod 644 /var/www/onlyoffice/documentserver/server/FileConverter/bin/AllFonts.js && \
    fc-cache -f -v

# Verify fonts are installed
RUN fc-list | grep -i "custom"

# Restart services to pick up new fonts
RUN supervisorctl restart all || true

# Keep the upstream image's default user/entrypoint
USER root

# No ENTRYPOINT/CMD override: inherit from base image
