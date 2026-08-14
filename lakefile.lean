import Lake
open Lake DSL

/-!
Standalone Lo Shu formalization for the natal date 24/12/1999.

Pinned to the released Mathlib / Lean pair already present on this machine
(`nng4` ships Mathlib `v4.23.0` with prebuilt oleans). Physlib is the wrong
home for numerology; this package depends only on Mathlib.
-/

package «loshu» where
  leanOptions := #[
    ⟨`pp.unicode.fun, true⟩
  ]

require mathlib from git
  "https://github.com/leanprover-community/mathlib4" @ "v4.23.0"

@[default_target]
lean_lib «LoShu» where
  roots := #[`LoShu, `Dob]
