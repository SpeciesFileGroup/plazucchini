# frozen_string_literal: true

require 'test_helper'

class AuthorsDescribedSpeciesTest < Test::Unit::TestCase
  def test_authors_described_species
    VCR.use_cassette('authors_described_species') do
      result = Plazucchini.authors_described_species(author: 'Mockford, Edward L.', limit: 1)
      assert_not_nil result
      assert result.is_a?(Array)
      assert result[0]['doc_count'].is_a?(Integer)
      assert_equal result[0]['bib_author'], 'Mockford, Edward L.'
    end
  end
end
