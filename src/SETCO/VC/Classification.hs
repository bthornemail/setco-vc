module SETCO.VC.Classification
  ( Classification(..)
  , LoweringTarget(..)
  , VersionStatus(..)
  , ProjectionWitness(..)
  , AuthorityReference(..)
  , isTerminalStatus
  , isForwardPromotionStatus
  ) where

import SETCO.VC.Frame

newtype Classification = Classification String
  deriving (Eq, Show)

data LoweringTarget
  = SetcoNotationTarget
  | SetcoLispTarget
  | SetcoPortTarget
  | ExternalAdapterTarget String
  deriving (Eq, Show)

data VersionStatus
  = Draft
  | Candidate
  | Classified
  | UnderReview
  | PromotionReady
  | Lowered LoweringTarget
  | Projected
  | Rejected
  | Superseded
  deriving (Eq, Show)

newtype ProjectionWitness = ProjectionWitness SetcoFrame
  deriving (Eq, Show)

data AuthorityReference
  = NoAuthorityReference
  | ProofReference String
  | ReceiptReference String
  | RuntimeReference String
  deriving (Eq, Show)

isTerminalStatus :: VersionStatus -> Bool
isTerminalStatus status =
  case status of
    Rejected -> True
    Superseded -> True
    _ -> False

isForwardPromotionStatus :: VersionStatus -> Bool
isForwardPromotionStatus status =
  case status of
    PromotionReady -> True
    Lowered _ -> True
    Projected -> True
    _ -> False

