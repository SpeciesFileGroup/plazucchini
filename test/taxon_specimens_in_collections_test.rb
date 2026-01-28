# frozen_string_literal: true

require 'test_helper'

class TaxonSpecimensInCollectionsTest < Test::Unit::TestCase
  def test_taxon_specimens_in_collections
    VCR.use_cassette('taxon_specimens_in_collections') do
      result = Plazucchini.taxon_specimens_in_collections(genus_epithet: 'Allium', limit: 1)
      assert_not_nil result
      assert result.is_a?(Array)
      assert_equal "Allium", result[0]['tax_genus_epithet']
    end
  end
end
