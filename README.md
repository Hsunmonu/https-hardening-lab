# HTTPS Hardening Lab (Nginx · OpenSSL · Wireshark)

Configure self-signed TLS, enforce TLS 1.2+, redirect HTTP→HTTPS, set HSTS, and verify with Wireshark.

## Quickstart (Ubuntu/WSL)

```bash
sudo apt update && sudo apt install -y nginx openssl
# Generate a self-signed cert (change CN as needed)
bash scripts/generate_self_signed.sh
# Drop config
sudo cp configs/nginx.conf /etc/nginx/sites-available/default
sudo nginx -t && sudo systemctl restart nginx
```

Open https://localhost and accept the self-signed warning.

## Verify in Wireshark
- Filter `tcp.port==443` and inspect the TLS ClientHello/ServerHello.
- Confirm cipher suites and TLS version.
- Confirm plaintext on http://localhost is redirected to https://localhost and that content is encrypted.

## Security headers
- HSTS: `Strict-Transport-Security: max-age=31536000; includeSubDomains`
- Optional: `X-Content-Type-Options: nosniff`, `X-Frame-Options: DENY`, `Referrer-Policy: no-referrer`

Tune the cipher suite and TLS versions to your environment.
