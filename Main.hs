import Passwd

import Reflex.Dom
import Data.Default (def)

main :: IO ()
main = mainWidget $ do
  el "h1" $ text "Password Checker"
  passwdBox <- textAreaElement def
  let passwd = value passwdBox
      validity = passwdValidity <$> passwd
      passwdIsValid = (ValidPasswd ==) <$> validity
  el "div" $ do
    dyn_ $ ffor passwdIsValid $ \isValid -> if (not isValid)
      then dynText $ explain <$> validity
      else do
        el "div" $ text "Repeat your password:"
        passwdRepeatBox <- textAreaElement def
        let passwdsAreEqual = (==) <$> value passwdRepeatBox <*> passwd
        el "div" $ do
          dynText $ ffor passwdsAreEqual $ \areEqual -> if areEqual
            then "Passwords are equal."
            else "Passwords are different."
