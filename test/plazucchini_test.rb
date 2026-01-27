# frozen_string_literal: true

require "test_helper"

class PlazucchiniTest < Test::Unit::TestCase
  def test_that_it_has_a_version_number
    refute_nil ::Plazucchini::VERSION
    assert_match(/^\d+\.\d+\.\d+$/, ::Plazucchini::VERSION)
  end
end
