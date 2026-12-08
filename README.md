# homebrew-kza

[Homebrew](https://brew.sh) tap for [KZA](https://github.com/sadykbekAzamat/kza), an
open-source programming language with Kazakh syntax.

## Install

```bash
brew install sadykbekAzamat/kza/kzrunb
```

Homebrew builds `kzrunb` from source and fetches Rust for the build by itself, so the first
install takes a minute or two. Then:

```bash
kzrunb --version
kzrunb run salem.kza            # run a program
kzrunb build salem.kza          # a native executable
kzrunb setup                    # once: Zig, for --target windows / linux
kzrunb build salem.kza --target windows
```

Update: `brew upgrade sadykbekAzamat/kza/kzrunb`.
Remove: `brew uninstall kzrunb && brew untap sadykbekAzamat/kza`.

## A new KZA release (for maintainers)

After the tag `vX.Y.Z` is pushed to [sadykbekAzamat/kza](https://github.com/sadykbekAzamat/kza):

```bash
./update.sh X.Y.Z                    # the new url and sha256 in Formula/kzrunb.rb
git commit -am "kzrunb X.Y.Z" && git push
brew upgrade sadykbekAzamat/kza/kzrunb && brew test sadykbekAzamat/kza/kzrunb
```
