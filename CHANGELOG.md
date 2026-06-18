# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [0.0.2] - 2026-06-17

### Changed
- Relaxed `required_ruby_version` to `>= 2.5.0, < 5.0` to allow Ruby 4.0.0
- Added GitHub Actions workflow with a Ruby 3.3.4 / 4.0.0 matrix (none existed before)
- Dropped the `bundler` development dependency
- Added `irb` development dependency (no longer in stdlib on Ruby 4)
- Added a 3s teardown sleep in `test/test_helper.rb` so the full suite can record fresh cassettes against `api.plazi.org` without triggering its 500 "Please try again in 60 seconds" overload page

## [0.0.1] - 2026-01-27

### Added
- Initial release
- Plazi API wrapper based on checkerberry structure
- TreatmentsForTaxon endpoint
- Fetch treatment endpoint