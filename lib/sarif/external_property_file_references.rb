# frozen_string_literal: true

module Sarif
  # References to external property files that should be inlined with the content of a root log file.
  class ExternalPropertyFileReferences
    attr_accessor :conversion, :graphs, :externalized_properties, :artifacts, :invocations, :logical_locations, :thread_flow_locations, :results, :taxonomies, :addresses, :driver, :extensions, :policies, :translations, :web_requests, :web_responses, :properties

    def initialize(conversion: nil, graphs: [], externalized_properties: nil, artifacts: [], invocations: [], logical_locations: [], thread_flow_locations: [], results: [], taxonomies: [], addresses: [], driver: nil, extensions: [], policies: [], translations: [], web_requests: [], web_responses: [], properties: nil)
      @conversion = conversion
      @graphs = graphs
      @externalized_properties = externalized_properties
      @artifacts = artifacts
      @invocations = invocations
      @logical_locations = logical_locations
      @thread_flow_locations = thread_flow_locations
      @results = results
      @taxonomies = taxonomies
      @addresses = addresses
      @driver = driver
      @extensions = extensions
      @policies = policies
      @translations = translations
      @web_requests = web_requests
      @web_responses = web_responses
      @properties = properties
    end

    def to_h
      h = {}
      h["conversion"] = @conversion&.to_h unless @conversion.nil?
      h["graphs"] = @graphs&.map(&:to_h) if @graphs&.any?
      h["externalizedProperties"] = @externalized_properties&.to_h unless @externalized_properties.nil?
      h["artifacts"] = @artifacts&.map(&:to_h) if @artifacts&.any?
      h["invocations"] = @invocations&.map(&:to_h) if @invocations&.any?
      h["logicalLocations"] = @logical_locations&.map(&:to_h) if @logical_locations&.any?
      h["threadFlowLocations"] = @thread_flow_locations&.map(&:to_h) if @thread_flow_locations&.any?
      h["results"] = @results&.map(&:to_h) if @results&.any?
      h["taxonomies"] = @taxonomies&.map(&:to_h) if @taxonomies&.any?
      h["addresses"] = @addresses&.map(&:to_h) if @addresses&.any?
      h["driver"] = @driver&.to_h unless @driver.nil?
      h["extensions"] = @extensions&.map(&:to_h) if @extensions&.any?
      h["policies"] = @policies&.map(&:to_h) if @policies&.any?
      h["translations"] = @translations&.map(&:to_h) if @translations&.any?
      h["webRequests"] = @web_requests&.map(&:to_h) if @web_requests&.any?
      h["webResponses"] = @web_responses&.map(&:to_h) if @web_responses&.any?
      h["properties"] = @properties unless @properties.nil?
      h
    end

    def to_json(pretty: false)
      pretty ? JSON.pretty_generate(to_h) : JSON.generate(to_h)
    end

    def self.from_hash(h)
      return nil if h.nil?
      new(
        conversion: ExternalPropertyFileReference.from_hash(h["conversion"]),
        graphs: h["graphs"]&.map { |v| ExternalPropertyFileReference.from_hash(v) } || [],
        externalized_properties: ExternalPropertyFileReference.from_hash(h["externalizedProperties"]),
        artifacts: h["artifacts"]&.map { |v| ExternalPropertyFileReference.from_hash(v) } || [],
        invocations: h["invocations"]&.map { |v| ExternalPropertyFileReference.from_hash(v) } || [],
        logical_locations: h["logicalLocations"]&.map { |v| ExternalPropertyFileReference.from_hash(v) } || [],
        thread_flow_locations: h["threadFlowLocations"]&.map { |v| ExternalPropertyFileReference.from_hash(v) } || [],
        results: h["results"]&.map { |v| ExternalPropertyFileReference.from_hash(v) } || [],
        taxonomies: h["taxonomies"]&.map { |v| ExternalPropertyFileReference.from_hash(v) } || [],
        addresses: h["addresses"]&.map { |v| ExternalPropertyFileReference.from_hash(v) } || [],
        driver: ExternalPropertyFileReference.from_hash(h["driver"]),
        extensions: h["extensions"]&.map { |v| ExternalPropertyFileReference.from_hash(v) } || [],
        policies: h["policies"]&.map { |v| ExternalPropertyFileReference.from_hash(v) } || [],
        translations: h["translations"]&.map { |v| ExternalPropertyFileReference.from_hash(v) } || [],
        web_requests: h["webRequests"]&.map { |v| ExternalPropertyFileReference.from_hash(v) } || [],
        web_responses: h["webResponses"]&.map { |v| ExternalPropertyFileReference.from_hash(v) } || [],
        properties: h["properties"]
      )
    end

    def ==(other)
      return false unless other.is_a?(ExternalPropertyFileReferences)
      @conversion == other.conversion && @graphs == other.graphs && @externalized_properties == other.externalized_properties && @artifacts == other.artifacts && @invocations == other.invocations && @logical_locations == other.logical_locations && @thread_flow_locations == other.thread_flow_locations && @results == other.results && @taxonomies == other.taxonomies && @addresses == other.addresses && @driver == other.driver && @extensions == other.extensions && @policies == other.policies && @translations == other.translations && @web_requests == other.web_requests && @web_responses == other.web_responses && @properties == other.properties
    end

    alias eql? ==

    def hash
      [@conversion, @graphs, @externalized_properties, @artifacts, @invocations, @logical_locations, @thread_flow_locations, @results, @taxonomies, @addresses, @driver, @extensions, @policies, @translations, @web_requests, @web_responses, @properties].hash
    end
  end
end
