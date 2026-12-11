# /etc/nginx/sites-available/nextcue.cc  (TLS lines added by certbot)
# The website: static pages from server/web (the password-reset page), with
# /auth/ proxied to the API so the page calls its own origin. Uses the
# rate-limit zones defined in the api.nextcue.cc site.
server {
    listen 80;
    listen [::]:80;
    server_name nextcue.cc;

    location /.well-known/acme-challenge/ { root /var/www/letsencrypt; }

    root /opt/nextcue-api/server/web;
    add_header Content-Security-Policy "default-src 'self'; style-src 'self' 'unsafe-inline' https://fonts.googleapis.com; font-src https://fonts.gstatic.com; img-src 'self' data:; connect-src 'self'; frame-ancestors 'none'; base-uri 'none'; form-action 'none'" always;
    add_header Referrer-Policy no-referrer always;
    add_header X-Content-Type-Options nosniff always;

    location = /logo.png { alias /opt/nextcue-api/server/assets/logo.png; }
    location / { try_files $uri $uri.html =404; }

    location /auth/ {
        limit_req zone=nextcue_auth burst=5 nodelay;
        limit_req_status 429;
        proxy_pass http://127.0.0.1:8090;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
    }
}
