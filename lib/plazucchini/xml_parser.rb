# frozen_string_literal: true

require "nokogiri"
require_relative "utils"

module Plazucchini
  module XmlParser
    class << self
      include Utils

      def parse(xml_string)
        doc = Nokogiri::XML(xml_string)
        doc.remove_namespaces!
        node_to_hash(doc.root)
      end

      private

      def node_to_hash(node)
        return nil if node.nil?

        result = {}

        # Add attributes with snake_case keys
        node.attributes.each do |name, attr|
          result[to_snake_case(name)] = attr.value
        end

        # Group child elements by name
        children_by_name = {}
        node.element_children.each do |child|
          name = to_snake_case(child.name)
          children_by_name[name] ||= []
          children_by_name[name] << child
        end

        # Process child elements
        children_by_name.each do |name, children|
          if children.length == 1
            result[name] = node_to_hash(children.first)
          else
            result[name] = children.map { |child| node_to_hash(child) }
          end
        end

        # Handle text content
        text = node.children.select(&:text?).map(&:text).join.strip
        if text.length > 0
          if result.empty?
            return text
          else
            result["text"] = text unless text.empty?
          end
        end

        result.empty? ? nil : result
      end
    end
  end
end
