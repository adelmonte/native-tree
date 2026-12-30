# native tree

Build files to pull into your own buildbot: a text-mode system, a desktop, and applications with the libraries they need. There are no binaries here; your build server builds what you add, for your CPU.

It is a selection, not everything there is: what isn't here you can package yourself, and it goes in your own tree beside these.

```console
$ buildbot add ./hyperfine       # from a copy of this tree
$ buildbot build hyperfine
```

With this tree's address as `tree_upstream` in `/etc/buildbot.toml`, `buildbot add hyperfine` takes it from here by name.

Each directory is one build file with its patches, the public keys its sources are signed with, and mostly a `release-check.toml`, which tells buildbot where new releases are announced; without one a package isn't updated by itself. `index.toml` lists them all, with their category, tier and status. If a package needs one that isn't here, that one has to be in your own tree first.

## Tiers

- `base`: a text-mode install, and what it needs to run.
- `desktop`: what the native desktop adds. Its toolkits still bring some X11 libraries.
- `catalogue`: everything else.

Where `index.toml` says `system = true`, the package does more than put a program on the system (a daemon, udev rules, a setuid program), so read it first.

`x11 = true` means that the program uses X11. Most build files that could go without it are made without; a few, such as `gtk3-x11` and `mesa-x11`, are a second build with it, in place of the plain one, for the desktops that need that. Nothing in base or desktop needs those. A `note` says what else a package needs.

## Changing what a package is built with

There are no switches to set: a build file is a short shell script, and you change what it builds with by editing it on your build server. A new upstream release changes only its version and checksum lines. [Cutting features from a package](https://wiki.nativelinux.io/tailoring/choices/) has examples.

## Bundles

`bundles.toml` has sets of build files for one purpose: a desktop environment, a web server, printing, a programming language.

## Licence

The build files are under 0BSD (`LICENSE`). That covers the packaging, not the programs, whose licences are in each build file's `license` field. Patches under another licence are listed in the `REUSE.toml` beside them, with the text in `LICENSES/`; keep those together. Base and desktop, and what they need to be built, don't have these lists yet: a patch there may be under the licence of the program it changes.
