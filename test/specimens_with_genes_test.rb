# frozen_string_literal: true

require 'test_helper'

class SpecimensWithGenesTest < Test::Unit::TestCase
  def test_specimens_with_genes
    VCR.use_cassette('specimens_with_genes') do
      result = Plazucchini.specimens_with_genes(genus_epithet: 'Alces', limit: 1)
      assert_not_nil result
      assert_equal(1, result[0]['doc_count'])
    end
  end
end
