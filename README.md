# Official itssuross Homebrew tap

This is the official Homebrew tap for itssuross macOS software. The tap
currently offers Axiom and Kestrel for Apple Silicon Macs.

```sh
brew tap itssuross/tap
```

## Kestrel

Kestrel runs ARM64 kernels and firmware on Apple Silicon Macs with macOS 26
or later. The formula builds from source using Swift 6.2 or later and the
macOS SDK.

With Homebrew 7 or later, run `brew trust --formula itssuross/tap/kestrel`
before installing.

```sh
brew install itssuross/tap/kestrel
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

## Axiom

Axiom is a native code editor for Apple Silicon Macs with macOS 26 or later.
The formula builds from source using Xcode 27 or later, which includes Swift 6.4
or later.

With Homebrew 7 or later, run `brew trust --formula itssuross/tap/axiom`
before installing.

```sh
brew install itssuross/tap/axiom
```

```sh
brew upgrade axiom
```

Run `axiom` from the terminal or open the installed app bundle.

```sh
open "$(brew --prefix axiom)/Axiom.app"
```

See the [Axiom repository](https://github.com/itssuross/axiom) for usage
and configuration.
