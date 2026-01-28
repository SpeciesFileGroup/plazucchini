# frozen_string_literal: true

require 'test_helper'

class TreatmentsSearchByDoiTest < Test::Unit::TestCase
  def test_treatments_search_by_doi
    VCR.use_cassette('treatments_search_by_doi') do
      result = Plazucchini.treatments_search_by_doi(doi: '10.5281/zenodo.8117062')
      assert_not_nil result
      assert result.is_a?(Array)
    end
  end

  def test_treatments_search_by_doi_returns_snake_case_keys
    VCR.use_cassette('treatments_search_by_doi') do
      result = Plazucchini.treatments_search_by_doi(doi: '10.5281/zenodo.8117062')
      assert_equal '03998783F178A82BFF38FEB3FA4EF91C', result[0]['doc_uuid']
      assert_equal '10.5281/zenodo.8117062', result[0]['lnk_doi']
    end
  end
end
