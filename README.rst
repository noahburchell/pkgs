Compass Linux Package Registry
==============================

Official package definitions for Compass Linux. All packages are defined in Haskell and managed by the Dancer package manager.

Structure
---------

Packages are organized by category::

    pkgs/
    ├── sources.hs                 # Upstream repository definitions
    ├── sys-libs/                  # System libraries
    │   ├── glibc/
    │   │   └── package.hs
    │   └── musl/
    │       └── package.hs
    ├── sys-devel/                 # Development tools
    │   ├── binutils/
    │   ├── gcc/
    │   └── make/
    ├── app-misc/                  # Miscellaneous applications
    │   └── sl/
    └── dev-vcs/                   # Version control systems
        └── git/

Package Definition
-------------------

Each package is a Haskell file defining its build configuration::

    module SL where
    import Dancer.Types

    slPkg :: Package
    slPkg = Package
      { pkgName = "app-misc/sl"
      , pkgVersion = "5.02"
      , pkgDeps = []
      , pkgUseFlags = []
      , pkgSource = GitSource "https://github.com/mtoyoda/sl.git" "5.02"
      , buildMode = Make
      }

Fields:

- ``pkgName``: Category/name format (e.g., ``app-misc/sl``)
- ``pkgVersion``: Version string
- ``pkgDeps``: List of package dependencies (by pkgName)
- ``pkgUseFlags``: Optional build flags users can enable
- ``pkgSource``: Source location (Git or Local)
- ``buildMode``: How to build (Make, Autotools, Autoconf, or Meson)

Build Modes
-----------

**Make**: Simple Makefile-based projects. Dancer finds and installs executables.

**Autotools**: Projects using autoconf + automake. Runs autoreconf, configure, make.

**Autoconf**: Projects with configure scripts. Runs configure, make.

**Meson**: Projects using Meson + Ninja. Runs meson setup, ninja, ninja install.

Adding Packages
---------------

1. Create a directory in the appropriate category: ``pkgs/category/pkgname/``
2. Write ``package.hs`` defining the package
3. Commit and push
4. Run ``dancer fetch`` to sync the registry

Contributing
------------

To add a package:

1. Fork this repository
2. Add your package definition
3. Test with ``dancer rebuild`` in your Compass system
4. Submit a pull request

Testing Packages Locally
------------------------

Add to your system config::

    testPkg = Package
      { pkgName = "category/name"
      , pkgVersion = "1.0"
      , pkgDeps = []
      , pkgUseFlags = []
      , pkgSource = GitSource "..." "tag-or-branch"
      , buildMode = Make
      }

Then::

    dancer rebuild
