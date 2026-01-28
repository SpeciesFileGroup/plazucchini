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

    def to_snake_case(str)
      str.to_s
         .gsub(/([A-Z]+)([A-Z][a-z])/, '\1_\2')
         .gsub(/([a-z\d])([A-Z])/, '\1_\2')
         .gsub(/[-.]/, '_')
         .downcase
    end

    def deep_transform_keys(obj)
      case obj
      when Hash
        obj.each_with_object({}) do |(key, value), result|
          result[to_snake_case(key)] = deep_transform_keys(value)
        end
      when Array
        obj.map { |item| deep_transform_keys(item) }
      else
        obj
      end
    end
  end
end
