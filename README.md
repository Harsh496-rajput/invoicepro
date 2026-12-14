# InvoicePro

Next.js, TypeScript and Supabase invoice draft manager. Email/password authentication, per-user invoice storage, GST calculations, paid/unpaid tracking, printable drafts and champagne/ivory 3D animation with persistent theme.

## Setup
Create Supabase project, run supabase/schema.sql in SQL Editor, copy .env.example to .env.local and set public URL and anon key. Never use service-role key in browser. Run npm install and npm run dev. Deploy on Vercel using Next.js preset and same environment variables. Configure Supabase auth site URL.

## Verification
Run npm run build; test two accounts for data isolation, invoice creation, duplicate number rejection, tax calculation and payment updates. No credentials included. Single-item invoice drafts only; no automatic payment processing, HSN/SAC, e-invoicing, full GST compliance validation or client master database. Verify applicable rates and required statutory details before issuing.
