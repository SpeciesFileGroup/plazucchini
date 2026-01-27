# frozen_string_literal: true

require 'test_helper'

class TreatmentForTaxonTest < Test::Unit::TestCase
  def test_treatments_for_taxon
    VCR.use_cassette('treatments_for_taxon') do
      result = Plazucchini.treatments_for_taxon(genus: 'Arboridia', species: 'septempunctata', limit: 1)
      assert_not_nil result
      assert_equal(1, result[0]['DocCount']) 
    end
  end
end
