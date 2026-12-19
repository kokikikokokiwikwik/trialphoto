# Quiet hours (Supabase edition)

A static photo gallery for GitHub Pages. Anyone can browse. People who know the gallery password can upload and delete photos, and everyone sees them.

How it fits together:

- **Site:** `index.html`, `config.js` and `img/` on GitHub Pages.
- **Database:** one `photos` table in Supabase (title, place, tags, size).
- **Files:** a public Supabase Storage bucket named `photos` (a 2400px version and an 800px thumbnail of each photo).
- **Password:** one shared Supabase Auth account. The site signs in to it with the password you give out.

## Setup (about 10 minutes)

1. **Create a project.** Go to supabase.com, sign in and create a new project. Wait for it to finish starting.

2. **Run the setup SQL.** Open SQL Editor, choose New query, paste the whole of `setup.sql`, and press Run. It creates the table, the storage bucket and the access rules.

3. **Turn off public sign-ups.** Open Authentication, then Sign In / Providers (older dashboards: Providers, then Email) and switch off Allow new users to sign up. This keeps strangers from creating their own accounts.

4. **Create the shared uploader account.** Open Authentication, then Users, then Add user, then Create new user.
   - Email: `uploader@example.com` (exactly this, because `setup.sql` and `config.js` both use it)
   - Password: the gallery password you want to hand out
   - Tick Auto Confirm User

5. **Copy two values into `config.js`.** From Project Settings, then API (or the Connect button), copy the Project URL and the Publishable key (a legacy `anon` key also works). Paste them into `config.js`. Do not use the `service_role` or secret key.

6. **Put the site on GitHub.** Upload `index.html`, `config.js` and the `img` folder to your repository root. In Settings, then Pages, choose Deploy from a branch, pick `main` and `/ (root)`, and save. The site appears at `https://<your-username>.github.io/<repository-name>/`.

## Using it

- Press Upload, enter the password, choose photos, and press Add to gallery. Each photo gets a title; place and tags apply to the whole batch.
- While unlocked, open any uploaded photo and press Delete photo (twice to confirm). Lock in the upload sheet signs out on that browser.
- To change the password, edit the user under Authentication, then Users.

## Good to know

- Everyone who has the password can delete any uploaded photo. Give it only to people you trust.
- The free Supabase plan pauses projects after a week without activity and has a storage limit (1 GB at the time of writing). Check your plan's current limits.
- Photos are resized in the browser before upload, so phone photos stay small. Only JPEG, PNG and WebP can be chosen; they are stored as JPEG.
- The 17 sample frames in `img/` are placeholders. Remove their lines from the `SEED` list in `index.html` when you have real photos.
- To remove an unwanted photo without the password, delete its row in Table Editor, then its folder in Storage.

## Files

| File | Purpose |
| --- | --- |
| `index.html` | The whole site |
| `config.js` | Your Supabase URL and key |
| `setup.sql` | Database, bucket and access rules |
| `img/` | Placeholder sample photos |
