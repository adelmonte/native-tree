# native tree

Build files to pull into your own buildbot: a text-mode system, a desktop, and applications with the libraries they need.

Each directory is one build file: `package.build`, its patches and other files, the public keys its sources are signed with (`keys/pgp/`), and `release-check.toml`, which tells buildbot where new releases are announced. No binaries are kept here: your build server builds what you add, for your CPU.

```console
$ buildbot add ./hyperfine
$ buildbot build hyperfine
```

`index.toml` lists every package: name, version, description, kind (`application`, `tool` or `library`), tier and status.

## Tiers

| Tier | Holds | Packages |
|---|---|---|
| `base` | What a text-mode install is made of, and what that needs to run | 197 |
| `desktop` | What the native desktop adds, and what that needs to run | 141 |
| `catalogue` | Everything else, and what the other two need only to be built | 3238 |

Base and desktop are owned: they're the build files native's own systems are built from, and meant to be reviewed. That review hasn't been done yet. The catalogue isn't reviewed.

A catalogue package with `system = true` does more than put a program on the system: it has a daemon, a part of the login, session or boot, udev rules, kernel module settings, PAM files or a setuid program. Look at those before you use them. There are 223.

Both owned tiers are incomplete. Some of native's own programs (`native`, `buildbot` and the core daemons among them) aren't here, because their build files take the source from an archive that isn't published. `mesa` isn't either: the one there is makes drivers for Intel GPUs only.

## Status

| Status | Means |
|---|---|
| `built` | This build file was built once, as it is, with `package-build`, by itself or by a buildbot. Not that the program was tried |
| `untested` | There is no record of this very file being built. Expect some in the catalogue to need a fix |
| `needs-x11` | Only in the catalogue: it uses X11 libraries or an X server, and no switch to build it without them is known. Its dependencies are listed as they are. The tree is for Wayland, so these are here to be sorted out, not recommended |

Some of the desktop's packages (`dbus`, `libglvnd` and `libxkbcommon`, for example) still depend on X11 libraries, so those are in the desktop tier too. A package that needs an X server only for its tests is built without running them, and its build file says so.

The catalogue's build files were generated from existing packaging and checked by a program, not by a person, except the 143 that base and desktop need to be built, which come from the same place as those. The checks are static: bash and `package-build info` can read it, its fields, checksums and files are there, and nothing in it refers to tools a native system doesn't have. The owned tiers are copied with few changes, and only read. Some of their packages have a service file added here, for init-sv; `package-build` makes the ones for the other inits from it.

Many packages aren't complete yet: 1927 of these 3576 need at least one package that isn't here, so it has to be in your own tree first. 581 were built. This covers only part of what's planned.

A package without a `release-check.toml` isn't updated by itself.

## Licence

The build files are under 0BSD (`LICENSE`): use them as you like. That covers the packaging, not the programs, whose licences are in each build file's `license` field. Patches under another licence are listed in the `REUSE.toml` beside them, with the licence's text in `LICENSES/`; keep those together. Base and desktop, and what they need to be built, don't have these lists yet: a patch there may be under the licence of the program it changes.
