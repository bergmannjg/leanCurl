module

public import Curl.Options
public import Curl.Extern
public import Curl.CurlM

public section

open Lean

/-!
# The multi interface

Several easy handles driven together from one thread: add them to a multi handle, call
`curl_multi_perform` and `curl_multi_poll` until no transfer is running, read the outcome of
each with `curl_multi_info_read`, then take each one out with `curl_multi_remove_handle`.

An easy handle that was added to a multi handle is never cleaned up: adding it keeps a
reference that neither `curl_multi_remove_handle` nor freeing the multi handle gives back. See <https://curl.se/libcurl/c/libcurl-multi.html>.
-/

namespace Curl

private def toInitMError (act : EIO UInt32 α) : EIO Curl.Error α :=
  fun s => match act s with
  | EST.Out.error e s => EST.Out.error (Curl.Error.initM e) s
  | EST.Out.ok v s => EST.Out.ok v s

private def toPerformMError (act : EIO UInt32 α) : EIO Curl.Error α :=
  fun s => match act s with
  | EST.Out.error e s => EST.Out.error (Curl.Error.performM e) s
  | EST.Out.ok v s => EST.Out.ok v s

/-- Create a multi handle. -/
def curl_multi_init : CurlIO HandleM :=
  toInitMError Extern.curl_multi_init

/-- Adds an easy handle to a multi session, which keeps a reference to it. A multi handle holds
at most 1024 easy handles. -/
def curl_multi_add_handle (curlm: Curl.HandleM) (curl: Curl.Handle) : CurlIO Unit :=
  toInitMError (Extern.curl_multi_add_handle curlm curl)

/-- Removes an easy handle from a multi session. The reference `curl_multi_add_handle` took is
not given back. -/
def curl_multi_remove_handle (curlm: Curl.HandleM) (curl: Curl.Handle) : CurlIO Unit :=
  toInitMError (Extern.curl_multi_remove_handle curlm curl)

/-- Reads and writes the data available on each easy handle, without blocking. Returns the
number of transfers still running. -/
def curl_multi_perform (curlm: Curl.HandleM) : CurlIO Int :=
  toPerformMError (Extern.curl_multi_perform curlm)

/-- Waits until one of the transfers has data to move or `timeout` milliseconds have passed. -/
def curl_multi_poll (curlm: Curl.HandleM) (timeout : Int) : CurlIO Unit :=
  toPerformMError (Extern.curl_multi_poll curlm timeout)

/-- The messages about finished transfers that are waiting on the multi handle; each names the
easy handle and its result code. -/
def curl_multi_info_read (curlm: Curl.HandleM) : CurlIO $ Array CurlMsg :=
  toPerformMError (Extern.curl_multi_info_read curlm)
