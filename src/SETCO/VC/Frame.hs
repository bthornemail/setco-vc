module SETCO.VC.Frame
  ( SetcoFrame(..)
  , nullFrame
  , setcoFrameLogicalWidth
  , frameQ
  , frameSigma
  , frameL
  , frameR
  , frameDelta
  , frameS
  , frameT
  , frameReturn
  , frameExtA
  , frameExtB
  , frameExtC
  , frameExtD
  , setFrameQ
  , setFrameSigma
  , setFrameL
  , setFrameR
  , setFrameDelta
  , setFrameS
  , setFrameT
  , setFrameReturn
  ) where

import SETCO.VC.Kernel

data SetcoFrame = SetcoFrame
  Word16 Word16 Word16 Word16
  Word16 Word16 Word16 Word16
  Word32 Word32 Word32 Word32
  deriving (Eq, Show)

nullFrame :: SetcoFrame
nullFrame =
  SetcoFrame
    null16 null16 null16 null16
    null16 null16 null16 null16
    null32 null32 null32 null32

setcoFrameLogicalWidth :: Int
setcoFrameLogicalWidth =
  (8 * word16Width) + (4 * word32Width)

frameQ :: SetcoFrame -> Word16
frameQ (SetcoFrame q _ _ _ _ _ _ _ _ _ _ _) = q

frameSigma :: SetcoFrame -> Word16
frameSigma (SetcoFrame _ sigma _ _ _ _ _ _ _ _ _ _) = sigma

frameL :: SetcoFrame -> Word16
frameL (SetcoFrame _ _ l _ _ _ _ _ _ _ _ _) = l

frameR :: SetcoFrame -> Word16
frameR (SetcoFrame _ _ _ r _ _ _ _ _ _ _ _) = r

frameDelta :: SetcoFrame -> Word16
frameDelta (SetcoFrame _ _ _ _ delta _ _ _ _ _ _ _) = delta

frameS :: SetcoFrame -> Word16
frameS (SetcoFrame _ _ _ _ _ s _ _ _ _ _ _) = s

frameT :: SetcoFrame -> Word16
frameT (SetcoFrame _ _ _ _ _ _ t _ _ _ _ _) = t

frameReturn :: SetcoFrame -> Word16
frameReturn (SetcoFrame _ _ _ _ _ _ _ ret _ _ _ _) = ret

frameExtA :: SetcoFrame -> Word32
frameExtA (SetcoFrame _ _ _ _ _ _ _ _ ext _ _ _) = ext

frameExtB :: SetcoFrame -> Word32
frameExtB (SetcoFrame _ _ _ _ _ _ _ _ _ ext _ _) = ext

frameExtC :: SetcoFrame -> Word32
frameExtC (SetcoFrame _ _ _ _ _ _ _ _ _ _ ext _) = ext

frameExtD :: SetcoFrame -> Word32
frameExtD (SetcoFrame _ _ _ _ _ _ _ _ _ _ _ ext) = ext

setFrameQ :: SetcoFrame -> Word16 -> SetcoFrame
setFrameQ (SetcoFrame _ b c d e f g h i j k l) a =
  SetcoFrame a b c d e f g h i j k l

setFrameSigma :: SetcoFrame -> Word16 -> SetcoFrame
setFrameSigma (SetcoFrame a _ c d e f g h i j k l) b =
  SetcoFrame a b c d e f g h i j k l

setFrameL :: SetcoFrame -> Word16 -> SetcoFrame
setFrameL (SetcoFrame a b _ d e f g h i j k l) c =
  SetcoFrame a b c d e f g h i j k l

setFrameR :: SetcoFrame -> Word16 -> SetcoFrame
setFrameR (SetcoFrame a b c _ e f g h i j k l) d =
  SetcoFrame a b c d e f g h i j k l

setFrameDelta :: SetcoFrame -> Word16 -> SetcoFrame
setFrameDelta (SetcoFrame a b c d _ f g h i j k l) e =
  SetcoFrame a b c d e f g h i j k l

setFrameS :: SetcoFrame -> Word16 -> SetcoFrame
setFrameS (SetcoFrame a b c d e _ g h i j k l) f =
  SetcoFrame a b c d e f g h i j k l

setFrameT :: SetcoFrame -> Word16 -> SetcoFrame
setFrameT (SetcoFrame a b c d e f _ h i j k l) g =
  SetcoFrame a b c d e f g h i j k l

setFrameReturn :: SetcoFrame -> Word16 -> SetcoFrame
setFrameReturn (SetcoFrame a b c d e f g _ i j k l) h =
  SetcoFrame a b c d e f g h i j k l

