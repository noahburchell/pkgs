module Sources where

import Dancer.Types

sources :: [SourceRepo]
sources =
  [ GitSource "gnu" "https://git.savannah.gnu.org/git/make.git" "master"
  ]

data SourceRepo
  = GitSource String String String
  deriving (Show, Eq)
