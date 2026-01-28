# frozen_string_literal: true

require 'test_helper'

class AuthorsMaterialTypeCitationsTest < Test::Unit::TestCase
  def test_authors_material_type_citations
    VCR.use_cassette('authors_material_type_citations') do
      result = Plazucchini.authors_material_type_citations(genus_epithet: 'Trichadenotecnum', species_epithet: 'aconcinnum', limit: 1)
      assert_not_nil result
      assert result.is_a?(Array)
      assert result[0]['doc_count'].is_a?(Integer)
      assert_equal result[0]['mat_cit_type_status'], 'holotype'
    end
  end
end
