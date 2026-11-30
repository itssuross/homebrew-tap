# Kestrel Homebrew tap

Kestrel runs ARM64 kernels and firmware on Apple Silicon Macs with macOS 26
or later. The formula builds from source using Swift 6.2 or later and the
macOS SDK.

With Homebrew 7 or later, run `brew trust --formula itssuross/tap/kestrel`
before installing.

```sh
brew tap itssuross/tap && brew install kestrel
```

```sh
brew upgrade kestrel
```

The formula ad-hoc signs the installed executable with `Kestrel.entitlements`
after copying it into the keg. Verify the signature and check for
`com.apple.security.hypervisor` with these commands.

```sh
codesign --verify --strict "$(brew --prefix kestrel)/bin/kestrel"
codesign -d --entitlements - "$(brew --prefix kestrel)/bin/kestrel"
```

See the [Kestrel repository](https://github.com/itssuross/kestrel) for usage
and the engineering manual.
