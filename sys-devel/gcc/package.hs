module Gcc where
import Dancer.Types

pkg :: Package
pkg = Package
  { pkgName = "sys-devel/gcc"
  , pkgVersion = "13.2.0"
  , pkgDeps = ["sys-devel/binutils", "sys-libs/glibc"]
  , pkgUseFlags = ["lto", "nls", "openmp", "pgo", "static-libs", "cxx", "fortran"]
  , pkgSource = GitSource "https://gcc.gnu.org/git/gcc.git" "releases/gcc-13.2.0"
  , buildMode = Autoconf
  }
