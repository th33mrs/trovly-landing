# ─── trovly-landing static server ────────────────────────────
# Tiny nginx image, used for local dev parity with Cloudflare Pages.
FROM nginx:1.27-alpine

# Drop default site
RUN rm -rf /usr/share/nginx/html/*

COPY index.html /usr/share/nginx/html/

EXPOSE 80

HEALTHCHECK --interval=30s --timeout=3s --retries=3 \
    CMD wget -q --spider http://localhost/ || exit 1
