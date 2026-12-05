# Official itssuross Homebrew tap

This tap contains formulas for itssuross macOS software, including Axiom and
Kestrel. Keep each formula in `Formula/` and document its installation and
platform requirements in the README.

1. Download the tagged GitHub source archive for the formula's project. Run
   `shasum -a 256` on the archive and use that digest in the formula.
2. Update the formula's `url`, `sha256`, and version assertion. Preserve
   project-specific build, signing, and test requirements. Kestrel requires
   signing with `Kestrel.entitlements` and testing for
   `com.apple.security.hypervisor`.
3. On an Apple Silicon Mac, run
   `brew audit --strict --online itssuross/tap/<formula>`. Install or upgrade
   from the updated formula, run `brew test itssuross/tap/<formula>`, and run
   `brew audit --strict` for the tap's formulas.
4. Commit each formula or documentation file separately with a Conventional
   Commit. Use plain prose without em dashes. Push the updates and repeat
   the audit and test against the live tap.
