# frozen_string_literal: true

require 'test_helper'

class MetricsUserContributionCountTest < Test::Unit::TestCase
  def test_metrics_user_contribution_count
    VCR.use_cassette('metrics_user_contribution_count') do
      result = Plazucchini.metrics_user_contribution_count(limit: 1)
      assert_not_nil result
      assert result.is_a?(Array)
      assert result[0]['cont_page_count'].is_a?(Integer)
    end
  end
end
