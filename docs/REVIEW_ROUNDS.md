# Self-review rounds — Hearthside (2026-12-09)

User rule: high-prize entries get at least 7-8 self-review/revision
rounds before final submission. Each round: critique -> change -> re-run
`scripts/check.sh` (fmt + lint + tests).

1. **Compile reality.** Critique: code had never been compiled; placeholder
   module path; `any` shadows a builtin (preprocess error); crossing-call
   panics cannot be recovered in unit tests; IssueCoins targeted the wrong
   address. Fix: installed gno v1.8.1, created dedicated testnet keys,
   filled module path, renamed `any`, rewrote tests to happy-path +
   accounting assertions. Result: lint clean, 6/6 tests PASS.
2. **Security / abuse.** Critique: no events for indexers/judges; unbounded
   submissions per bounty; 1-ugnot spam bounties; `#`/`!` markdown tricks.
   Fix: chain.Emit on sign/post/submit/pay/tip; 32-submission cap;
   1000-ugnot minimum reward; strip `#` and `!` in clean(). Tests PASS.
3. **UX / Render.** Critique: home page did not tell a visitor how to act;
   no tip/leaderboard pages; raw ugnot only; expired bounties looked open;
   guestbook Render unbounded. Fix: How-to section, `tips` and
   `leaderboard` pages, human GNOT formatting, "expired (poster may
   reclaim)" label, guestbook capped at latest 50. Tests PASS.
4. **Functionality gaps.** Critique: no read-only getters for judges/tools;
   bounty age invisible. Fix: OpenBountyCount/OpenEscrow/TotalPaid,
   CreatedAt height stored + shown. Tests PASS.
5. **Test depth.** Critique: 6 tests, rejection paths unproven. Fix: +4 unit
   tests (multi-cheer/leaderboard, counts/getters, partial tip withdraw,
   markdown injection) + filetest proving unpaid PostBounty is rejected.
   Result: 10 unit + 1 filetest PASS.
6. **Presentation.** Critique: README claimed "not compile-tested", no logo,
   no demo. Fix: README status rewritten with verified facts + addresses,
   assets/logo.png, assets/demo.mp4 (2.5 min, honestly labelled local QA).
7. **Judging alignment.** Critique: submission draft overstated test
   coverage and had placeholder links; competitor entries (tavern game,
   cellar, expense ledger) make "another tavern" weak — differentiator is
   real escrow custody. Fix: draft corrected, escrow-first framing kept,
   verified-facts line added.
8. **Final QA + deploy attempt.** Re-ran full check, verified Onyx RPC
   (onyx-1) reachable, checked deployer balance. Blocker: faucet captcha
   (human) before addpkg; demo upload needs a YouTube/Vimeo account;
   public GitHub repo creation needs the user's GitHub session.
