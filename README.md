# Ashvika's 5th Birthday Invitation

Structure: `public/` (index.html, admin.html, og-image.png, photos/, _headers) · `supabase/schema.sql` · `wrangler.jsonc` · `.github/workflows/keepalive.yml`
No build step is needed: the site is plain HTML with no separate CSS/JS files, so there is nothing to cache-bust. `_headers` makes HTML revalidate on every visit.

## 1. Supabase (free plan)
1. Create a project. Run `supabase/schema.sql` in SQL Editor.
2. Authentication > Users > Add user: email `furyrex90@gmail.com`, choose your own strong password, tick auto-confirm. Do NOT enable magic link or public sign-ups (Authentication > Providers > Email: turn off "Allow new users to sign up").
3. Settings > API: copy the Project URL and the **anon** key. Never use the service_role key anywhere in this repo.
4. Paste URL and anon key into `SUPABASE_URL` / `SUPABASE_ANON_KEY` at the top of the script in `public/index.html`, and into `URL_` / `KEY` in `public/admin.html`.
Guests can only insert. Only the logged-in admin email can read or delete (enforced by RLS).

## 2. GitHub + Cloudflare
1. Push this folder to a new GitHub repo.
2. Cloudflare dashboard > Workers & Pages > Create > Import a repository. Name the Worker `ashvika-birthday`; deploy command `npx wrangler deploy`.
3. Your address will be `https://ashvika-birthday.<your-account>.workers.dev`. Replace `YOUR-ACCOUNT` in the two `og:` tags in `public/index.html`, commit, and it redeploys.
4. Admin page: `/admin.html` (not linked anywhere on the invitation).

## 3. WhatsApp preview
After deploying, share the link. WhatsApp caches previews: if it looks stale, add `?v=2` to the link.

## 4. Keepalive
Repo > Settings > Secrets > Actions: add `SUPABASE_URL` and `SUPABASE_ANON_KEY`. The workflow calls a harmless `ping()` twice a week with retries and fails loudly if the project is paused. Check Supabase occasionally; free projects can still pause.
