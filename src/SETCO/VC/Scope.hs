module SETCO.VC.Scope
  ( SetcoScope
  , emptyScope
  , mkScope
  , scopeFs
  , scopeGs
  , scopeRs
  , scopeUs
  , scopeFrame
  ) where

import SETCO.VC.Frame
import SETCO.VC.Kernel

data SetcoScope = SetcoScope [Byte] [Byte] [Byte] [Byte] SetcoFrame
  deriving (Eq, Show)

emptyScope :: SetcoScope
emptyScope = SetcoScope [] [] [] [] nullFrame

mkScope :: [Byte] -> [Byte] -> [Byte] -> [Byte] -> SetcoScope
mkScope fs gs rs us =
  SetcoScope fs gs rs us
    (SetcoFrame
      (scopeWord fs) (scopeWord gs) (scopeWord rs) (scopeWord us)
      null16 null16 null16 null16
      null32 null32 null32 null32)

scopeFs :: SetcoScope -> [Byte]
scopeFs (SetcoScope fs _ _ _ _) = fs

scopeGs :: SetcoScope -> [Byte]
scopeGs (SetcoScope _ gs _ _ _) = gs

scopeRs :: SetcoScope -> [Byte]
scopeRs (SetcoScope _ _ rs _ _) = rs

scopeUs :: SetcoScope -> [Byte]
scopeUs (SetcoScope _ _ _ us _) = us

scopeFrame :: SetcoScope -> SetcoFrame
scopeFrame (SetcoScope _ _ _ _ frame) = frame

scopeWord :: [Byte] -> Word16
scopeWord (a:b:_) = W16 a b
scopeWord (a:_) = W16 a nullByte
scopeWord [] = null16

