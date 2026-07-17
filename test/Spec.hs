module Main where

import SETCO.VC.Blackboard
import SETCO.VC.Classification
import SETCO.VC.Frame
import SETCO.VC.Kernel
import SETCO.VC.Orientation
import SETCO.VC.Record
import SETCO.VC.Scope

data TestCase = TestCase String (IO ())

assert :: String -> Bool -> IO ()
assert label condition =
  if condition
    then pure ()
    else error ("assertion failed: " ++ label)

runTest :: TestCase -> IO ()
runTest (TestCase name action) = do
  action
  putStrLn ("PASS " ++ name)

bitA :: Byte
bitA = B (N O O O O) (N O O O I)

bitB :: Byte
bitB = B (N O O O O) (N O O I O)

w16 :: Int -> Word16
w16 n =
  W16 (byteFromSmall n) (byteFromSmall (n + 1))

w32 :: Int -> Word32
w32 n =
  W32 (w16 n) (w16 (n + 2))

byteFromSmall :: Int -> Byte
byteFromSmall n =
  B (N O O O O)
    (N (bit 3) (bit 2) (bit 1) (bit 0))
  where
    bit shift =
      if ((n `div` pow2 shift) `mod` 2) == 0 then O else I

pow2 :: Int -> Int
pow2 0 = 1
pow2 n = 2 * pow2 (n - 1)

sampleOrientation :: Orientation8 Word16
sampleOrientation =
  Orientation8
    { orientationQ = w16 1
    , orientationSigma = w16 2
    , orientationL = w16 3
    , orientationR = w16 4
    , orientationDelta = w16 5
    , orientationStart = w16 6
    , orientationTarget = w16 7
    , orientationReturn = w16 8
    }

sampleExtensions :: (Word32, Word32, Word32, Word32)
sampleExtensions =
  (w32 20, w32 30, w32 40, w32 50)

sampleFrame :: SetcoFrame
sampleFrame =
  encodeOrientation8 sampleOrientation sampleExtensions

sampleScope :: SetcoScope
sampleScope =
  mkScope [bitA] [bitB] [bitA, bitB] []

sampleBitboard :: Bitboard
sampleBitboard =
  mkBitboard sampleFrame [nullFrame]

sampleBitBlip :: BitBlip
sampleBitBlip =
  mkBitBlip nullFrame sampleFrame (setFrameDelta nullFrame (w16 9))

sampleBlackboard :: BlackboardState
sampleBlackboard =
  BlackboardState sampleBitboard sampleBitBlip sampleFrame

sampleRecord :: VersionStatus -> Classification -> AuthorityReference -> VCRecord
sampleRecord status classification authority =
  recordVC
    (Just (RecordId "root-record"))
    sampleScope
    (CarrierRef "markdown")
    sampleBitboard
    sampleBitBlip
    sampleBlackboard
    sampleOrientation
    classification
    status
    Nothing
    authority

orientationRoundTrip :: IO ()
orientationRoundTrip =
  assert "decode(encode orientation) preserves orientation" $
    decodeOrientation8 (encodeOrientation8 sampleOrientation sampleExtensions) == sampleOrientation

orientationOrder :: IO ()
orientationOrder =
  assert "orientation tuple order preserved" $
    orientationTuple sampleOrientation ==
      ( w16 1, w16 2, w16 3, w16 4
      , w16 5, w16 6, w16 7, w16 8
      )

reservedExtensionPreservation :: IO ()
reservedExtensionPreservation =
  assert "orientation codec preserves explicit extensions" $
    (frameExtA sampleFrame, frameExtB sampleFrame, frameExtC sampleFrame, frameExtD sampleFrame) ==
      sampleExtensions

scopeOrder :: IO ()
scopeOrder =
  assert "scope preserves fs/gs/rs/us order" $
    (scopeFs sampleScope, scopeGs sampleScope, scopeRs sampleScope, scopeUs sampleScope) ==
      ([bitA], [bitB], [bitA, bitB], [])

candidateHasNoAuthority :: IO ()
candidateHasNoAuthority =
  assert "candidate record carries no authority by default" $
    vcAuthorityRef (sampleRecord Candidate (Classification "candidate") NoAuthorityReference) ==
      NoAuthorityReference

rejectedHistoryPreserved :: IO ()
rejectedHistoryPreserved =
  let rejected = sampleRecord Rejected (Classification "rejected") NoAuthorityReference
  in assert "rejected record remains constructible with orientation" $
       isTerminalStatus (vcStatus rejected) && vcOrientation rejected == sampleOrientation

supersededAncestryPreserved :: IO ()
supersededAncestryPreserved =
  let superseded = sampleRecord Superseded (Classification "old") NoAuthorityReference
  in assert "superseded record keeps ancestry and carrier" $
       vcParent superseded == Just (RecordId "root-record") &&
       vcCarrier superseded == CarrierRef "markdown"

classificationNonMutation :: IO ()
classificationNonMutation =
  let classified = sampleRecord Classified (Classification "a") (ProofReference "proof-ref")
      reclassified = classified { vcClassification = Classification "b" }
  in assert "classification changes do not mutate carrier, ancestry, or orientation" $
       vcCarrier classified == vcCarrier reclassified &&
       vcParent classified == vcParent reclassified &&
       vcOrientation classified == vcOrientation reclassified

forkCommonAncestry :: IO ()
forkCommonAncestry =
  let root = sampleRecord Classified (Classification "root") NoAuthorityReference
      forkA = root { vcClassification = Classification "fork-a" }
      forkB = root { vcClassification = Classification "fork-b" }
  in assert "forked records may share ancestry and diverge" $
       vcParent forkA == vcParent forkB && vcClassification forkA /= vcClassification forkB

projectionIsNotAuthority :: IO ()
projectionIsNotAuthority =
  let projected =
        (sampleRecord Projected (Classification "projection") NoAuthorityReference)
          { vcProjection = Just (ProjectionWitness sampleFrame) }
  in assert "projection witness does not create authority" $
       vcProjection projected == Just (ProjectionWitness sampleFrame) &&
       vcAuthorityRef projected == NoAuthorityReference

logicalWidth :: IO ()
logicalWidth =
  assert "setco frame has 256 logical binary positions" $
    setcoFrameLogicalWidth == 256

loweringTargetExplicit :: IO ()
loweringTargetExplicit =
  assert "lowered carries explicit target" $
    isForwardPromotionStatus (Lowered SetcoLispTarget)

blackboardPreservesStagedRelation :: IO ()
blackboardPreservesStagedRelation =
  assert "blackboard preserves staged relation and transition remains distinct from orientation delta" $
    blackboardRelation sampleBlackboard == sampleFrame &&
    bitBlipTransition sampleBitBlip /= setFrameDelta nullFrame (orientationDelta sampleOrientation)

tests :: [TestCase]
tests =
  [ TestCase "logical-width" logicalWidth
  , TestCase "orientation-round-trip" orientationRoundTrip
  , TestCase "orientation-order" orientationOrder
  , TestCase "reserved-extension-preservation" reservedExtensionPreservation
  , TestCase "scope-order" scopeOrder
  , TestCase "candidate-has-no-authority" candidateHasNoAuthority
  , TestCase "rejected-history-preserved" rejectedHistoryPreserved
  , TestCase "superseded-ancestry-preserved" supersededAncestryPreserved
  , TestCase "classification-non-mutation" classificationNonMutation
  , TestCase "fork-common-ancestry" forkCommonAncestry
  , TestCase "projection-is-not-authority" projectionIsNotAuthority
  , TestCase "lowering-target-explicit" loweringTargetExplicit
  , TestCase "blackboard-preserves-staged-relation" blackboardPreservesStagedRelation
  ]

main :: IO ()
main = do
  mapM_ runTest tests
  putStrLn "setco-vc tests passed"

