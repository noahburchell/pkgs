module Make where
import Dancer.Types

pkg :: Package
pkg = Package
  { pkgName = "sys-devel/make"
  , pkgVersion = "4.4.1"
  , pkgDeps = []
  , pkgUseFlags = ["guile", "nls"]
  , pkgSource = GitSource "https://git.savannah.gnu.org/git/make.git" "4.4.1"
  , buildMode = Autotools
  }
