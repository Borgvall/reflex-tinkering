{-# LANGUAGE OverloadedStrings #-}

import Reflex.Dom
import Data.Default (def)

main :: IO ()
main = mainWidget $ do
  tweetBox <- textAreaElement def
  el "div" $ do
    el "strong" $ text "Preview: "
    dynText $ value tweetBox
