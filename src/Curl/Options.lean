module

public import Curl.CurlM

@[expose] public section

/-!
# Transfer options

The subset of libcurl easy options this library sets by name. An option outside this subset can
be set by its numeric identifier only when its value is a number, a string or a list of strings
(`Curl.Extern.curl_easy_setopt_long`, `curl_easy_setopt_string`, `curl_easy_setopt_strings`).
The header, write and read callbacks are the only callbacks; any other callback or pointer
option, such as `CURLOPT_XFERINFOFUNCTION`, cannot be set.
-/

namespace Curl

open Lean

/-- An option of an easy handle with its value, named after the `CURLOPT_*` constant it sets. See
<https://curl.se/libcurl/c/curl_easy_setopt.html>. -/
inductive CurlOption  where
  /-- The full URL to get/put -/
  | URL : String → CurlOption
  /-- user:password;options" to use when fetching. -/
  | USERPWD : String → CurlOption
  /-- Set the User-Agent string (examined by some CGIs) -/
  | USERAGENT : String → CurlOption
  /-- Set the referrer page (needed by some CGIs) -/
  | REFERER : String → CurlOption
  /-- POST static input fields. -/
  | COPYPOSTFIELDS : String → CurlOption
  /-- This points to a linked list of headers. -/
  | HTTPHEADER : Array String → CurlOption
  /-- The HeaderFunction writes data to this Buffer.
      Without this option data is written to stdout -/
  | HEADERDATA : IO.Ref IO.FS.Stream.Buffer → CurlOption
  /-- Function that will be called to write data to the Buffer. -/
  | HEADERFUNCTION : (IO.Ref IO.FS.Stream.Buffer -> ByteArray -> BaseIO Unit) → CurlOption
  /-- The WriteFunction writes data to this Buffer.
      Without this option data is written to stdout -/
  | WRITEDATA : IO.Ref IO.FS.Stream.Buffer → CurlOption
  /-- Function that will be called to write data to the Buffer. -/
  | WRITEFUNCTION : (IO.Ref IO.FS.Stream.Buffer -> ByteArray -> BaseIO Unit) → CurlOption
  /-- The ReadFunction reads data from this Buffer. -/
  | READDATA : IO.Ref IO.FS.Stream.Buffer → CurlOption
  /-- Function that will be called to read data from the Buffer. -/
  | READFUNCTION : (IO.Ref IO.FS.Stream.Buffer -> UInt32 -> BaseIO ByteArray) → CurlOption
  /-- Custom request, for customizing the get command like HTTP: DELETE, TRACE and others. -/
  | CUSTOMREQUEST : String → CurlOption
  /-- talk a lot -/
  | VERBOSE : UInt64 → CurlOption
  /-- use HEAD to get http document -/
  | NOBODY : UInt64 → CurlOption
  /-- this is an upload -/
  | UPLOAD : UInt64 → CurlOption
  /-- bare names when listing directories -/
  | DIRLISTONLY : UInt64 → CurlOption
  /-- follow HTTP 3xx redirects -/
  | FOLLOWLOCATION : UInt64 → CurlOption
  /-- Set if we should verify the peer in ssl handshake, set 1 to verify. -/
  | SSL_VERIFYPEER : UInt64 → CurlOption
  /-- The CApath or CAfile used to validate the peer certificate, this option is used only if SSL_VERIFYPEER is true. -/
  | CAINFO : String → CurlOption
  /-- Maximum number of http redirects to follow -/
  | MAXREDIRS : UInt64 → CurlOption
  /-- "name" to use when fetching.  -/
  | USERNAME : String -> CurlOption
  /-- "pwd" to use when fetching.  -/
  | PASSWORD : String -> CurlOption
  /-- set the SSH knownhost file name to use -/
  | SSH_KNOWNHOSTS : String -> CurlOption
