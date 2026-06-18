# frozen_string_literal: true

require 'test/unit'
require 'plazucchini'
require 'vcr'

VCR.configure do |c|
  c.cassette_library_dir = 'test/fixtures/vcr'
  c.hook_into :webmock
  c.allow_http_connections_when_no_cassette = true
end

# Plazi's api.plazi.org returns 500 "Please try again in 60 seconds" when
# the full test suite hits it in a tight burst. Throttle so CI can record
# fresh cassettes against the live API without overwhelming the service.
class Test::Unit::TestCase
  teardown do
    sleep 3
  end
end
