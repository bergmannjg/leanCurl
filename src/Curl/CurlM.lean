module

public import Curl.Errors

@[expose] public section

/-!
# The monad of libcurl calls

`CurlIO` is `IO` with `Curl.Error` as its only exception; it lifts into `IO`.
-/

namespace Curl

/-- An `IO` action that can fail only with a `Curl.Error`. -/
abbrev CurlIO : Type → Type := EIO Curl.Error

/-- A `Curl.Error` as an `IO.userError` carrying its message. -/
def toError (e : Curl.Error) : IO.Error := .userError s!"{e}"

/-- Runs a `CurlIO` action in `IO`; a `Curl.Error` becomes an `IO.userError`. -/
instance : MonadLift CurlIO IO := ⟨EIO.toIO toError⟩
