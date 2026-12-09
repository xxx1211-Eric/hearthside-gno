# Demo script & storyboard — Hearthside (target ≤90 seconds)

Status: **not recorded.** Needs the deployed realm (see
DEPLOY_CHECKLIST.md) and a human to record/upload. Specs (length, host)
are unverified — check the official DoraHacks form first; 90 s / unlisted
YouTube or Loom is the safe default shape.

Rule for the whole video: show real transactions landing and the Render
page changing. No slides, no mock UI. If a call is slow, speed-ramp the
waiting, never fake the result.

| # | Time | Shot | Narration (EN, ~200 words total) |
|---|---|---|---|
| 1 | 0:00–0:08 | Realm home on gnoweb, stats line visible | "This is Hearthside — a tavern that lives entirely in one Gno realm. Guestbook, bounty board, tip jar. No frontend, no server: this page is the realm rendering its own state." |
| 2 | 0:08–0:25 | Actions tab → `SignGuestbook` from guest wallet → tx OK → refresh, new line + cheer it from host wallet | "Signing the guestbook is a transaction. Name, message, signer address, block height — on-chain. Cheers are one per address, and you can't cheer yourself." |
| 3 | 0:25–0:50 | `PostBounty` with 1 GNOT sent → bounty page shows escrow → guest `SubmitWork` with a link | "Posting a bounty escrows the reward inside the realm — the coins actually move. A hunter submits their work against it. The poster can't hunt their own job, and nobody can cancel once work is in." |
| 4 | 0:50–1:10 | Host `Approve` → tx OK → bounty page flips to *paid*, winner shown → guest balance before/after | "Approval pays the full escrow to the hunter. State is finalised before any coin moves, so there's no double-pay. Cancel and expiry refunds follow the same rule." |
| 5 | 1:10–1:25 | Guest `Tip` → stats line updates → host `WithdrawTips` | "And the tip jar: tips pool in the realm, only the host can withdraw, never more than the pool. Payable calls require a direct wallet call, so a script can't fake a payment that never arrived." |
| 6 | 1:25–1:30 | Home page, final stats; repo URL on screen | "Hearthside: about 540 lines of Gno, six tests, live on the Onyx testnet. Code and realm link are in the submission. Come sign the guestbook." |

## Shot list / prep
- [ ] Two funded throwaway keys (host + guest) in Adena or gnokey;
      balances visible for the before/after in shot 4.
- [ ] Pre-seed 2–3 guestbook lines and one already-paid bounty so pages
      don't look empty; perform the *new* actions live on camera.
- [ ] Browser zoom ~125%, notifications off, mnemonic/password nowhere
      on screen; record 1080p, cursor visible.
- [ ] Burn in captions (narration above) — judges may watch muted.
- [ ] Thumbnail/cover: home Render page screenshot.

## Fallback if deployment slips
Record the same script against local `gnodev` and say so on camera and in
the submission ("local devnet recording; testnet deploy pending faucet").
Honest fallback beats a polished fake — but per provisional rules a live
testnet deployment is required, so treat this as a placeholder only.
