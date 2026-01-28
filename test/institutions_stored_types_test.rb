# frozen_string_literal: true

require 'test_helper'

class InstitutionsStoredTypesTest < Test::Unit::TestCase
  def test_institutions_stored_types
    VCR.use_cassette('institutions_stored_types') do
      result = Plazucchini.institutions_stored_types(collection_code: 'INHS', limit: 1)
      assert_not_nil result
      assert result.is_a?(Array)
      assert result[0]['mat_cit_type_status'].is_a?(String)
      assert_equal result[0]['mat_cit_collection_code'], 'INHS'
    end
  end
end
