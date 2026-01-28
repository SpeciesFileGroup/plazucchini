# frozen_string_literal: true

require 'test_helper'

class InstitutionsDistributionRangeTest < Test::Unit::TestCase
  def test_institutions_distribution_range
    VCR.use_cassette('institutions_distribution_range') do
      result = Plazucchini.institutions_distribution_range(collection_code: 'INHS', limit: 1)
      assert_not_nil result
      assert result.is_a?(Array)
      assert_equal result[0]['mat_cit_collection_code'], 'INHS'
    end
  end
end
