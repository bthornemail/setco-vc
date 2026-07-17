module SETCO.VC.Blackboard
  ( Bitboard
  , BitBlip
  , BlackboardState(..)
  , mkBitboard
  , mkBitBlip
  , bitboardRoot
  , bitboardVertices
  , bitBlipSource
  , bitBlipTarget
  , bitBlipTransition
  , blackboardRelation
  ) where

import SETCO.VC.Frame

data Bitboard = Bitboard SetcoFrame [SetcoFrame]
  deriving (Eq, Show)

data BitBlip = BitBlip SetcoFrame SetcoFrame SetcoFrame
  deriving (Eq, Show)

data BlackboardState
  = BlackboardState Bitboard BitBlip SetcoFrame
  | BlackboardDiagnostic SetcoFrame
  deriving (Eq, Show)

mkBitboard :: SetcoFrame -> [SetcoFrame] -> Bitboard
mkBitboard = Bitboard

mkBitBlip :: SetcoFrame -> SetcoFrame -> SetcoFrame -> BitBlip
mkBitBlip = BitBlip

bitboardRoot :: Bitboard -> SetcoFrame
bitboardRoot (Bitboard root _) = root

bitboardVertices :: Bitboard -> [SetcoFrame]
bitboardVertices (Bitboard _ vertices) = vertices

bitBlipSource :: BitBlip -> SetcoFrame
bitBlipSource (BitBlip source _ _) = source

bitBlipTarget :: BitBlip -> SetcoFrame
bitBlipTarget (BitBlip _ target _) = target

bitBlipTransition :: BitBlip -> SetcoFrame
bitBlipTransition (BitBlip _ _ transition) = transition

blackboardRelation :: BlackboardState -> SetcoFrame
blackboardRelation (BlackboardState _ _ relation) = relation
blackboardRelation (BlackboardDiagnostic relation) = relation

