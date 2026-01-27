require_relative "faraday"
require "faraday/follow_redirects"
require_relative "utils"
require "plazucchini/error"
require "multi_json"

module Plazucchini
  class Request
    include Utils
    attr_accessor :endpoint, :verbose

    def initialize(**args)
      @endpoint = args[:endpoint]
      @verbose = args[:verbose]
      @method = args[:method] || :get
      @format = args[:format] || :json
      @genus = args[:genus]
      @species = args[:species]
      @limit = args[:limit]
      @order_mode = args[:order_mode]
    end

    def perform
      args = {
        species: @species,
        genus: @genus,
        format: @format,
        limit: @limit,
        orderMode: @order_mode
      }
      opts = args.delete_if { |_k, v| v.nil? }

      conn = Faraday.new(url: Plazucchini.base_url) do |f|
        f.request :json
        f.response :logger if @verbose
        f.use Faraday::PlazucchiniErrors::Middleware
        f.adapter Faraday.default_adapter
      end

      conn.headers['Accept'] = 'application/json'
      conn.headers['Content-Type'] = 'application/json' if @method == :post
      conn.headers[:user_agent] = make_user_agent
      conn.headers["X-USER-AGENT"] = make_user_agent

      res = if @method == :post
              conn.post(endpoint, opts.to_json)
            else
              conn.get(endpoint, opts)
            end

      begin
        MultiJson.load(res.body)
      rescue MultiJson::ParseError
        res.body
      end
    end
  end
end
