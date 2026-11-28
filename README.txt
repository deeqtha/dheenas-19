DHEENA BIRTHDAY SITE - QUICK SETUP

WHAT IS INCLUDED
- index.html: the complete website, already wired for Supabase guestbook submissions
- assets/: flower artwork used by the website
- supabase-setup.sql: one SQL setup script


1) CREATE SUPABASE PROJECT
Go to https://supabase.com/dashboard and create a project. You must do this in your own account.


2) SET UP THE LETTERS DATABASE AND PHOTO STORAGE
In your Supabase project, open SQL Editor > New query.
Open supabase-setup.sql from this folder, copy all its contents into the SQL editor, and click Run.\n

3) ADD YOUR SUPABASE URL AND PUBLISHABLE KEY
In Supabase, find Project URL and Publishable key (or anon public key in older interfaces).
In index.html, search for these two lines near the bottom:
const SUPABASE_URL='YOUR_SUPABASE_PROJECT_URL';
const SUPABASE_KEY='YOUR_SUPABASE_ANON_KEY';
Replace the placeholder values with your project's URL and publishable key. Do NOT use a service_role or secret key in website code.


4) UPLOAD TO GITHUB
Upload the contents of this folder (index.html, assets folder, and optionally this README and SQL file) to the root of your GitHub repository. Keep the assets folder next to index.html.
Enable GitHub Pages: Repository > Settings > Pages > Deploy from a branch > main > /(root) > Save.


5) TEST
Wait for Pages to publish, open the site, choose "Someone who loves Dheena", submit a test note and photo, and verify the record appears in Supabase Table Editor > birthday_notes and the photo in Storage > birthday-photos.

IMPORTANT
The public guestbook permits anyone to read submitted notes and upload images. The password "nasty19" is a client-side playful gate and is not secure. Do not collect private or sensitive information.
