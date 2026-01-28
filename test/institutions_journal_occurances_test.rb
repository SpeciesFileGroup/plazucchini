# frozen_string_literal: true

require 'test_helper'

class InstitutionsJournalOccurances < Test::Unit::TestCase
  def test_institutions_journal_occurances
    VCR.use_cassette('institutions_journal_occurances') do
      result = Plazucchini.institutions_journal_occurances(collection_code: 'INHS', limit: 1)
      assert_not_nil result
      assert result.is_a?(Array)
      assert_equal result[0]['mat_cit_collection_code'], 'INHS'
    end
  end
end
