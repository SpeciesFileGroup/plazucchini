# frozen_string_literal: true

require 'test_helper'

class PingTest < Test::Unit::TestCase
  def test_ping
    VCR.use_cassette('ping') do
      result = Plazucchini.ping
      assert_not_nil result
      assert result["pong"]
    end
  end
end
