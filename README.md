# SETCO-VC

SETCO-VC develops the native SETCO versioned blackboard model.

It versions classification, scoped transitions, typed views, blackboard staging, projection witnesses, and external authority references.

It does not own proof authority, runtime authority, reconciliation authority, receipt authority, or OMI object authority.

## Native SETCO Direction

The surrounding SETCO repositories are temporary development surfaces:

```text
setco-vc       native versioned blackboard model
setco-lisp     native declaration language
setco-runtime  native deterministic execution model
setco-aal      native assembly-algebra and proof/interpreter model
```

The final direction is one flattened native SETCO implementation.

```text
Modular during discovery.
Native during implementation.
Flattened at reconciliation.
```

Older OMI, Omnicron, AAL, Canvas, Lisp, runtime, and VC projects are source lineage. Their useful ideas may be reconstructed inside SETCO, but they are not production dependencies.

## Core Boundary

```text
SETCO classifies.
SETCO-VC records staged transitions.
Projection is not validation.
Lowering is not receipt.
Authority references are external.
```

## Native Frame

SETCO-VC uses a native `SetcoFrame`:

```text
8 Word16 positions
4 Word32 extension positions
```

This is a 256-position logical binary carrier:

```text
8 * 16 + 4 * 32 = 256
```

This does not claim Haskell runtime memory layout is 256 bits.

The first eight positions are frozen as the native SETCO orientation:

```text
Q, Sigma, L, R, delta, s, t, r
```

The four `Word32` positions are reserved until identity, ancestry, carrier, and extension semantics are separately specified.

## Typed-View Rule

`SetcoFrame` is an untyped logical carrier.

Meaning is assigned by typed views:

```text
Orientation8
SetcoScope
BlackboardState
ProjectionWitness
VCRecord
```

A frame does not acquire the authority or semantics of a view unless it is decoded through that view's explicit constructor or codec.

## Build

```sh
cabal build all
cabal test all
```

