# frozen_string_literal: true

require 'test_helper'

class InstitutionsJournalOccurrencesTest < Test::Unit::TestCase
  def test_institutions_journal_occurrences
    VCR.use_cassette('institutions_journal_occurrences') do
      result = Plazucchini.institutions_journal_occurrences(collection_code: 'INHS', limit: 1)
      assert_not_nil result
      assert result.is_a?(Array)
      assert_equal result[0]['mat_cit_collection_code'], 'INHS'
    end
  end
end
