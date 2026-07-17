# SETCO-VC Specification

Version: `0.2.0`

Status: `draft`

## 1. Native Frame

The native carrier is `SetcoFrame`:

```haskell
data SetcoFrame = SetcoFrame
  Word16 Word16 Word16 Word16
  Word16 Word16 Word16 Word16
  Word32 Word32 Word32 Word32
```

Logical width:

```text
8 * 16 + 4 * 32 = 256 logical binary positions
```

This is a logical width, not a claim about Haskell heap representation.

## 2. Orientation View

The first eight `Word16` fields encode the native SETCO orientation:

```text
relW16a / frameQ      = Q
relW16b / frameSigma  = Sigma
relW16c / frameL      = L
relW16d / frameR      = R
relW16e / frameDelta  = delta
relW16f / frameS      = s
relW16g / frameT      = t
relW16h / frameReturn = r
```

The four `Word32` fields remain reserved by the orientation view and are explicitly preserved by the orientation codec.

## 3. Typed Views

`SetcoFrame` is an untyped carrier.

SETCO semantics are assigned by typed views:

```text
Orientation8
SetcoScope
BlackboardState
ProjectionWitness
VCRecord
```

A frame does not become a scope, orientation, projection, or authority reference by itself.

It must be decoded through a typed view.

The orientation codec accepts the four extension fields explicitly so it can prove preservation rather than silently assigning them a default value.

## 4. Version Status

SETCO-VC uses classification and promotion statuses:

```text
Draft
Candidate
Classified
UnderReview
PromotionReady
Lowered target
Projected
Rejected
Superseded
```

There is no `Validated` or `Accepted` status in SETCO-VC.

Validation, acceptance, receipts, and runtime effects are external authority references.

## 5. Record

A `VCRecord` contains:

```text
parent record
scope
carrier
witness
transition
blackboard state
orientation
classification
status
projection witness
authority reference
```

The transition and orientation delta remain distinct.

The tuple's delta is a coordinate.

The `BitBlip` transition is the actual staged movement.

## 6. Non-Goals

This pass does not implement:

```text
parser
serializer
diff engine
merge algorithm
receipt ring
cryptographic hash
network sync
Coq proof
AAL interpreter
runtime projection
JSON Canvas projection
gossip transport
```
