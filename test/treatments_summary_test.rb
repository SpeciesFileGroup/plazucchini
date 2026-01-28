# frozen_string_literal: true

require 'test_helper'

class TreatmentsSummaryTest < Test::Unit::TestCase
  def test_treatments_summary
    VCR.use_cassette('treatments_summary') do
      result = Plazucchini.treatments_summary(uuid: 'D51587EFFFEC9A37F0C01851F8E4F99F')
      assert_not_nil result
      assert result.is_a?(Array)
    end
  end

  def test_treatments_summary_returns_snake_case_keys
    VCR.use_cassette('treatments_summary') do
      result = Plazucchini.treatments_summary(uuid: 'D51587EFFFEC9A37F0C01851F8E4F99F')
      assert_equal '10.5281/zenodo.5698349', result[0]['lnk_doi']
      assert_equal 'Fossa fossana', result[0]['tax_name']
    end
  end

  def test_treatments_summary_returns_taxonomic_data
    VCR.use_cassette('treatments_summary') do
      result = Plazucchini.treatments_summary(uuid: 'D51587EFFFEC9A37F0C01851F8E4F99F')
      assert_equal 'Fossa', result[0]['tax_genus_epithet']
      assert_equal 'fossana', result[0]['tax_species_epithet']
    end
  end
end
