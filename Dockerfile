FROM nginx:alpine

# Копируем нашу HTML страницу
COPY html/ /usr/share/nginx/html/

# Health check endpoint
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \\
  CMD wget --no-verbose --tries=1 --spider http://localhost/ || exit 1

EXPOSE 80
