# frozen_string_literal: true

require 'test_helper'

class AuthorsPublicationDatesTest < Test::Unit::TestCase
  def test_authors_publication_dates
    VCR.use_cassette('authors_publication_dates') do
      result = Plazucchini.authors_publication_dates(author: 'Mockford', limit: 1)
      assert_not_nil result
      assert result.is_a?(Array)
      assert result[0]['doc_count'].is_a?(Integer)
      assert result[0]['bib_author'].include? 'Mockford'
      assert result[0]['bib_year'].is_a?(Integer)
    end
  end
end
