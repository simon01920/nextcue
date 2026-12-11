# /etc/nginx/sites-available/api.nextcue.cc  (TLS lines added by certbot)
limit_req_zone $binary_remote_addr zone=nextcue_tvdb:10m rate=10r/s;
limit_req_zone $binary_remote_addr zone=nextcue_auth:10m rate=10r/m;
limit_req_zone $binary_remote_addr zone=nextcue_trakt:10m rate=30r/m;

server {
    listen 80;
    listen [::]:80;
    server_name api.nextcue.cc;

    location /.well-known/acme-challenge/ { root /var/www/letsencrypt; }

    location /auth/ {
        limit_req zone=nextcue_auth burst=5 nodelay;
        limit_req_status 429;
        proxy_pass http://127.0.0.1:8090;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
    }
    location /trakt/ {
        limit_req zone=nextcue_trakt burst=10 nodelay;
        limit_req_status 429;
        proxy_pass http://127.0.0.1:8090;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
    }
    location / {
        limit_req zone=nextcue_tvdb burst=40 nodelay;
        limit_req_status 429;
        proxy_pass http://127.0.0.1:8090;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
    }
}
