# frozen_string_literal: true

require 'test_helper'

class JournalsPublishedSynonymsTest < Test::Unit::TestCase
  def test_journals_published_synonyms
    VCR.use_cassette('journals_published_synonyms') do
      result = Plazucchini.journals_published_synonyms(journal: 'Acarologia')
      assert_not_nil result
      assert result.is_a?(Array)
      assert_equal result[0]['bib_source'], 'Acarologia'
    end
  end
end
