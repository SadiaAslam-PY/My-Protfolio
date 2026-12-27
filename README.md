# Sadia Aslam: AI Engineer Portfolio
Static site (`index.html`, `css/style.css`, `js/main.js`, `assets/`). Optional Python server saves messages to a database.

## Open the site
The email form only works when the site is opened through a web address, not as a file. Double-click `open_site.bat` (needs Python, opens http://localhost:8000) for email only, or `run.bat` (opens http://localhost:5000) for email plus the database copy. Online hosting such as GitHub Pages also works.

## Contact form: email first, database second
Messages are emailed to sadiaaslam1236@gmail.com straight from the visitor's browser through FormSubmit (formsubmit.co). No password or server is needed.
One-time activation: send a test message from the form, open the email from FormSubmit in Gmail (check Spam) and click Activate Form. After that every message arrives in your inbox.
If the site runs with `run.bat`, each message is also saved in `server/messages.db`. Read them at http://localhost:5000/messages (CSV at /messages.csv).

## Put it online for free
Upload the folder to GitHub Pages or Netlify. Email works there. The database copy needs a Python host (see `render.yaml`) and is optional.

## Notes
- Opening `server/messages.db` in Notepad shows unreadable text: use the /messages page.
- Optional server-side email (SMTP or Resend) is supported through `server/.env`; see `server/.env.example`.
- Evidence images come from my own notebooks. No templates are used. AI assistance (Claude) helped draft code and wording; I verified the content.
