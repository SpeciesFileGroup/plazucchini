# frozen_string_literal: true

require 'test_helper'

class AuthorsSpecimenLocationsTest < Test::Unit::TestCase
  def test_authors_specimen_locations
    VCR.use_cassette('authors_specimen_locations') do
      result = Plazucchini.authors_specimen_locations(collector: 'Mockford', limit: 1)
      assert_not_nil result
      assert result.is_a?(Array)
      assert result[0]['doc_count'].is_a?(Integer)
      assert result[0]['mat_cit_collector'].include? 'Mockford'
      assert result[0]['colls_code'].is_a?(String)
    end
  end
end
