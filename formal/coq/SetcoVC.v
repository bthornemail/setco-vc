Inductive Bit : Type :=
| O : Bit
| I : Bit.

Record Word16 : Type := mkWord16
  { w16_00 : Bit; w16_01 : Bit; w16_02 : Bit; w16_03 : Bit
  ; w16_04 : Bit; w16_05 : Bit; w16_06 : Bit; w16_07 : Bit
  ; w16_08 : Bit; w16_09 : Bit; w16_10 : Bit; w16_11 : Bit
  ; w16_12 : Bit; w16_13 : Bit; w16_14 : Bit; w16_15 : Bit
  }.

Record Word32 : Type := mkWord32
  { word32_hi : Word16
  ; word32_lo : Word16
  }.

Record SetcoFrame : Type := mkSetcoFrame
  { frame_q : Word16
  ; frame_sigma : Word16
  ; frame_left : Word16
  ; frame_right : Word16
  ; frame_delta : Word16
  ; frame_start : Word16
  ; frame_target : Word16
  ; frame_return : Word16
  ; frame_ext_a : Word32
  ; frame_ext_b : Word32
  ; frame_ext_c : Word32
  ; frame_ext_d : Word32
  }.

Record Orientation8 : Type := mkOrientation8
  { orientation_q : Word16
  ; orientation_sigma : Word16
  ; orientation_left : Word16
  ; orientation_right : Word16
  ; orientation_delta : Word16
  ; orientation_start : Word16
  ; orientation_target : Word16
  ; orientation_return : Word16
  }.

Definition encodeOrientation8
  (orientation : Orientation8)
  (extensions : Word32 * Word32 * Word32 * Word32)
  : SetcoFrame :=
  let '(ext_a, ext_b, ext_c, ext_d) := extensions in
  mkSetcoFrame
    (orientation_q orientation)
    (orientation_sigma orientation)
    (orientation_left orientation)
    (orientation_right orientation)
    (orientation_delta orientation)
    (orientation_start orientation)
    (orientation_target orientation)
    (orientation_return orientation)
    ext_a ext_b ext_c ext_d.

Definition decodeOrientation8
  (frame : SetcoFrame)
  : Orientation8 :=
  mkOrientation8
    (frame_q frame)
    (frame_sigma frame)
    (frame_left frame)
    (frame_right frame)
    (frame_delta frame)
    (frame_start frame)
    (frame_target frame)
    (frame_return frame).

Theorem decode_encode_orientation :
  forall orientation extensions,
    decodeOrientation8
      (encodeOrientation8 orientation extensions)
    = orientation.
Proof.
  intros orientation extensions.
  destruct orientation.
  destruct extensions as [[[a b] c] d].
  reflexivity.
Qed.

Theorem encode_preserves_extensions :
  forall orientation a b c d,
    let frame :=
      encodeOrientation8 orientation (a, b, c, d)
    in
      frame_ext_a frame = a /\
      frame_ext_b frame = b /\
      frame_ext_c frame = c /\
      frame_ext_d frame = d.
Proof.
  intros orientation a b c d.
  simpl.
  repeat split; reflexivity.
Qed.

Theorem orientation_coordinate_order :
  forall orientation extensions,
    let frame :=
      encodeOrientation8 orientation extensions
    in
      frame_q frame = orientation_q orientation /\
      frame_sigma frame = orientation_sigma orientation /\
      frame_left frame = orientation_left orientation /\
      frame_right frame = orientation_right orientation /\
      frame_delta frame = orientation_delta orientation /\
      frame_start frame = orientation_start orientation /\
      frame_target frame = orientation_target orientation /\
      frame_return frame = orientation_return orientation.
Proof.
  intros orientation extensions.
  destruct extensions as [[[a b] c] d].
  simpl.
  repeat split; reflexivity.
Qed.

Inductive VersionStatus : Type :=
| Draft : VersionStatus
| Candidate : VersionStatus
| Classified : VersionStatus
| UnderReview : VersionStatus
| PromotionReady : VersionStatus
| Lowered : VersionStatus
| Projected : VersionStatus
| Rejected : VersionStatus
| Superseded : VersionStatus.

Inductive AuthorityReference : Type :=
| NoAuthorityReference : AuthorityReference
| ProofReference : AuthorityReference
| ReceiptReference : AuthorityReference
| RuntimeReference : AuthorityReference.

Definition statusAuthority
  (_ : VersionStatus)
  : AuthorityReference :=
  NoAuthorityReference.

Theorem status_has_no_intrinsic_authority :
  forall status,
    statusAuthority status = NoAuthorityReference.
Proof.
  intro status.
  destruct status; reflexivity.
Qed.

Record ProjectionWitness : Type := mkProjectionWitness
  { projected_frame : SetcoFrame
  }.

Definition projectionAuthority
  (_ : ProjectionWitness)
  : AuthorityReference :=
  NoAuthorityReference.

Theorem projection_is_not_authority :
  forall witness,
    projectionAuthority witness = NoAuthorityReference.
Proof.
  intro witness.
  destruct witness.
  reflexivity.
Qed.

