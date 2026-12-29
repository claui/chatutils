# chatutils

## Installation

### Installing manually

Clone this repository to any directory you like.

### Installing from the AUR

Direct your favorite
[AUR helper](https://wiki.archlinux.org/title/AUR_helpers) to the
`chatutils` package.

### Building and installing a .deb package

Build the package (e.g. `dpkg-buildpackage -us -uc -b`) and install the
resulting `.deb`.

**Note (debhelper compat 13):** `dh_installsystemduser` *enables* the
systemd user path units but does not *start* them, so the download
watchers stay idle until the next login. Starting them on install was
restored in debhelper compat 14 — see the [compat upgrade
checklist][compat-checklist] and [`dh_installsystemduser(1)`][dh-isu].
To arm the watchers right away without logging out:

```shell
systemctl --user daemon-reload && systemctl --user restart paths.target
```

Once the build process requires Debian Trixie or newer and
`debhelper-compat` has been bumped to >= 14, this workaround can be
removed.

[compat-checklist]: https://manpages.debian.org/testing/debhelper/debhelper-compat-upgrade-checklist.7.en.html
[dh-isu]: https://manpages.debian.org/bookworm/debhelper/dh_installsystemduser.1.en.html

## Usage

See [`USAGE.md`](https://github.com/claui/chatutils/blob/main/USAGE.md) for details.

## Contributing to chatutils

See [`CONTRIBUTING.md`](https://github.com/claui/chatutils/blob/main/CONTRIBUTING.md).

## License

Copyright (c) 2026 Claudia Pellegrino

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
For a copy of the License, see [LICENSE](LICENSE).
