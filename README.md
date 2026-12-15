# InvoicePro

Small businesses need a simple way to prepare invoice drafts and track payment status.

## Overview and existing setup

Next.js, TypeScript and Supabase invoice draft manager. Email/password authentication, per-user invoice storage, GST calculations, paid/unpaid tracking, printable drafts and champagne/ivory 3D animation with persistent theme.

## Setup
Create Supabase project, run supabase/schema.sql in SQL Editor, copy .env.example to .env.local and set public URL and anon key. Never use service-role key in browser. Run npm install and npm run dev. Deploy on Vercel using Next.js preset and same environment variables. Configure Supabase auth site URL.

## Verification
Run npm run build; test two accounts for data isolation, invoice creation, duplicate number rejection, tax calculation and payment updates. No credentials included. Single-item invoice drafts only; no automatic payment processing, HSN/SAC, e-invoicing, full GST compliance validation or client master database. Verify applicable rates and required statutory details before issuing.

## Technology stack

Next.js, React, TypeScript, Supabase Auth and PostgreSQL.

## System architecture

```mermaid
flowchart TD
    N0["User signs in"] --> N1
    N1["Next.js invoice form"] --> N2
    N2["Validate draft and calculate GST"] --> N3
    N3["Supabase per-user storage"] --> N4
    N4["Invoice list and printable draft"]
```

## Application workflow

```mermaid
flowchart LR
    N0["Sign in with email/password"] --> N1
    N1["Create uniquely numbered invoice draft"] --> N2
    N2["Enter item, price and applicable tax"] --> N3
    N3["Review calculated totals"] --> N4
    N4["Save and update paid/unpaid status"] --> N5
    N5["Print draft"]
```

## How to use

1. Sign in with email/password.
2. Create uniquely numbered invoice draft.
3. Enter item, price and applicable tax.
4. Review calculated totals.
5. Save and update paid/unpaid status.
6. Print draft.

## Project structure

```text
invoicepro/
├── README.md
├── app
├── package.json
├── supabase
└── tsconfig.json
```

## Suggested verification checklist

- [ ] Create a sample invoice and confirm totals.
- [ ] Test duplicate invoice number rejection.
- [ ] Test separate accounts for data isolation.
- [ ] Change paid status and print the draft.

This is a reproducible checklist for local verification; the documentation update does not claim that these tests were executed.

## Repository and portfolio

[Source code](https://github.com/Harsh496-rajput/invoicepro) · [Harsh Raj portfolio](https://www.harshrajportfolio.in/)
