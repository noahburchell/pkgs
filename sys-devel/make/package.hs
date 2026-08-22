module Make where

import Dancer.Types

makePkg :: Package
makePkg = Package
  { pkgName = "sys-devel/make"
  , pkgVersion = "4.4.1"
  , pkgDeps = []
  , pkgUseFlags = ["guile"]
  , pkgSource = GitSource "https://git.savannah.gnu.org/git/make.git" "4.4.1"
  }
