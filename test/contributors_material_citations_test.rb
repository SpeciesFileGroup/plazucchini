# frozen_string_literal: true

require 'test_helper'

class ContributorsMaterialCitationsTest < Test::Unit::TestCase
  def test_contributors_material_citations
    VCR.use_cassette('contributors_material_citations') do
      result = Plazucchini.contributors_material_citations(user: 'admin', limit: 1)
      assert_not_nil result
      assert result.is_a?(Array)
      assert result[0]['doc_count'].is_a?(Integer)
      assert_equal result[0]['doc_upload_user'], 'admin'
    end
  end
end
