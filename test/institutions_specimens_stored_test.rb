# frozen_string_literal: true

require 'test_helper'

class InstitutionsSpecimensStoredTest < Test::Unit::TestCase
  def test_institutions_specimens_stored
    VCR.use_cassette('institutions_specimens_stored') do
      result = Plazucchini.institutions_specimens_stored(collection_code: 'INHS', limit: 1)
      assert_not_nil result
      assert result.is_a?(Array)
      assert_equal result[0]['mat_cit_collection_code'], 'INHS'
    end
  end
end
