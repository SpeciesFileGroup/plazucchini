# frozen_string_literal: true

require "faraday"

module Faraday
  class PlazucchiniErrors < Faraday::Middleware
    def on_complete(env)
      @env = env
      case env[:status]
      when 400
        raise Plazucchini::RequestError, error_message
      when 401
        raise Plazucchini::Unauthorized, error_message
      when 404
        raise Plazucchini::NotFound, error_message
      when 500
        raise Plazucchini::InternalServerError, error_message
      when 502
        raise Plazucchini::BadGateway, error_message
      when 503
        raise Plazucchini::ServiceUnavailable, error_message
      end
    end

    def error_message
      "#{@env[:method].to_s.upcase} #{@env[:url]}: #{@env[:status]} - #{@env[:body]}"
    end

    class Middleware < PlazucchiniErrors
    end
  end
end
