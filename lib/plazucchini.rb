# frozen_string_literal: true

require "erb"
require_relative "plazucchini/error"
require_relative "plazucchini/version"
require_relative "plazucchini/request"
require "plazucchini/helpers/configuration"

module Plazucchini
  extend Configuration

  define_setting :base_url, "http://api.plazi.org"
  define_setting :mailto, ENV["PLAZI_API_EMAIL"]

  # Treatments for taxon
  #
  # @param genus [String, Array] The genus of the treatment
  # @param species [Array, Integer] The species of the treatment
  # @param limit [nil, Int] The optional result limit
  # @param order_mode [nil, String] The optional sort order (ASC, DESC, nil)
  # @param verbose [Boolean] Print headers to STDOUT
  #
  # @return [Hash] A hash with verification results
  def self.treatments_for_taxon(genus: nil, species: nil, limit: nil, order_mode: nil, verbose: false)
    endpoint = "/v1/Taxon/TreatmentsForTaxon"
    Request.new(endpoint: endpoint, method: :get, format: :json, genus: genus, species: species,
                limit: limit, order_mode: order_mode, verbose: verbose).perform
  end

  # Ping the API (check if the service is alive)
  #
  # @param verbose [Boolean] Print headers to STDOUT
  def self.ping(verbose: false)
    endpoint = "ping"
    Request.new(endpoint: endpoint, verbose: verbose).perform
  end
end
