# frozen_string_literal: true

require 'test_helper'

class TaxonTreatmentForTaxonTest < Test::Unit::TestCase
  def test_taxon_treatments_for_taxon
    VCR.use_cassette('taxon_treatments_for_taxon') do
      result = Plazucchini.taxon_treatments_for_taxon(genus_epithet: 'Arboridia', species_epithet: 'septempunctata', limit: 1)
      assert_not_nil result
      assert result.is_a?(Array)
      assert_equal(1, result[0]['doc_count']) 
    end
  end
end
