module Passwd where

import Data.Char
import Data.Text (Text)
import qualified Data.Text as T

data PasswdValidity
  = ValidPasswd
  | PasswdContainsNoLowerCaseLetter
  | PasswdContainsNoUpperCaseLetter
  | PasswdContainsNoDigit
  | PasswdContainsNoSpecialCharacter
  | PasswdToShort
  deriving (Show, Eq)

passwdValidity :: Text -> PasswdValidity
passwdValidity passwd
  | none isLower        = PasswdContainsNoLowerCaseLetter
  | none isUpper        = PasswdContainsNoUpperCaseLetter
  | none isDigit        = PasswdContainsNoDigit
  | none isSpecial      = PasswdContainsNoSpecialCharacter
  | T.length passwd < 8 = PasswdToShort
  | otherwise           = ValidPasswd
  where
    none predicate = T.all (not . predicate) passwd
    isSpecial = not . isAlphaNum

explain :: PasswdValidity -> Text
explain ValidPasswd                      = "Password is valid"
explain PasswdToShort                    = "Password is to short"
explain PasswdContainsNoUpperCaseLetter  = "Password contains no upper-case letter"
explain PasswdContainsNoLowerCaseLetter  = "Password contains no lower-case letter"
explain PasswdContainsNoDigit            = "Password contains no digit"
explain PasswdContainsNoSpecialCharacter = "Password contains no special charactor"
