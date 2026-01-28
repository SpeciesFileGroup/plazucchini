# frozen_string_literal: true

require 'test_helper'

class JournalsPublishedNewSpeciesCountTest < Test::Unit::TestCase
  def test_journals_published_new_species_count
    VCR.use_cassette('journals_published_new_species_count') do
      result = Plazucchini.journals_published_new_species_count(journal: 'Acarologia')
      assert_not_nil result
      assert result.is_a?(Array)
      assert_equal result[0]['bib_source'], 'Acarologia'
    end
  end
end
