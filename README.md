# Limity for Homebrew

[Limity](https://github.com/arnabbagxd/Limity) is a free, open-source Mac menu bar app that shows what's left on all your AI tools.

## Install

```bash
brew install arnabbagxd/tap/limity
```

Homebrew builds Limity on your Mac, which takes a minute or more. You need:

- macOS 15.6 or later
- Swift 6.2 or later, which comes with Xcode 26 or its Command Line Tools

If your Mac is older, or you don't want to build it, use the [download](https://github.com/arnabbagxd/Limity/releases/latest) instead.

## Open

```bash
open "$(brew --prefix limity)/Limity.app"
```

To list Limity with your other apps, run this once. It does nothing if Limity is already in Applications.

```bash
[ -e /Applications/Limity.app ] || ln -s "$(brew --prefix limity)/Limity.app" /Applications/Limity.app
```

If you installed Limity from the `.dmg` before, quit it and move it to the Trash first.

## Update

```bash
brew update
brew upgrade limity
```

Then quit Limity and open it again. Your settings and history are kept.

## Uninstall

Quit Limity, then run:

```bash
brew uninstall limity
[ ! -L /Applications/Limity.app ] || rm /Applications/Limity.app
```

The second line removes the link in Applications, if you made one. To remove your data and sign-ins too, see [How do I uninstall Limity?](https://github.com/arnabbagxd/Limity#faq)

## Problems

Please [report them](https://github.com/arnabbagxd/Limity/issues/new?template=bug_report.yml) in the Limity repository.
