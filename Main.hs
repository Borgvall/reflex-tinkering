import Passwd

import Reflex.Dom
import Data.Default (def)

main :: IO ()
main = mainWidget $ do
  el "h1" $ text "Password Checker"
  passwdBox <- textAreaElement def
  el "div" $ do
    dynText $ (explain . passwdValidity) <$> value passwdBox
