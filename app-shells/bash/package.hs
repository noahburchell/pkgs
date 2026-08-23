module Bash where
import Dancer.Types

pkg :: Package
pkg = Package
  { pkgName = "app-shells/bash"
  , pkgVersion = "5.2"
  , pkgDeps = ["sys-libs/glibc"]
  , pkgUseFlags = ["readline", "nls", "net", "mem-scramble"]
  , pkgSource = GitSource "https://git.savannah.gnu.org/git/bash.git" "bash-5.2"
  , buildMode = Autoconf
  }
