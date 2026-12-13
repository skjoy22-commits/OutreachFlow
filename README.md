# OutreachFlow — AI Cold Outreach Platform (ফুল সেলফ-হোস্টেড)

নিজের মেশিনে হোস্ট করা AI-পাওয়ার্ড কোল্ড ইমেইল আউটরিচ প্ল্যাটফর্ম — ওয়ার্মআপ, ক্যাম্পেইন, ইউনিবক্স, লিডস, অ্যানালিটিক্স, ডেলিভারেবিলিটি, API ও হোয়াইট-লেবেলসহ।

## Quick start

```bash
npm install          # deps + prisma client
npx prisma db push   # SQLite database
npm run dev          # অথবা: npx next start -p PORT
```

প্রথমবার: `/signup` থেকে অ্যাকাউন্ট → Accounts-এ Simulated অ্যাকাউন্ট কানেক্ট → Runs দেখুন।

## মডিউল

| মডিউল | ফিচার |
|--------|-------|
| Accounts | IMAP/SMTP + Gmail OAuth + Simulated, AES-256-GCM এনক্রিপশন |
| Warmup | র‍্যাম্প-আপ, পিয়ার-এক্সচেঞ্জ, উইন্ডো/টাইমজোন, হেলথ-স্কোর, চার্ট |
| Leads | লিস্ট, CSV ইমপোর্ট (flexible headers), ভ্যালিডেশন |
| Campaigns | AI সিকোয়েন্স (OpenAI/টেমপ্লেট), Spintax, {{variables}}, A/B, রোটেশন, ট্র্যাকিং, unsubscribe |
| Unibox | IMAP/Gmail সিংক, থ্রেড, AI ক্যাটেগরি + AI রিপ্লাই, স্নুজ/রিমাইন্ডার |
| Analytics | টাইমলাইন, ক্যাম্পেইন তুলনা, অ্যাকাউন্ট পারফরম্যান্স |
| Deliverability | DNS audit (SPF/DKIM/DMARC/MX), বাল্ক ভ্যালিডেশন, প্লেসমেন্ট টেস্ট |
| Integrations | Webhooks (HMAC), REST API + keys, হোয়াইট-লেবেল, প্ল্যান-লিমিট |

## Public API

```
GET  /api/public/v1/campaigns
GET  /api/public/v1/leads?take=50
POST /api/public/v1/leads      {email, firstName, ...}
GET  /api/public/v1/replies?take=25
Header: Authorization: Bearer of_live_xxx   (Integrations পেজ থেকে তৈরি করুন)
```

## Webhooks

Events: reply.received · lead.created · lead.unsubscribed · campaign.completed
Headers: X-OF-Event + X-OF-Signature (hex sha256 of body, secret দিয়ে)।

## Environment (`.env`)

- `DATABASE_URL` — SQLite path
- `APP_SECRET` — JWT + ক্রেডেনশিয়াল এনক্রিপশন (production-এ অবশ্যই বদলান)
- `APP_URL` — public URL (OAuth/redirect)
- `OPENAI_API_KEY` — AI জেনারেশন/ক্যাটেগরি/রিপ্লাই (ঐচ্ছিক)
- `GMAIL_CLIENT_ID` / `GMAIL_CLIENT_SECRET` — Gmail OAuth (ঐচ্ছিক), redirect: `{APP_URL}/api/auth/gmail/callback`

## Tech stack

Next.js 15 · TypeScript · Tailwind v4 · Prisma+SQLite · jose JWT · Nodemailer · ImapFlow · OpenAI SDK · Recharts · node-cron-মুক্ত বিল্ট-ইন শিডিউলার

## নিরাপত্তা

- SMTP/IMAP পাসওয়ার্ড ও OAuth টোকেন AES-256-GCM এনক্রিপ্টেড
- httpOnly JWT সেশন, workspace-scoped authorization
- API keys শুধু sha256 হ্যাশ সংরক্ষিত; webhooks HMAC-সাইনড
- প্ল্যান-লিমিট এনফোর্সড (accounts/leads/emails/AI)

## Brand 

- Logo: `src/components/brand/logo.tsx` — `<Logo variant="tile|glyph|mono" />` ("Flowgram" মার্ক: ডাবল-চেভরন flow + cyan টিপ)
- Favicon: `src/app/icon.svg`
- নিয়ম: clear-space = mark-এর ২৫%, সর্বনিম্ন ১৬px, gradient টাইল নয় — solid indigo
