import Passwd

import Reflex.Dom
import Data.Default (def)

main :: IO ()
main = mainWidget $ do
  el "h1" $ text "Password Checker"
  passwdBox <- textAreaElement def
  let validity = passwdValidity <$> value passwdBox
      passwdIsValid = (ValidPasswd ==) <$> validity
  el "div" $ do
    dyn_ $ ffor passwdIsValid $ \isValid -> if (not isValid)
      then dynText $ explain <$> validity
      else blank
