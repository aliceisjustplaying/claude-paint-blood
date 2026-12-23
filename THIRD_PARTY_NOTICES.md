# Third-party notices

This is a Blood port of engines 9 and 10 of claude-paint, under the same MIT licence (`LICENSE`). Paths under `crates/` and
`scripts/` below are the original project's: https://github.com/aliceisjustplaying/claude-paint.

- `lua/` is a translation of parts of Lua 5.5.1: see `lua/NOTICE.md`.
- `vendor/image/` is Blood's own image package: see `vendor/image/LICENSE`.

## Rasterizer

`paint/raster.blood` ports algorithms from tiny-skia and tiny-skia-path 0.12.0, originally from Skia. Copyright 2006 The Android Open Source Project, Copyright 2009, 2011 and 2012 Google Inc., Copyright 2020 Yevhenii Reizner. The terms below apply to those portions.

Copyright (c) 2011 Google Inc. All rights reserved.
Copyright (c) 2020 Yevhenii Reizner All rights reserved.

Redistribution and use in source and binary forms, with or without
modification, are permitted provided that the following conditions are
met:

  * Redistributions of source code must retain the above copyright
    notice, this list of conditions and the following disclaimer.

  * Redistributions in binary form must reproduce the above copyright
    notice, this list of conditions and the following disclaimer in
    the documentation and/or other materials provided with the
    distribution.

  * Neither the name of the copyright holder nor the names of its
    contributors may be used to endorse or promote products derived
    from this software without specific prior written permission.

THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS
"AS IS" AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT
LIMITED TO, THE IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR
A PARTICULAR PURPOSE ARE DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT
OWNER OR CONTRIBUTORS BE LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL,
SPECIAL, EXEMPLARY, OR CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT
LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR SERVICES; LOSS OF USE,
DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY
THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT
(INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE
OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.

## Noise

The Rust reference uses noise 0.9.0, rand 0.8.8 and rand_xorshift 0.3.0. `paint/noise.blood` reproduces their algorithms under the MIT terms below.

Copyright 2018 Developers of the Rand project
Copyright (c) 2014 The Rust Project Developers
Copyright (c) 2017 The Noise-rs Project Developers

Permission is hereby granted, free of charge, to any
person obtaining a copy of this software and associated
documentation files (the "Software"), to deal in the
Software without restriction, including without
limitation the rights to use, copy, modify, merge,
publish, distribute, sublicense, and/or sell copies of
the Software, and to permit persons to whom the Software
is furnished to do so, subject to the following
conditions:

The above copyright notice and this permission notice
shall be included in all copies or substantial portions
of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF
ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED
TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A
PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT
SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY
CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION
OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR
IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER
DEALINGS IN THE SOFTWARE.

## spectral.js

`paint/spectral.blood` and `paint/spectral_data.blood` port code and data (the RGB→reflectance
basis spectra, the D65-weighted CIE color matching functions, the
Kubelka–Munk K/S conversions and the `mix` function) from spectral.js 3.0,
https://github.com/rvanwijnen/spectral.js, commit
bb2b05c9d1e65ae824d47e3b1cc17ea32c8ee68f.

```
MIT License

Copyright (c) 2025 Ronald van Wijnen

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```

## Independent pigment mixer

`paint/mixer.blood`, after `crates/paint/src/mixer.rs`, implements the pigment-concentration and RGB
residual method from Šárka Sochorová and Ondřej Jamriška, "Practical
Pigment Mixing for Digital Painting", ACM Transactions on Graphics
40(6):234 (2021), https://doi.org/10.1145/3478513.3480549.

The implementation and the Revigo-derived K/S coefficients and tables
are original project work under the root MIT license. They were not
copied from the authors' library, lookup tables or fitted coefficients.
The table generator uses the D65/CIE color conversion data from the MIT
spectral.js port credited above and the measured paint reflectance data
credited below. Scientific attribution is not a redistribution of the
paper or a claim of patent clearance.

## Revigo paint reflectance data

`scripts/pigment_data/revigo` holds, unchanged, the two data files of
https://github.com/fligt/revigo-spectra (commit f09ed72): reflectance
spectra of the oil paints reconstructed for the Revigo project by the
Cultural Heritage Agency of the Netherlands (RCE), from which
`scripts/build_pigment_tables.py` derives the mixer's primaries. The
repository dedicates its data and code to the public domain under CC0 1.0
Universal (https://creativecommons.org/publicdomain/zero/1.0/; the full
text is in `scripts/pigment_data/revigo/LICENSE`) and asks that
publications cite Geldof, Proaño Gaibor, Ligterink, Hendriks and Kirchner,
"Reconstructing Van Gogh's palette to determine the optical
characteristics of his paints", Heritage Science 6:17 (2018),
https://doi.org/10.1186/s40494-018-0181-6 (CC BY 4.0), which describes
the measurements. The article is cited, not redistributed.

## Non-oil pigment reflectance references

`scripts/pigment_data/hyperspectral-pigments` retains Hilda Deborah's
*Hyperspectral Pigments* (2022), version 1,
https://doi.org/10.5281/zenodo.5592485, under CC BY 4.0.
`scripts/pigment_data/bath00183` retains a subset of Pallipurath, Skelton,
Ricciardi and Elliott's 2016 lead-tin-yellow reflectance and tint data,
https://doi.org/10.15125/BATH-00183, also under CC BY 4.0. The requested
associated citation is https://doi.org/10.1016/j.talanta.2016.03.052 .

Each directory contains the full license, source attribution, preparation
limits and a record of modifications in `ATTRIBUTION.md`. These data are
not relicensed MIT. `mixer/researched.bin` and its JSON metadata derive from
these sources and retain their attribution and CC BY 4.0 terms. Selection,
resampling, averaging and constrained oil-film inference are project
modifications, not author-endorsed measurements of oil K and S. The fitter
and runtime code remain MIT.

## Engine 10 pigment measurements

- `scripts/pigment_data/otero-chromates.json`: V. Otero et al., "Barium, zinc and strontium yellows in late 19th–early 20th
  century oil paintings", Heritage Science 5:46 (2017), https://doi.org/10.1186/s40494-017-0160-3, CC BY 4.0. Values copied from
  Table 3; the engine's coefficients (`paint/mixer_data10.blood`) are derived from them.
- `scripts/pigment_data/golden-indian-yellow.json`: Golden Artist Colors, Inc., spectrophotometer data for genuine Indian yellow,
  Just Paint (2021), https://justpaint.org/meeting-a-ghost-a-sample-of-genuine-indian-yellow/, offered by the publisher as a
  data set for readers to add to their repositories.
- `scripts/pigment_data/lbnl-films.json`: values read from the Lawrence Berkeley National Laboratory Pigment Database, charts Y02,
  R04 and R05, https://coolcolors.lbl.gov/LBNL-Pigment-Database/.
