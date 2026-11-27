# Krillion & Fermi Club

A free daily-scores site for a group of friends. It runs on **GitHub Pages** (hosting) and **Supabase** (free database and logins).

- Anyone with the link can see the leaderboards and everyone's daily scores, without logging in.
- To post, people join with a username and password (no email needed).
- Pasted Krillion/Fermi share text is turned into scores automatically.
- The database only lets each person add, edit or delete **their own** scores.

## Setup (about 10 minutes)

### 1. Create the database (Supabase)
1. Sign up at https://supabase.com (free) and create a **New project**. Any name, any region near you; save the database password somewhere.
2. Open **SQL Editor → New query**, paste the whole of `schema.sql`, and click **Run**.
3. Go to **Authentication → Sign In / Providers → Email** and switch **off** "Confirm email". Save.
   (Usernames are turned into hidden addresses like `diego@players.kfclub.app`, so no email is ever sent.)
4. Go to **Project Settings → API** (or "Data API" / "API Keys") and copy:
   - the **Project URL**
   - the **anon / public** key

### 2. Add your keys
Open `config.js` and paste the two values in place of `YOUR-PROJECT` and `YOUR-ANON-KEY`.
The anon key is designed to be public; the rules in `schema.sql` are what protect the data.

### 3. Publish on GitHub Pages
1. On GitHub, create a **new public repository** (e.g. `krillion-fermi-club`).
2. Click **Add file → Upload files** and drop in `index.html`, `config.js`, `schema.sql` and this `README.md`. Commit.
3. Go to **Settings → Pages**, set **Source: Deploy from a branch**, branch **main**, folder **/ (root)**. Save.
4. After a minute your site is live at `https://<your-username>.github.io/krillion-fermi-club/`. Share that link.

## Running it
- **Moderating:** in Supabase, **Table Editor → players / scores** lets you fix or delete any row. Deleting a player also deletes their scores.
- **Forgotten passwords:** there is no email, so reset it for them in **Authentication → Users → (user) → Send password recovery / or delete the user** and let them join again.
- **Free tier note:** Supabase pauses a free project after about a week with no activity. A daily-scores group won't hit that, but if the site ever says it can't load scores, open the Supabase dashboard and click **Restore**.
- **Score parsing:** the patterns live in `parseKrillion` and `parseFermi` inside `index.html`. Krillion reads `X/700`, `X pts` or depth in metres, and maps the puzzle number (`#111`) to its date (#1 = 16 July 2026).
