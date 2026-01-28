# frozen_string_literal: true

require 'test_helper'

class AuthorsNewSpeciesTest < Test::Unit::TestCase
  def test_authors_new_species
    VCR.use_cassette('authors_new_species') do
      result = Plazucchini.authors_new_species(author: 'Mockford', status: 'sp. nov.', limit: 1)
      assert_not_nil result
      assert result.is_a?(Array)
      assert result[0]['doc_count'].is_a?(Integer)
      assert result[0]['tax_auth_name'].include? 'Mockford'
      assert_equal result[0]['tax_status'], 'sp. nov.'
    end
  end
end
