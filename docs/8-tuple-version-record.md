# 8-Tuple Version Record

SETCO-VC uses the 8-tuple as the native orientation view over `SetcoFrame`.

## Frozen Mapping

```text
frameQ      = Q
frameSigma  = Sigma
frameL      = L
frameR      = R
frameDelta  = delta
frameS      = s
frameT      = t
frameReturn = r
```

This mapping is the canonical center of the first kernel.

## Carrier And View

```text
SetcoFrame
  untyped 256-position logical carrier

Orientation8
  typed semantic view over the first eight Word16 positions
```

The four `Word32` positions are reserved by the orientation view.

The orientation codec receives them explicitly and preserves them:

```text
encodeOrientation8 orientation (extA, extB, extC, extD)
```

This makes extension preservation visible instead of silently filling the extension positions with default values.

## Boundary

Orientation is classification.

Orientation is not validation.

Projection is not validation.

Lowering is not receipt.

Authority references remain external.
