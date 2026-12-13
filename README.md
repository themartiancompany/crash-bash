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
  https://github.com/themartiancompany/crash-js)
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
  https://github.com/themartiancompany/ur)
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

A censorable HTTP Github mirror of the recipe published there
is hosted on
[libcrash-bash-ur](
  https://github.com/themartiancompany/libcrash-bash-ur).
Be aware it could go offline any time.

## Documentation

The documentation source is available in the
[`docs`](
  https://github.com/themartiancompany/crash-bash-docs)
submodule directory.

It is installed together with the program
and can be browsely natively in your computer.

The documentation is available in HTML format on
the submodule's repository's
[Github pages](
  https://themartiancompany.github.io/crash-bash-docs).

Code examples are in the `examples` directory.

## License

Crash Bash is released by Pellegrino Prevete
under the terms of the GNU Affero General Public License version 3.
