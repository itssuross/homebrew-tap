# Kestrel Homebrew tap

1. Download the GitHub tag source tarball for the new Kestrel release from
   `https://github.com/itssuross/kestrel/archive/refs/tags/<tag>.tar.gz`.
   Run `shasum -a 256` on that file and use its digest in the formula.
2. Update `url`, `sha256`, and the version assertion in `Formula/kestrel.rb`.
   Preserve the post-install `codesign --entitlements Kestrel.entitlements`
   step and the test for `com.apple.security.hypervisor`.
3. Run `brew audit --strict itssuross/tap/kestrel` against the updated formula
   on an Apple Silicon Mac. Install or upgrade from the updated formula and
   run `brew test kestrel`.
4. Stage only `Formula/kestrel.rb` with `git add Formula/kestrel.rb` and commit
   it with a Conventional Commit such as `feat(kestrel): update to 1.1.0`.
   Commit any documentation changes individually. Push the formula update and
   repeat the audit and test against the live tap.
