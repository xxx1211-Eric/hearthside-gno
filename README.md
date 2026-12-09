# Hearthside — a tavern on Gno.land

**Sign the guestbook. Pin a bounty with real escrow. Leave a tip in the jar.**
One small Gno realm that is a working social place, not a landing page:
every name, job, submission, payment and tip below is realm state written
by a transaction and rendered by the realm itself on gnoweb.

Built for the **Gnome Tavern Hackathon** (DoraHacks × Gno.land).
Submission deadline: **2026-12-19 00:00 CST** (earliest reported close;
submit before then).

> ## Status (2026-12-09)
> - **Compile/test verified:** gno/gnokey **v1.8.1**, `gno fmt` + `gno lint`
>   clean, **10 unit tests + 1 filetest PASS** (`scripts/check.sh`).
> - **Deployer key ready:** `g1hg5q4xfqpwvupz77mu9f3udx82wrkrmvqkurgd`
>   (dedicated testnet-only key; module path already set in
>   `realm/gnomod.toml`). Guest key for seeding:
>   `g1as6nfqlprm348fhk4lv39a3yyunx4wnt86563q`.
> - **Live on Onyx testnet:** https://onyx.testnets.gno.land/r/g1hg5q4xfqpwvupz77mu9f3udx82wrkrmvqkurgd/hearthside
>   Deploy tx `INAFIJMgj4N0UEyVNCVkKIzZ+bqIVFiOkCmS8YVYSJU=` at height 1737297;
>   GPAS verdict passed 2026-12-09. Seeded with guestbook entries, a paid
>   1 GNOT bounty, an open 2 GNOT bounty and a 0.5 GNOT tip.
> - **Demo:** `assets/demo.mp4` (2.5-minute local QA recording, honestly labelled;
>   re-record against the live realm after deploy) and `assets/logo.png`.

## What it does

| Feature | Entry point | Rule that makes it real |
|---|---|---|
| Guestbook | `SignGuestbook(name, message)` | Stored on-chain with signer address + block height; Markdown-breaking characters stripped |
| Cheers | `Cheer(entryID)` | One cheer per address per entry; no self-cheering |
| Bounty board | `PostBounty(title, details, expiryHeight)` + ugnot | Reward is **escrowed in the realm** at post time |
| Submissions | `SubmitWork(bountyID, note)` | One per hunter; poster can't hunt their own job; expired bounties refuse work |
| Payout | `Approve(bountyID, index)` | Poster-only; full escrow to the chosen hunter; state finalised before coins move |
| Refund | `Cancel(bountyID)` / `ReclaimExpired(bountyID)` | Cancel only before any submission (work can't be stranded); after expiry the poster reclaims |
| Tip jar | `Tip(message)` + ugnot, `WithdrawTips(amount)` | Tips pool in the realm; only the host (deployer) can withdraw, never more than the pool |
| Pages | `Render("")`, `Render("guestbook")`, `Render("bounties")`, `Render("bounty/<id>")` | The realm renders its own UI as Markdown on gnoweb — no separate frontend to host |

No fees anywhere. All amounts are ugnot (1 GNOT = 1,000,000 ugnot).
Accounting invariant: realm balance ≥ open escrow + tips held, maintained
by updating state before every banker send (checks-effects-interactions).

## Why this shape

The hackathon asks for "anything real on the Gno.land testnet". A tavern
guestbook alone is a counter with better PR; a bounty board alone is a
form. Together with a tip jar they exercise the three things a realm must
get right — **identity** (who signed/cheered/submitted), **custody**
(escrow that can only leave to the winner or back to the poster), and
**rendering** (a page worth opening) — in ~540 lines a judge can read in
one sitting. It is also genuinely usable the day it deploys: the first
visitor can sign, post a 1-GNOT job, and watch it get paid.

## Security notes

- Payable entry points require `cur.Previous().IsUserCall()`, not just
  `IsUser()`: in a MsgRun script, `OriginSend` reports coins that never
  left the sender, so crediting them would mint escrow from nothing.
  (This is the classic Gno tip-jar bug; Hearthside is written against it.)
- `requirePayment` accepts exactly one denom (`ugnot`), amount > 0 —
  no mixed-denom envelopes, no zero-value "escrow".
- Every payout path is poster/host-gated, checks state first, writes the
  final state, and only then calls the banker. Double-approve,
  approve-after-cancel, overdraw-the-tip-jar and cancel-after-submission
  all panic; each has a test.
- User text is length-capped and stripped of `[ ] \` | < >` and newlines
  before storage, so guestbook lines can't inject Markdown links or break
  the Render pages. Underscores/parentheses survive so submission URLs
  stay intact.
- Known limits, stated plainly: no spam rate-limiting beyond gas cost;
  guestbook/bounty history grows unboundedly (Render caps what it shows);
  the host is trusted for the tip jar only, never for escrow; testnet
  GNOT has no value and this is not a financial product.

## Layout

```
realm/
  hearthside.gno        the realm (guestbook + bounty escrow + tip jar + Render)
  hearthside_test.gno   10 unit tests (happy paths + accounting)
  reject_unpaid_filetest.gno  rejection-path golden test
  gnomod.toml           module path with the deployer address filled in
assets/  logo.png + demo.mp4 (45s)
scripts/ check.sh — fmt + lint + test in one command
docs/
  DEPLOY_CHECKLIST.md   human steps: toolchain, key, faucet, addpkg, seeding
  DEMO_SCRIPT.md        90-second demo storyboard + narration + shot list
  SUBMISSION_DRAFT.md   DoraHacks form field drafts + unverified-items list
AI_DISCLOSURE.md        what AI did, what a human must still do
```

## Run it locally

```bash
# Install gno / gnokey / gnodev (official installer from docs.gno.land)
curl -fsSL https://raw.githubusercontent.com/gnolang/gno/master/misc/install.sh | sh
export PATH="$PATH:$HOME/.gno/bin"

./scripts/check.sh   # fmt + lint + 10 unit tests + 1 filetest
```

## Deploy to the Onyx testnet

Full step-by-step with the human-only parts marked:
[`docs/DEPLOY_CHECKLIST.md`](docs/DEPLOY_CHECKLIST.md). In short: create a
throwaway `gnokey` key, fund it at the faucet (hCaptcha — human step),
put its `g1…` address into `gnomod.toml`, then

```bash
gnokey maketx addpkg \
  -pkgpath "gno.land/r/<your-g1-address>/hearthside" \
  -pkgdir . \
  -gas-fee 5000ugnot -gas-wanted 5000000 \
  -chainid onyx-1 -remote https://rpc.onyx.testnets.gno.land:443 \
  <your-key-name>
```

(Chain ID / RPC per docs.gno.land at research time — re-verify on the
networks page before running; use `-simulate only` first to size gas and
the storage deposit.) The realm then lives at
`https://onyx.testnets.gno.land/r/<your-g1-address>/hearthside`.

## AI disclosure

This entry was drafted with AI assistance (Muse): realm code, tests,
README, demo script and submission drafts. A human reviews, compiles,
deploys, signs, records the demo and submits. Full statement in
[`AI_DISCLOSURE.md`](AI_DISCLOSURE.md). Whether the hackathon's official
terms permit AI-assisted entries is **unverified** (official page was
unreadable during research) and must be checked before submitting; the
disclosure stays in either way.
