## [Unreleased]

## [0.1.1] - 2026-06-19

- `Run#to_h` now emits `"results": []` when `results` is explicitly set to an empty array, instead of omitting the key. SARIF distinguishes absent (no results produced) from empty (scan completed, nothing found), and GitHub's `upload-sarif` action rejects runs without a `results` key.

## [0.1.0] - 2026-01-07

- Initial release
