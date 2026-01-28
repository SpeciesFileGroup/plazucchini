# frozen_string_literal: true

require 'test_helper'

class ContributorsPublicationsTest < Test::Unit::TestCase
  def test_contributors_publications
    VCR.use_cassette('contributors_publications') do
      result = Plazucchini.contributors_publications(user: 'admin', limit: 1)
      assert_not_nil result
      assert result.is_a?(Array)
      assert result[0]['doc_count'].is_a?(Integer)
      assert_equal result[0]['doc_upload_user'], 'admin'
    end
  end
end
