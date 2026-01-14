import Passwd

import Reflex.Dom
import Data.Default (def)

main :: IO ()
main = mainWidget $ do
  el "h1" $ text "Password Checker"
  passwdBox <- passwdWidget def
  let passwd = value passwdBox
      validity = passwdValidity <$> passwd
      passwdIsValid = (ValidPasswd ==) <$> validity
  el "div" $ do
    dyn_ $ ffor passwdIsValid $ \isValid -> if (not isValid)
      then dynText $ explain <$> validity
      else do
        el "div" $ text "Repeat your password:"
        passwdRepeatBox <- passwdWidget def
        let passwdsAreEqual = (==) <$> value passwdRepeatBox <*> passwd
        el "div" $ do
          dynText $ ffor passwdsAreEqual $ \areEqual -> if areEqual
            then "Passwords are equal."
            else "Passwords are different."

passwdWidget baseConfig = do
  el "div" $ mdo
    let initialAttrs = 
          "type" =: "password" <> 
          "class" =: "password-input"
        modifyAttrsE = ffor (updated isVisibleDyn) $ \visible ->
          "type" =: Just (if visible then "text" else "password")
        passwordConfig = baseConfig
          & inputElementConfig_elementConfig . elementConfig_initialAttributes .~ initialAttrs
          & inputElementConfig_elementConfig . elementConfig_modifyAttributes .~ modifyAttrsE
    input <- inputElement passwordConfig

    toggleE <- button "Show/Hide"
    isVisibleDyn <- toggle False toggleE

    pure input
