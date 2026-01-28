# frozen_string_literal: true

require 'test_helper'

class AuthorsPublicationJournalsTest < Test::Unit::TestCase
  def test_authors_publication_journals
    VCR.use_cassette('authors_publication_journals') do
      result = Plazucchini.authors_publication_journals(author: 'Mockford', limit: 1)
      assert_not_nil result
      assert result.is_a?(Array)
      assert result[0]['doc_count'].is_a?(Integer)
      assert result[0]['bib_author'].include? 'Mockford'
      assert result[0]['bib_source'].is_a?(String)
    end
  end
end
