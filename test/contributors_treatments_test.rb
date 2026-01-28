# frozen_string_literal: true

require 'test_helper'

class ContributorsTreatmentsTest < Test::Unit::TestCase
  def test_contributors_treatments
    VCR.use_cassette('contributors_treatments') do
      result = Plazucchini.contributors_treatments(user: 'admin', limit: 1)
      assert_not_nil result
      assert result.is_a?(Array)
      assert result[0]['doc_count'].is_a?(Integer)
      assert_equal result[0]['doc_upload_user'], 'admin'
    end
  end
end
