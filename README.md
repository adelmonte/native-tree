# native tree

Build files to pull into your own buildbot: a text-mode system, a desktop, and applications with the libraries they need. There are no binaries here; your build server builds what you add, for your CPU.

Browse them at <https://native.lan/packages/>.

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

Base and desktop are the build files native's own systems are built from, and are meant to be reviewed; that hasn't been done yet. Both are incomplete: `native`, `buildbot`, some of the daemons and `mesa` aren't here. The catalogue was generated from existing packaging and checked by a program, not by a person. Where it says `system = true`, the package does more than put a program on the system (a daemon, udev rules, a setuid program), so look at it first.

## Status

- `built`: this very build file was built once. Not that the program was tried.
- `untested`: there is no record of it being built. Expect some to need a fix.
- `needs-x11`: it uses X11, and no switch to turn that off is known. The tree is for Wayland, so it's here to be sorted out, not recommended.

A `note` says what else stands in the way: some compilers are built with themselves, and have no first build here yet.

## Licence

The build files are under 0BSD (`LICENSE`). That covers the packaging, not the programs, whose licences are in each build file's `license` field. Patches under another licence are listed in the `REUSE.toml` beside them, with the text in `LICENSES/`; keep those together. Base and desktop, and what they need to be built, don't have these lists yet: a patch there may be under the licence of the program it changes.
