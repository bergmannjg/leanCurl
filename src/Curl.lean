module

public import Curl.Options
public import Curl.Extern
public import Curl.Easy
public import Curl.Multi
public import Curl.HeaderData

/-!
# Curl

Lean 4 bindings to [libcurl](https://curl.se/libcurl/c/).

* `Curl.Easy`: the easy interface, one blocking transfer per handle.
* `Curl.Multi`: the multi interface, several transfers driven together.
* `Curl.Options`: the `CurlOption`s a transfer can be configured with.
* `Curl.Errors`: libcurl result codes and the `Curl.Error` every call can raise.
* `Curl.HeaderData`: a parser for the response headers collected by `CurlOption.HEADERDATA`.
* `Curl.Extern`: the raw foreign functions the modules above wrap.
-/
