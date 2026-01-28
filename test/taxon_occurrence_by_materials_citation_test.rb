# frozen_string_literal: true

require 'test_helper'

class TaxonOccurrenceByMaterialsCitationTest < Test::Unit::TestCase
  def test_taxon_occurrence_by_materials_citation
    VCR.use_cassette('taxon_occurrence_by_materials_citation') do
      result = Plazucchini.taxon_occurrence_by_materials_citation(limit: 1)
      assert_not_nil result
      assert result.is_a?(Array)
    end
  end
end
