# frozen_string_literal: true

require 'test_helper'

class JournalsPublishedFiguresCountTest < Test::Unit::TestCase
  def test_journals_published_figures_count
    VCR.use_cassette('journals_published_figures_count') do
      result = Plazucchini.journals_published_figures_count(journal: 'Acarologia', limit: 1)
      assert_not_nil result
      assert result.is_a?(Array)
      assert_equal result[0]['bib_source'], 'Acarologia'
    end
  end
end
