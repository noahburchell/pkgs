module Glibc where
import Dancer.Types

pkg :: Package
pkg = Package
  { pkgName = "sys-libs/glibc"
  , pkgVersion = "2.39"
  , pkgDeps = ["sys-devel/binutils"]
  , pkgUseFlags = ["nls", "nscd", "static-libs", "vsyscall"]
  , pkgSource = GitSource "https://sourceware.org/git/glibc.git" "glibc-2.39"
  , buildMode = Autoconf
  }
