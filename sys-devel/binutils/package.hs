module Binutils where
import Dancer.Types

pkg :: Package
pkg = Package
  { pkgName = "sys-devel/binutils"
  , pkgVersion = "2.42"
  , pkgDeps = []
  , pkgUseFlags = ["nls", "gold", "plugins", "static-libs"]
  , pkgSource = GitSource "https://sourceware.org/git/binutils-gdb.git" "binutils-2_42"
  , buildMode = Autoconf
  }
