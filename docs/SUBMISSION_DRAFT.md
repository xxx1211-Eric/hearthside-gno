# DoraHacks BUIDL submission draft — Hearthside

Exact form fields are **unverified** (official page unreadable during
research). Drafts below cover the usual fields; adapt to the real form.
Fill every `<...>` after deployment. Keep the AI disclosure.

## Title
Hearthside — a tavern on Gno.land

## Tagline (one line)
Sign the guestbook, pin a bounty with real escrow, leave a tip — one Gno realm that renders its own pages.

## Short description (~50 words)
Hearthside is a working tavern in a single Gno realm: an on-chain
guestbook with cheers, a bounty board where rewards are escrowed in the
realm and paid in full on approval (refunded on cancel/expiry, no fees),
and a host tip jar. The realm renders its own UI on gnoweb — no frontend,
no server.

## Long description
**What it is.** Three tavern fixtures, one realm (`hearthside.gno`,
~540 lines): (1) a guestbook — `SignGuestbook` stores name, message,
signer and block height, `Cheer` is one-per-address with no self-cheering;
(2) a bounty board with real custody — `PostBounty` escrows the ugnot
sent with the call, hunters `SubmitWork`, the poster `Approve`s and the
full escrow pays out, or `Cancel`/`ReclaimExpired` refunds it; cancel is
blocked once submissions exist so work can't be stranded; (3) a tip jar —
`Tip` pools ugnot in the realm, only the host can `WithdrawTips`, never
more than the pool. `Render` serves home / guestbook / board / per-bounty
pages as Markdown, so the whole product is browsable on gnoweb.

**Why.** "Build anything real on the testnet" — so instead of a landing
page, a place: identity, custody and rendering exercised together, small
enough to audit in one sitting, usable the day it deploys.

**Security.** Payable calls require a direct wallet call
(`IsUserCall`), so a MsgRun script can't be credited for coins that never
arrived — the classic Gno tip-jar bug. Exactly-one-denom payment checks,
poster/host gating, checks-effects-interactions on every payout, input
length caps + Markdown-injection stripping. Ten unit tests + one filetest cover happy paths, accounting
invariants, markdown-injection stripping and the unpaid-post rejection;
further rejection paths (double-cheer, non-poster approve/cancel,
cancel-after-submission, tip overdraw) are enforced in code and listed
in the README security notes.

**Links.** Realm (live): https://onyx.testnets.gno.land/r/g1hg5q4xfqpwvupz77mu9f3udx82wrkrmvqkurgd/hearthside
· Deploy tx: `INAFIJMgj4N0UEyVNCVkKIzZ+bqIVFiOkCmS8YVYSJU=` (height 1737297) · Repo: `<github url>` · Demo: `<video url after upload>`
· Verified: gno v1.8.1 fmt/lint clean, 10 unit tests + 1 filetest PASS.

**AI disclosure.** Built with AI assistance (Muse) for code and docs;
reviewed, deployed and submitted by a human. Testnet only; no real funds.

## Category / tags (if asked)
Social · Bounties · Realm / dApp · Testnet (Onyx)

## Team
Solo. `<name/handle as on DoraHacks>`

## What to verify on the official page before submitting ⚠️
1. Eligibility: restricted jurisdictions (mainland China named?),
   age ≥18, team-size limit, multiple entries per person.
2. **AI-assisted entries allowed?** (Only a participant assertion found;
   no official quote. If prohibited, do not submit.)
3. Exact form fields; demo-video length/host; repo requirements.
4. Free entry in official T&C (only Eventbrite $0 found so far).
5. Payout: GNOT at market price vs USDC, which wallet/network, winners'
   KYC deadline, tax clause. (All provisional from mirrors.)
6. Current BUIDL count / deadline confirmation
   (provisional: Fri 2026-12-19 00:00 CST; 16 upfront places —
   $2,000 / $1,000 / 14× $500; retention pool conditional, ignore it
   for expectations).

## Honest odds note (internal, not for the form)
>125 builds by ~Dec 2; final field plausibly 200–350. A polished,
genuinely-working, well-documented small realm: roughly 5–10% for some
upfront prize (mostly the $500 Builder tier), top-2 <1%. Human judging:
technical 40 / appeal 20 / creativity 20 / docs+demo 20 — this entry is
built to score on docs/demo and correctness, not novelty.
