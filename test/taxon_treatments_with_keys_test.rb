# frozen_string_literal: true

require 'test_helper'

class TaxonTreatmentsWithKeysTest < Test::Unit::TestCase
  def test_taxon_treatments_with_keys
    VCR.use_cassette('taxon_treatments_with_keys') do
      result = Plazucchini.taxon_treatments_with_keys(genus_epithet: 'Allium', limit: 1)
      assert_not_nil result
      assert result.is_a?(Array)
      assert_equal "Allium", result[0]['tax_genus_epithet']
    end
  end
end
