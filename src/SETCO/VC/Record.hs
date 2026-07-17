module SETCO.VC.Record
  ( RecordId(..)
  , CarrierRef(..)
  , VCRecord(..)
  , recordVC
  ) where

import SETCO.VC.Blackboard
import SETCO.VC.Classification
import SETCO.VC.Kernel
import SETCO.VC.Orientation
import SETCO.VC.Scope

newtype RecordId = RecordId String
  deriving (Eq, Show)

newtype CarrierRef = CarrierRef String
  deriving (Eq, Show)

data VCRecord = VCRecord
  { vcParent :: Maybe RecordId
  , vcScope :: SetcoScope
  , vcCarrier :: CarrierRef
  , vcWitness :: Bitboard
  , vcTransition :: BitBlip
  , vcBlackboard :: BlackboardState
  , vcOrientation :: Orientation8 Word16
  , vcClassification :: Classification
  , vcStatus :: VersionStatus
  , vcProjection :: Maybe ProjectionWitness
  , vcAuthorityRef :: AuthorityReference
  } deriving (Eq, Show)

recordVC ::
  Maybe RecordId ->
  SetcoScope ->
  CarrierRef ->
  Bitboard ->
  BitBlip ->
  BlackboardState ->
  Orientation8 Word16 ->
  Classification ->
  VersionStatus ->
  Maybe ProjectionWitness ->
  AuthorityReference ->
  VCRecord
recordVC =
  VCRecord

