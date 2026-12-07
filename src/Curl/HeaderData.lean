module

@[expose] public section

/-!
# Response headers

`getHeaderData` parses the raw header text collected through `CurlOption.HEADERDATA` into one
`HeaderData` per HTTP response.
-/

namespace Curl

open Lean

/-- The status line and header fields of one HTTP response. -/
structure HeaderData where
  /-- The protocol version of the status line, for example `HTTP/1.1`. -/
  version : String
  /-- The status code, for example `200`. -/
  status : Nat
  /-- The header fields as (name, value) pairs, last received first. -/
  fields : List (String × String)
deriving Repr

/-- Prints the version, the status and the fields. -/
instance : ToString HeaderData where
  toString hd := s!"{hd.version} {hd.status} {hd.fields}"

/-- Parses the header text collected through `CurlOption.HEADERDATA`. The text can hold several
responses (redirects, or several requests on one buffer); the result lists them last received
first. -/
def getHeaderData (headerData : String) : List HeaderData :=
  let splits := headerData.splitOn "\r\n"
  let (hd, arr) :=
  splits.foldl
    (init := ((none, []) : (Option HeaderData) × (List HeaderData)))
    (fun (hd, arr) s =>
      if s.startsWith "HTTP"
      then
        let arr := match hd with | some hd => hd :: arr | none => arr
        match s.splitOn " " with
        | version :: status :: _ =>
          match status.trimAscii.toNat? with
          | some status => (some ⟨version, status, []⟩, arr)
          | _ => (hd, arr)
        | _ => (hd, arr)
      else
        let pos := s.find (· = ':')
        if pos.offset.byteIdx < s.length
        then
          let subs := s.toRawSubstring
          let name := subs.extract ⟨0⟩ pos.offset
          let value := subs.extract (pos.offset + ':') ⟨s.length⟩
          let field := (name.toString.trimAscii.toString, value.toString.trimAscii.toString)
          match hd with
          | some hd => (some {hd with fields := field :: hd.fields},  arr)
          | none => (hd, arr)
        else (hd, arr))

  match hd with | some hd => hd :: arr | none => arr
