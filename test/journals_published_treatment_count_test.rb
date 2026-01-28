# frozen_string_literal: true

require 'test_helper'

class JournalsPublishedTreatmentCountTest < Test::Unit::TestCase
  def test_journals_published_treatment_count
    VCR.use_cassette('journals_published_treatment_count') do
      result = Plazucchini.journals_published_treatment_count(journal: 'Acarologia')
      assert_not_nil result
      assert result.is_a?(Array)
      assert_equal result[0]['bib_source'], 'Acarologia'
    end
  end
end
