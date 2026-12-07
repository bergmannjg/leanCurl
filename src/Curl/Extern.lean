module

public import Curl.CurlM
public import Curl.Errors

@[expose] public section

/-!
# Foreign functions

The handle types and the raw libcurl calls, each failing with the numeric libcurl result code.
`Curl.Easy` and `Curl.Multi` wrap them with `Curl.Error`. `curl_easy_setopt_long`, `curl_easy_setopt_string` and `curl_easy_setopt_strings` take the
numeric `CURLOPT_*` identifier, so a number, string or string-list option that `CurlOption` does
not name can still be set. Callbacks are limited to the header, write and read functions, each
with its own setter; no other callback or pointer option can be set.
-/

namespace Curl

/-- An easy handle: the state of one transfer. It is cleaned up when Lean drops the last
reference. A multi handle holds a reference to each easy handle added to it, until the handle
is removed or the multi handle is cleaned up. -/
opaque Handle : Type := Unit

/-- A multi handle: a set of easy handles driven together. It is cleaned up when Lean drops the
last reference, which detaches and releases the easy handles still added to it. -/
opaque HandleM : Type := Unit

/-- The kind of a message read from a multi handle. -/
inductive CurlMsgType
  /-- The transfer has ended. -/
  | Done

/-- Message from the individual transfers of multi handle. -/
structure CurlMsg where
  /-- the handle it concerns -/
  easy_handle : Handle
  /-- return code for transfer -/
  result : ErrorCode

namespace Extern

/-- `curl_version`: the version string of libcurl. -/
@[extern "lean_curl_version"]
opaque curl_version : EIO UInt32 String

/-- `curl_easy_init`: starts an easy session. -/
@[extern "lean_curl_easy_init"]
opaque curl_easy_init : EIO UInt32  Handle

/-- `curl_easy_perform`: runs the transfer and blocks until it ends. -/
@[extern "lean_curl_easy_perform"]
opaque curl_easy_perform (h : @& Handle) : EIO UInt32 Unit

/-- `curl_easy_setopt` for an option `opt` that takes a number. -/
@[extern "lean_curl_easy_setopt_long"]
opaque curl_easy_setopt_long (h : @& Handle) (opt: UInt32) (v: UInt64) : EIO UInt32 Unit

/-- `curl_easy_setopt` for an option `opt` that takes a string. -/
@[extern "lean_curl_easy_setopt_string"]
opaque curl_easy_setopt_string (h : @& Handle) (opt: UInt32) (str: String) : EIO UInt32  Unit

/-- `curl_easy_setopt` for an option `opt` that takes a list of strings, such as
`CURLOPT_HTTPHEADER`. -/
@[extern "lean_curl_easy_setopt_strings"]
opaque curl_easy_setopt_strings (h : @& Handle) (opt: UInt32) (strings: Array String) : EIO UInt32  Unit

/-- Sets `CURLOPT_HEADERFUNCTION`: `f` receives each header line and the `HEADERDATA` buffer. -/
@[extern "lean_curl_easy_setopt_headerfunction"]
opaque curl_easy_setopt_headerfunction (h : @& Handle) (f: IO.Ref IO.FS.Stream.Buffer -> ByteArray -> BaseIO Unit) : EIO UInt32  Unit

/-- Sets `CURLOPT_HEADERDATA`: the buffer handed to the header function. -/
@[extern "lean_curl_easy_setopt_headerdata"]
opaque curl_easy_setopt_headerdata (h : @& Handle) (r: IO.Ref IO.FS.Stream.Buffer) : EIO UInt32  Unit

/-- Sets `CURLOPT_WRITEFUNCTION`: `f` receives each chunk of the body and the `WRITEDATA` buffer. -/
@[extern "lean_curl_easy_setopt_writefunction"]
opaque curl_easy_setopt_writefunction (h : @& Handle) (f: IO.Ref IO.FS.Stream.Buffer -> ByteArray -> BaseIO Unit) : EIO UInt32  Unit

/-- Sets `CURLOPT_WRITEDATA`: the buffer handed to the write function. -/
@[extern "lean_curl_easy_setopt_writedata"]
opaque curl_easy_setopt_writedata (h : @& Handle) (r: IO.Ref IO.FS.Stream.Buffer) : EIO UInt32  Unit

/-- Sets `CURLOPT_READFUNCTION`: `f` returns at most the requested number of bytes to upload
from the `READDATA` buffer. -/
@[extern "lean_curl_easy_setopt_readfunction"]
opaque curl_easy_setopt_readfunction (h : @& Handle) (f: IO.Ref IO.FS.Stream.Buffer -> UInt32 -> BaseIO ByteArray) : EIO UInt32  Unit

/-- Sets `CURLOPT_READDATA`: the buffer handed to the read function. -/
@[extern "lean_curl_easy_setopt_readdata"]
opaque curl_easy_setopt_readdata (h : @& Handle) (r: IO.Ref IO.FS.Stream.Buffer) : EIO UInt32  Unit

/-- `curl_multi_init`: creates a multi handle. -/
@[extern "lean_curl_multi_init"]
opaque curl_multi_init : EIO UInt32  HandleM

/-- `curl_multi_add_handle`: adds an easy handle to a multi session, which keeps a reference to
it. A multi handle holds at most 1024 easy handles. -/
@[extern "lean_curl_multi_add_handle"]
opaque curl_multi_add_handle (hm : @& HandleM) (h : @& Handle) : EIO UInt32 Unit

/-- `curl_multi_remove_handle`: removes an easy handle from a multi session and releases the
reference the session kept. -/
@[extern "lean_curl_multi_remove_handle"]
opaque curl_multi_remove_handle (hm : @& HandleM) (h : @& Handle) : EIO UInt32 Unit

/-- `curl_multi_perform`: moves the available data; returns the number of running transfers. -/
@[extern "lean_curl_multi_perform"]
opaque curl_multi_perform (hm : @& HandleM) : EIO UInt32 Int

/-- `curl_multi_poll`: waits for activity on the transfers, at most `timeout` milliseconds. -/
@[extern "lean_curl_multi_poll"]
opaque curl_multi_poll (hm : @& HandleM) (timeout : Int) : EIO UInt32 Unit

/-- `curl_multi_info_read`: the pending messages about finished transfers. -/
@[extern "lean_curl_multi_info_read"]
opaque curl_multi_info_read (hm : @& HandleM) : EIO UInt32 $ Array CurlMsg

/-- Two easy handles are equal when they are the same libcurl session. -/
@[extern "lean_curl_handle_dec_eq"]
opaque  Handle.decEq (a b : @& Handle) : Decidable (Eq a b)

/-- Equality of easy handles is decided by `Handle.decEq`. -/
instance : DecidableEq Handle := Handle.decEq

/-- Two multi handles are equal when they are the same libcurl session. -/
@[extern "lean_curl_handlem_dec_eq"]
opaque  HandleM.decEq (a b : @& HandleM) : Decidable (Eq a b)

/-- Equality of multi handles is decided by `HandleM.decEq`. -/
instance : DecidableEq HandleM := HandleM.decEq

end Curl.Extern
