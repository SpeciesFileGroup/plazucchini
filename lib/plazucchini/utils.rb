# frozen_string_literal: true

module Plazucchini
  module Utils
    def make_user_agent
      requa = "Faraday/v" + Faraday::VERSION
      habua = "Plazucchini/v" + Plazucchini::VERSION
      if Plazucchini.mailto
        mailto = "mailto:" + Plazucchini.mailto
        ua = requa + " " + habua + " " + mailto
      else
        ua = requa + " " + habua
      end
      ua
    end
  end
end
