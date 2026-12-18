[comment]: <> (SPDX-License-Identifier: AGPL-3.0)

[comment]: <> (----------------------------------------------------)
[comment]: <> (Copyright © 2024, 2025, 2026)
[comment]: <> (            Pellegrino Prevete)
[comment]: <> (All rights reserved)
[comment]: <> (----------------------------------------------------)

[comment]: <> (This program is free software: you can redistribute)
[comment]: <> (it and/or modify it under the terms of the)
[comment]: <> (GNU Affero General Public License as published)
[comment]: <> (by the Free Software Foundation, either version)
[comment]: <> (3 of the License.)

[comment]: <> (This program is distributed in the hope that it)
[comment]: <> (will be useful, but WITHOUT ANY WARRANTY;)
[comment]: <> (without even the implied warranty of)
[comment]: <> (MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.)
[comment]: <> (See the GNU Affero General Public License)
[comment]: <> (for more details.)

[comment]: <> (You should have received a copy of the)
[comment]: <> (GNU Affero General Public License)
[comment]: <> (with this program.)
[comment]: <> (If not, see <https://www.gnu.org/licenses/>.)

# Crash Bash

A collection of Bash utility functions.

This library is being used by most of
Human Instrumentality Project (HIP)
programs.

A port of this libraries function,
together with many `coreutils` function
implementations is included in the
[Crash Javascript](
  https://crash-js.humaninstrumentalityproject.org)
library.

Many programs using the Crash Bash
library also use the Crash Javascript
library because programs written with them
are written same way so it's very easy
to port them.

## Installation

The library in this source repo
can be installed from source using GNU Make.

```bash
make \
  install
```

The library is officially published on the
the uncensorable
[Ur](
  https://ur.humaninstrumentalityproject.org)
user repository and application store as
`libcrash-bash`.
The source code is published on the
[Ethereum Virtual Machine File System](
  https://github.com/themartiancompany/evmfs)
so it can't possibly be taken down.

To install it from there just type

```bash
ur \
  libcrash-bash
```

A censorable HTTP Github mirror of the universal recipe
is hosted on
[libcrash-bash-ur](
  https://github.com/themartiancompany/libcrash-bash-ur).
Be aware it could go offline any time.

A mirror of the library source code is on
The Martian Company's Github mirror repository
at
[`themartiancompany/crash-bash`](
  https://github.com/themartiancompany/crash-bash).

A mirror of this page is on the mirror's
[Github Pages](
  https://themartiancompany.github.io/crash-bash).

### Documentation

Crash Bash library documentation in HTML format
can be consulted in HTTP on
[`crash-bash.docs.humaninstrumentalityproject.org`](
  https://crash-bash.docs.humaninstrumentalityproject.org).

A mirror of the documentation is published on
the
[Github pages](
  https://themartiancompany.github.io/crash-bash-docs)
of the `docs` documentation source code
submodule Github mirror from The Martian Company at
[`crash-bash-docs`](
  https://github.com/themartiancompany/crash-bash-docs).

Code examples are in the `examples` directory.


#### Manuals

Manual entries for the library
can be consulted using the `man` utility and are
automatically installed with the program.

```bash
man \
  libcrash-bash
```

The library manuals can be browsed in HTML format on
[`crash-bash.man.humaninstrumentalityproject.org`](
  https://crash-bash.man.humaninstrumentalityproject.org).

A mirror is available on the
[Github Pages](
  https://themartiancompany.github.io/crash-bash-man). 
of the `man` documentation source code
submodule Github mirror from The Martian Company at
[`crash-bash-man`](
  https://github.com/themartiancompany/crash-bash-man).


## License

Crash Bash is released by Pellegrino Prevete
under the terms of the
[GNU Affero General Public License version 3](
  COPYING).

- [Library authors](
    AUTHORS.rst).
