# frozen_string_literal: true

require 'test_helper'

class InstitutionsCitedMaterialsTest < Test::Unit::TestCase
  def test_institutions_cited_materials
    VCR.use_cassette('institutions_cited_materials') do
      result = Plazucchini.institutions_cited_materials(collection_code: 'INHS', limit: 1)
      assert_not_nil result
      assert result.is_a?(Array)
      assert result[0]['doc_count'].is_a?(Integer)
      assert_equal result[0]['mat_cit_collection_code'], 'INHS'
    end
  end
end
