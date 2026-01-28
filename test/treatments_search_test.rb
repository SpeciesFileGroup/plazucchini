# frozen_string_literal: true

require 'test_helper'

class TreatmentsSearchTest < Test::Unit::TestCase
  def test_treatments_search
    VCR.use_cassette('treatments_search') do
      result = Plazucchini.treatments_search(limit: 1)
      assert_not_nil result
      assert result.is_a?(Array)
    end
  end

  def test_treatments_search_kingdom
    VCR.use_cassette('treatments_search_kingdom') do
      result = Plazucchini.treatments_search(kingdom_epithet: 'Animalia', limit: 1)
      assert_not_nil result
      assert_equal 'Animalia', result[0]['tax_kingdom_epithet']
    end
  end

  def test_treatments_search_phylum
    VCR.use_cassette('treatments_search_phylum') do
      result = Plazucchini.treatments_search(phylum_epithet: 'Arthropoda', limit: 1)
      assert_not_nil result
      assert_equal 'Arthropoda', result[0]['tax_phylum_epithet']
    end
  end

  def test_treatments_search_class
    VCR.use_cassette('treatments_search_class') do
      result = Plazucchini.treatments_search(class_epithet: 'Insecta', limit: 1)
      assert_not_nil result
      assert_equal 'Insecta', result[0]['tax_class_epithet']
    end
  end

  def test_treatments_search_order
    VCR.use_cassette('treatments_search_order') do
      result = Plazucchini.treatments_search(order_epithet: 'Orthoptera', limit: 1)
      assert_not_nil result
      assert_equal 'Orthoptera', result[0]['tax_order_epithet']
    end
  end

  def test_treatments_search_family
    VCR.use_cassette('treatments_search_family') do
      result = Plazucchini.treatments_search(family_epithet: 'Gryllidae', limit: 1)
      assert_not_nil result
      assert_equal 'Gryllidae', result[0]['tax_family_epithet']
    end
  end

  def test_treatments_search_genus
    VCR.use_cassette('treatments_search_genus') do
      result = Plazucchini.treatments_search(genus_epithet: 'Gryllus', limit: 1)
      assert_not_nil result
      assert_equal 'Gryllus', result[0]['tax_genus_epithet']
    end
  end

  def test_treatments_search_species
    VCR.use_cassette('treatments_search_species') do
      result = Plazucchini.treatments_search(genus_epithet: 'Gryllus', species_epithet: 'bicornis', limit: 1)
      assert_not_nil result
      assert_equal 'bicornis', result[0]['tax_species_epithet']
    end
  end
end
