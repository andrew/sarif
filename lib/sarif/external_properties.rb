# frozen_string_literal: true

module Sarif
  # The top-level element of an external property file.
  class ExternalProperties
    attr_accessor :schema, :version, :guid, :run_guid, :conversion, :graphs, :externalized_properties, :artifacts, :invocations, :logical_locations, :thread_flow_locations, :results, :taxonomies, :driver, :extensions, :policies, :translations, :addresses, :web_requests, :web_responses, :properties

    def initialize(schema: nil, version: nil, guid: nil, run_guid: nil, conversion: nil, graphs: [], externalized_properties: nil, artifacts: nil, invocations: [], logical_locations: [], thread_flow_locations: [], results: [], taxonomies: [], driver: nil, extensions: [], policies: [], translations: [], addresses: [], web_requests: [], web_responses: [], properties: nil)
      @schema = schema
      @version = version
      @guid = guid
      @run_guid = run_guid
      @conversion = conversion
      @graphs = graphs
      @externalized_properties = externalized_properties
      @artifacts = artifacts
      @invocations = invocations
      @logical_locations = logical_locations
      @thread_flow_locations = thread_flow_locations
      @results = results
      @taxonomies = taxonomies
      @driver = driver
      @extensions = extensions
      @policies = policies
      @translations = translations
      @addresses = addresses
      @web_requests = web_requests
      @web_responses = web_responses
      @properties = properties
    end

    def to_h
      h = {}
      h["schema"] = @schema unless @schema.nil?
      h["version"] = @version&.to_s unless @version.nil?
      h["guid"] = @guid unless @guid.nil?
      h["runGuid"] = @run_guid unless @run_guid.nil?
      h["conversion"] = @conversion&.to_h unless @conversion.nil?
      h["graphs"] = @graphs&.map(&:to_h) if @graphs&.any?
      h["externalizedProperties"] = @externalized_properties unless @externalized_properties.nil?
      h["artifacts"] = @artifacts&.map(&:to_h) if @artifacts&.any?
      h["invocations"] = @invocations&.map(&:to_h) if @invocations&.any?
      h["logicalLocations"] = @logical_locations&.map(&:to_h) if @logical_locations&.any?
      h["threadFlowLocations"] = @thread_flow_locations&.map(&:to_h) if @thread_flow_locations&.any?
      h["results"] = @results&.map(&:to_h) if @results&.any?
      h["taxonomies"] = @taxonomies&.map(&:to_h) if @taxonomies&.any?
      h["driver"] = @driver&.to_h unless @driver.nil?
      h["extensions"] = @extensions&.map(&:to_h) if @extensions&.any?
      h["policies"] = @policies&.map(&:to_h) if @policies&.any?
      h["translations"] = @translations&.map(&:to_h) if @translations&.any?
      h["addresses"] = @addresses&.map(&:to_h) if @addresses&.any?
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
        schema: h["schema"],
        version: h["version"],
        guid: h["guid"],
        run_guid: h["runGuid"],
        conversion: Conversion.from_hash(h["conversion"]),
        graphs: h["graphs"]&.map { |v| Graph.from_hash(v) } || [],
        externalized_properties: h["externalizedProperties"],
        artifacts: h["artifacts"]&.map { |v| Artifact.from_hash(v) },
        invocations: h["invocations"]&.map { |v| Invocation.from_hash(v) } || [],
        logical_locations: h["logicalLocations"]&.map { |v| LogicalLocation.from_hash(v) } || [],
        thread_flow_locations: h["threadFlowLocations"]&.map { |v| ThreadFlowLocation.from_hash(v) } || [],
        results: h["results"]&.map { |v| Result.from_hash(v) } || [],
        taxonomies: h["taxonomies"]&.map { |v| ToolComponent.from_hash(v) } || [],
        driver: ToolComponent.from_hash(h["driver"]),
        extensions: h["extensions"]&.map { |v| ToolComponent.from_hash(v) } || [],
        policies: h["policies"]&.map { |v| ToolComponent.from_hash(v) } || [],
        translations: h["translations"]&.map { |v| ToolComponent.from_hash(v) } || [],
        addresses: h["addresses"]&.map { |v| Address.from_hash(v) } || [],
        web_requests: h["webRequests"]&.map { |v| WebRequest.from_hash(v) } || [],
        web_responses: h["webResponses"]&.map { |v| WebResponse.from_hash(v) } || [],
        properties: h["properties"]
      )
    end

    def ==(other)
      return false unless other.is_a?(ExternalProperties)
      @schema == other.schema && @version == other.version && @guid == other.guid && @run_guid == other.run_guid && @conversion == other.conversion && @graphs == other.graphs && @externalized_properties == other.externalized_properties && @artifacts == other.artifacts && @invocations == other.invocations && @logical_locations == other.logical_locations && @thread_flow_locations == other.thread_flow_locations && @results == other.results && @taxonomies == other.taxonomies && @driver == other.driver && @extensions == other.extensions && @policies == other.policies && @translations == other.translations && @addresses == other.addresses && @web_requests == other.web_requests && @web_responses == other.web_responses && @properties == other.properties
    end

    alias eql? ==

    def hash
      [@schema, @version, @guid, @run_guid, @conversion, @graphs, @externalized_properties, @artifacts, @invocations, @logical_locations, @thread_flow_locations, @results, @taxonomies, @driver, @extensions, @policies, @translations, @addresses, @web_requests, @web_responses, @properties].hash
    end
  end
end
