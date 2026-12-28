# Gate Metallurgy Hub · GATE Metallurgy (MT)

A static study site for the GATE Metallurgical Engineering paper, ready to host free on GitHub Pages, with optional accounts so each student's progress is saved and follows them to any device.

## What is in it

- **33 previous-year papers, 1990–2023** (no 2014 paper), 2,440 questions, each with the answer and a worked solution, year-wise and topic-wise, with filters and search.
- **Mock tests** in the GATE format: full papers or custom mixes, timer, question palette, mark for review, on-screen calculator, GATE negative marking, and keyboard shortcuts.
- **Results** with a section table, time spent on each question, marks lost to negative marking and a one-click retest of what you missed.
- **My progress**: accuracy and time per section, weak topics, daily goal and streak, score history.
- **Revise**: every wrong answer stays on a list until you get it right; timed retests of mistakes or saved questions.
- **Exam analysis**: marks share by section and question types across all papers, most asked topics, and a score calculator.
- **Labs**: carburising (Fick's second law), XRD peaks, Hall–Petch and ASTM grain size, Hollomon necking, JMAK kinetics, Arrhenius.
- **Notes** for every syllabus section and an interactive iron–carbon diagram.
- **Accounts** (sign up, sign in, sign out, password reset) through Supabase. Without accounts set up, the site still works and keeps progress in the browser.

## Credits

Prepared with the help of Claude Duet, Anthropic's assistant.

## Files

| Path | What it is |
|---|---|
| `index.html` | The whole site (HTML, CSS and JavaScript in one file) |
| `config.js` | Your Supabase project URL and public key, and the `requireLogin` switch |
| `data/` | One JSON file per paper, plus `index.json` |
| `fig/` | Figures used by questions |
| `vendor/supabase.js` | Supabase JavaScript client 2.121.0 (MIT licence in `vendor/`) |
| `supabase/schema.sql` | The database table and its security rules |
| `.nojekyll` | Tells GitHub Pages to serve the files as they are |

## Why Supabase

GitHub Pages only serves fixed files, so sign-in and saved progress need a separate service. Supabase's free plan gives email-and-password sign-in and a Postgres database whose row-level security rules let each user read and write only their own row, so the site needs no server code of its own. Firebase would also work, but would need its own rules and a different client.

## Set it up (about 20 minutes)

### 1. Secure your accounts first
1. **GitHub:** Settings → Password and authentication → turn on two-factor authentication.
2. **Supabase:** create an account at supabase.com (signing in with GitHub is simplest), then turn on multi-factor authentication in your account's security settings.

### 2. Create the Supabase project
1. New project → pick the free plan, a name such as `gate-metallurgy-hub`, and the region nearest your students (for India, South Asia (Mumbai)).
2. Set a strong database password and keep it in your password manager. The site never needs it.
3. When the project is ready, open **SQL Editor → New query**, paste all of `supabase/schema.sql`, and press **Run**. It should finish with "Success. No rows returned".

### 3. Put the keys in `config.js`
1. In Supabase open **Project Settings → API Keys**.
2. Copy the **Project URL** into `supabaseUrl`.
3. Copy the **publishable key** (or the legacy **anon public** key) into `supabaseAnonKey`.
4. Never paste the **secret** key or the **service_role** key anywhere in this repository. Those keys bypass the security rules.

The publishable key is designed to be public; the rules in `schema.sql` are what protect each user's data.

### 4. Put the site on GitHub
1. On GitHub, create a new repository, for example `YOUR-USERNAME.github.io` (this gives the shortest address). GitHub Pages is free for public repositories; a private repository needs a paid GitHub plan to use Pages.
2. Upload everything in this folder, keeping the folder structure. Either drag the files into **Add file → Upload files**, or from a terminal:
   ```
   git init
   git add .
   git commit -m "Gate Metallurgy Hub site"
   git branch -M main
   git remote add origin https://github.com/YOUR-USERNAME/YOUR-USERNAME.github.io.git
   git push -u origin main
   ```
3. In the repository open **Settings → Pages**, set **Source** to **Deploy from a branch**, choose **main** and **/ (root)**, and save.
4. After a minute or two the site is live at `https://YOUR-USERNAME.github.io/`.

### 5. Tell Supabase where the site lives
In Supabase open **Authentication → URL Configuration**:
1. **Site URL:** `https://YOUR-USERNAME.github.io/`
2. **Redirect URLs:** add `https://YOUR-USERNAME.github.io/**`

Without this, the confirmation and password-reset links in emails will not come back to your site.

### 6. Check the email settings
In **Authentication → Sign In / Providers → Email**, keep **Confirm email** on and set the minimum password length to 8 or more. Supabase's built-in email sender only allows a few emails an hour and is meant for testing; before you open the site to many students, add your own SMTP sender under **Authentication → Emails → SMTP settings**.

### 7. Try it
1. Open the site, press **Sign in → Create account**, and confirm the email.
2. Take a short mock test, then sign in on your phone: the result should be there.
3. In Supabase, **Table Editor → progress** shows one row per user.

## Settings

- `requireLogin: true` asks visitors to sign in before they attempt anything: mock and timed tests, Check answer on papers, topics, sections, search, saved questions and the question of the day, and for results, progress and revision. Reading papers, solutions, notes, analysis and labs stays open. Set it to `false` to make everything open.

## How saving works

- Progress is saved in the browser at once and sent to the account about 1.5 seconds after each change.
- When someone signs in, what they did in that browser before signing in is merged into their account: the newest answer to each question wins, and mock test histories are combined (the last 25 are kept).
- Signing out removes the progress from that browser; it stays in the account.
- **Account → Delete my progress** removes a user's saved progress. To remove a user completely, delete them in Supabase under **Authentication → Users**; their progress row is deleted with them.

## Things to know

- **Free plan pauses:** Supabase pauses free projects after about a week with no activity. The site still opens, but sign-in fails until you press **Restore** in the Supabase dashboard.
- **Preview on your computer:** the site loads its data with `fetch`, so open it through a local web server, not by double-clicking the file. In this folder run `python3 -m http.server 8000` and open `http://localhost:8000/`. To sign in there too, add `http://localhost:8000/**` to the Redirect URLs.
- **Changing questions:** edit the JSON file for that year in `data/`. Each question has its text, options, answer, solution, section and topic.
- **Content:** the question papers are published by the IITs and IISc that conduct GATE; the solutions and notes were written for this site. Keep that in mind before making the repository public.

## Answers and solutions behind sign-in

The question files in `data/` are public. Answers and worked solutions are kept in the Supabase table
`solutions`, which only signed-in students can read.

1. Run `supabase/solutions.sql` in the Supabase SQL Editor, with your own sign-in email in place of
   `your-email@example.com`. It should end by showing `owner_accounts = 1`.
2. Open `https://gatemetallurgyhub.github.io/#owner-upload`, sign in with that email, choose the file
   `gmh-solutions.json` (it is not in this repository) and press Upload.
