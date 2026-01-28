# frozen_string_literal: true

require 'test_helper'

class TaxonMaterialsCitationsTest < Test::Unit::TestCase
  def test_taxon_materials_citations
    VCR.use_cassette('taxon_materials_citations') do
      result = Plazucchini.taxon_materials_citations(genus_epithet: 'Alces', species_epithet: 'alces', limit: 1)
      assert_not_nil result
      assert_equal(1, result[0]['doc_count']) 
    end
  end
end
