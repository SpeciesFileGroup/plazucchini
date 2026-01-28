# frozen_string_literal: true

require 'test_helper'

class AuthorsTreatmentCountTest < Test::Unit::TestCase
  def test_authors_treatment_count
    VCR.use_cassette('authors_treatment_count') do
      result = Plazucchini.authors_treatment_count(author: 'Mockford', limit: 1)
      assert_not_nil result
      assert result.is_a?(Array)
      assert result[0]['doc_count'].is_a?(Integer)
      assert result[0]['bib_author'].include? 'Mockford'
    end
  end
end
