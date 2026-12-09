# Deploy checklist — Hearthside (human steps marked 👤)

Nothing here has been done yet. No registration, signing, faucet request
or deployment was performed during preparation. Deadline (provisional,
from research mirrors): **Friday 2026-12-19 00:00 CST** — leave a day of
slack; aim to submit by 2026-12-17.

## 0. Verify the official terms first 👤 (browser)
- [ ] Open https://dorahacks.io/hackathon/gnome-tavern/detail in a real
      browser (text fetch failed during research) and read: eligibility /
      restricted jurisdictions (mainland China?), age, team size,
      multiple entries, **AI-assisted entries**, exact BUIDL form fields,
      demo-video specs (length/host), payout wallet + KYC + tax clauses,
      free-entry confirmation, current BUIDL count.
- [ ] If AI-assisted entries are prohibited, stop — do not submit this.
- [ ] Confirm chain ID / RPC / faucet for the current testnet on
      docs.gno.land networks page (research values: chain `onyx-1`,
      RPC `https://rpc.onyx.testnets.gno.land:443`, faucet
      https://faucet.gno.land — all to re-verify).

## 1. Toolchain 👤/agent (needs a machine where installs are OK)
- [ ] `curl -fsSL https://raw.githubusercontent.com/gnolang/gno/master/misc/install.sh | sh`
      then `export PATH="$PATH:$HOME/.gno/bin"`; check `gno version`,
      `gnokey version`. (Review the installer before piping to sh if
      that bothers you — it should, a little.)
- [ ] In `realm/`: `gno fmt ./...` → `gno lint ./...` → `gno test ./...`
      **This code has never been compiled.** Expect possible fixes
      (e.g. `runtime.ChainHeight`, `t.Helper`, test-harness details).
      Fix, re-run until green, and update the README status banner with
      the real result. Do not deploy red tests.
- [ ] Optional but recommended: `gnodev .` and click through the realm
      locally; call each function once from the Actions tab.

## 2. Key + faucet 👤 (human-only)
- [ ] `gnokey add hearthside` — set a password, **write the 24-word
      mnemonic on paper**. Throwaway testnet key; never reuse for real
      funds, never paste the mnemonic into chat/files/screenshots.
- [ ] `gnokey list` → copy the `g1…` address.
- [ ] Faucet: https://faucet.gno.land → paste address, pick the current
      testnet (Onyx), solve the **hCaptcha** 👤, submit. Rate-limited;
      one request should cover deploy + seeding (storage deposit for a
      realm this size was ~0.3 GNOT in comparable entries, plus gas).
- [ ] Confirm: `gnokey query bank/balances/<g1-address> -remote https://rpc.onyx.testnets.gno.land:443`

## 3. Deploy 👤 (signing)
- [ ] Edit `realm/gnomod.toml`: replace `REPLACE_WITH_YOUR_G1_ADDRESS`
      with your `g1…` address.
- [ ] Dry run first (sizes gas + storage deposit):
      ```bash
      cd realm
      gnokey maketx addpkg \
        -pkgpath "gno.land/r/<g1-address>/hearthside" -pkgdir . \
        -gas-fee 5000ugnot -gas-wanted 5000000 \
        -chainid onyx-1 -remote https://rpc.onyx.testnets.gno.land:443 \
        -simulate only hearthside
      ```
- [ ] Same command without `-simulate only` to deploy 👤 (password prompt).
      If it fails with a CLA error, sign once at `r/sys/cla` and retry
      (per docs; CLA was off on all networks at research time).
- [ ] Wait a few seconds, open
      `https://onyx.testnets.gno.land/r/<g1-address>/hearthside`.
      If "package not known" persists >1 min, check
      https://gpas.latest.testnets.gno.land for the refusal reason.
- [ ] Record: realm URL, deploy tx hash, block height → paste into
      README + SUBMISSION_DRAFT, delete the "not deployed" banner.

## 4. Seed demo activity 👤 (signing; a second key makes it honest)
Use a second throwaway key (`gnokey add guest`, faucet it too) so the
guestbook/bounty flow shows two real addresses, not self-dealing:
- [ ] Host signs guestbook; guest signs + cheers host's entry.
- [ ] Host posts a bounty (e.g. 1,000,000 ugnot = 1 test GNOT):
      `gnokey maketx call -pkgpath ... -func PostBounty -args '"..."' -args '"..."' -args 0 -send 1000000ugnot ...`
      (check exact `-send`/`-args` syntax with `gnokey maketx call -h`
      on the installed version — do not trust this file blindly).
- [ ] Guest submits work; host approves → guest balance increases.
- [ ] Guest tips the jar; host withdraws part of it.
- [ ] Screenshot each Render page state for the submission/demo fallback.

## 5. Repo + video + DoraHacks 👤
- [ ] Public GitHub repo with this folder's contents (README at root),
      realm URL + tx hash filled in, status banner updated honestly.
- [ ] Record the demo per `DEMO_SCRIPT.md` (≤90 s), upload where the
      official form wants it (spec unverified — see step 0).
- [ ] DoraHacks account 👤 → BUIDL form → paste from
      `SUBMISSION_DRAFT.md`, attach repo + realm + video links, keep the
      AI disclosure line.
- [ ] Submit before **2026-12-19 00:00 CST**; screenshot the confirmation.
- [ ] If it wins: winners-only KYC before payout (provisional), payout in
      GNOT at market price (provisional) — re-verify both in official
      terms; never share mnemonic/seed with anyone claiming to help.
