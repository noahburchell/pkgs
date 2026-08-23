module Git where
import Dancer.Types

pkg :: Package
pkg = Package
  { pkgName = "dev-vcs/git"
  , pkgVersion = "2.44.0"
  , pkgDeps = ["sys-libs/glibc"]
  , pkgUseFlags = ["nls", "curl", "perl", "pcre", "gpg", "cvs", "webdav"]
  , pkgSource = GitSource "https://github.com/git/git.git" "v2.44.0"
  , buildMode = Autotools
  }
