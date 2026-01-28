# frozen_string_literal: true

require 'test_helper'

class JournalsPublishedTablesTest < Test::Unit::TestCase
  def test_journals_published_tables
    VCR.use_cassette('journals_published_tables') do
      result = Plazucchini.journals_published_tables(journal: 'Acarologia')
      assert_not_nil result
      assert result.is_a?(Array)
      assert_equal result[0]['bib_source'], 'Acarologia'
    end
  end
end
