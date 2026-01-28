# frozen_string_literal: true

require 'test_helper'

class TreatmentsFetchTest < Test::Unit::TestCase
  def test_treatments_fetch
    VCR.use_cassette('treatments_fetch') do
      result = Plazucchini.treatments_fetch(uuid: 'D51587EFFFEC9A37F0C01851F8E4F99F')
      assert_not_nil result
      assert result.is_a?(Hash)
    end
  end

  def test_treatments_fetch_returns_document_attributes
    VCR.use_cassette('treatments_fetch') do
      result = Plazucchini.treatments_fetch(uuid: 'D51587EFFFEC9A37F0C01851F8E4F99F')
      assert_equal 'D51587EFFFEC9A37F0C01851F8E4F99F', result['doc_id']
      assert_equal 'treatment', result['doc_type']
    end
  end

  def test_treatments_fetch_returns_mods_metadata
    VCR.use_cassette('treatments_fetch') do
      result = Plazucchini.treatments_fetch(uuid: 'D51587EFFFEC9A37F0C01851F8E4F99F')
      assert_not_nil result['mods']
      assert_not_nil result['mods']['title_info']
    end
  end

  def test_treatments_fetch_returns_treatment_data
    VCR.use_cassette('treatments_fetch') do
      result = Plazucchini.treatments_fetch(uuid: 'D51587EFFFEC9A37F0C01851F8E4F99F')
      assert_not_nil result['treatment']
      assert_equal 'urn:lsid:plazi:treatment:D51587EFFFEC9A37F0C01851F8E4F99F', result['treatment']['lsid']
    end
  end
end
