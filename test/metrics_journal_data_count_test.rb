# frozen_string_literal: true

require 'test_helper'

class MetricsJournalDataCountTest < Test::Unit::TestCase
  def test_metrics_journal_data_count
    VCR.use_cassette('metrics_journal_data_count') do
      result = Plazucchini.metrics_journal_data_count(limit: 1)
      assert_not_nil result
      assert result.is_a?(Array)
      assert result[0]['cont_page_count'].is_a?(Integer)
    end
  end
end
