module Package where

import Dancer.Types

pkg :: Package
pkg = Package
  { pkgName = "app-misc/cube"
  , pkgVersion = "1.1.1"
  , pkgDeps = []
  , pkgUseFlags = []
  , pkgSource = GitSource "https://github.com/noahburchell/cube.git" "v1.1.1"
  , buildMode = Make
  }
