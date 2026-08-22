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
