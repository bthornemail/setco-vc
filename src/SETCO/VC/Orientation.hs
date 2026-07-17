module SETCO.VC.Orientation
  ( Orientation8(..)
  , orientationTuple
  , encodeOrientation8
  , decodeOrientation8
  ) where

import SETCO.VC.Frame
import SETCO.VC.Kernel

data Orientation8 a = Orientation8
  { orientationQ :: a
  , orientationSigma :: a
  , orientationL :: a
  , orientationR :: a
  , orientationDelta :: a
  , orientationStart :: a
  , orientationTarget :: a
  , orientationReturn :: a
  } deriving (Eq, Show)

orientationTuple :: Orientation8 a -> (a, a, a, a, a, a, a, a)
orientationTuple orientation =
  ( orientationQ orientation
  , orientationSigma orientation
  , orientationL orientation
  , orientationR orientation
  , orientationDelta orientation
  , orientationStart orientation
  , orientationTarget orientation
  , orientationReturn orientation
  )

encodeOrientation8 :: Orientation8 Word16 -> (Word32, Word32, Word32, Word32) -> SetcoFrame
encodeOrientation8 orientation (extA, extB, extC, extD) =
  SetcoFrame
    (orientationQ orientation)
    (orientationSigma orientation)
    (orientationL orientation)
    (orientationR orientation)
    (orientationDelta orientation)
    (orientationStart orientation)
    (orientationTarget orientation)
    (orientationReturn orientation)
    extA extB extC extD

decodeOrientation8 :: SetcoFrame -> Orientation8 Word16
decodeOrientation8 frame =
  Orientation8
    { orientationQ = frameQ frame
    , orientationSigma = frameSigma frame
    , orientationL = frameL frame
    , orientationR = frameR frame
    , orientationDelta = frameDelta frame
    , orientationStart = frameS frame
    , orientationTarget = frameT frame
    , orientationReturn = frameReturn frame
    }
