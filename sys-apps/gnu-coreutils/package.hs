module GnuCoreutils where
import Dancer.Types

pkg :: Package
pkg = Package
  { pkgName = "sys-apps/gnu-coreutils"
  , pkgVersion = "9.4"
  , pkgDeps = ["sys-libs/glibc"]
  , pkgUseFlags = ["nls", "acl", "xattr", "static-libs"]
  , pkgSource = GitSource "https://git.savannah.gnu.org/git/coreutils.git" "v9.4"
  , buildMode = Autoconf
  }
