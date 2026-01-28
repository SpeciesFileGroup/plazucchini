require_relative "faraday"
require "faraday/follow_redirects"
require_relative "utils"
require_relative "xml_parser"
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
      @limit = args[:limit]
      @order_mode = args[:order_mode]
      @author = args[:author]
      @collector = args[:collector]
      @doi = args[:doi]
      @uuid = args[:uuid]
      @user = args[:user]
      @status = args[:status]
      @collection_code = args[:collection_code]
      @journal = args[:journal]
      @kingdom_epithet = args[:kingdom_epithet]
      @phylum_epithet = args[:phylum_epithet]
      @class_epithet = args[:class_epithet]
      @order_epithet = args[:order_epithet]
      @family_epithet = args[:family_epithet]
      @genus_epithet = args[:genus_epithet]
      @species_epithet = args[:species_epithet]
    end

    def perform
      args = {
        limit: @limit,
        orderMode: @order_mode,
        DOI: @doi,
        UUID: @uuid,
        author: @author,
        collector: @collector,
        user: @user,
        status: @status,
        collectionCode: @collection_code,
        journal: @journal,
        kingdom: @kingdom_epithet,
        phylum: @phylum_epithet,
        class: @class_epithet,
        order: @order_epithet,
        family: @family_epithet,
        genus: @genus_epithet,
        species: @species_epithet
      }
      # Only include format param for JSON (XML endpoints don't accept format param)
      args[:format] = @format if @format == :json
      opts = args.delete_if { |_k, v| v.nil? }

      conn = Faraday.new(url: Plazucchini.base_url) do |f|
        f.request :json
        f.response :logger if @verbose
        f.use Faraday::PlazucchiniErrors::Middleware
        f.adapter Faraday.default_adapter
      end

      conn.headers['Accept'] = @format == :xml ? 'application/xml' : 'application/json'
      conn.headers['Content-Type'] = 'application/json' if @method == :post
      conn.headers[:user_agent] = make_user_agent
      conn.headers["X-USER-AGENT"] = make_user_agent

      res = if @method == :post
              conn.post(endpoint, opts.to_json)
            else
              conn.get(endpoint, opts)
            end

      parse_response(res.body)
    end

    private

    def parse_response(body)
      if @format == :xml
        XmlParser.parse(body)
      else
        begin
          deep_transform_keys(MultiJson.load(body))
        rescue MultiJson::ParseError
          body
        end
      end
    end
  end
end
