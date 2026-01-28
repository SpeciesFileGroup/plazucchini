# frozen_string_literal: true

require 'test_helper'

class JournalsCitedCollectionsTest < Test::Unit::TestCase
  def test_journals_cited_collections
    VCR.use_cassette('journals_cited_collections') do
      result = Plazucchini.journals_cited_collections(journal: 'Zootaxa', limit: 1)
      assert_not_nil result
      assert result.is_a?(Array)
      assert_equal result[0]['bib_source'], 'Zootaxa'
    end
  end
end
