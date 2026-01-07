# frozen_string_literal: true

module Sarif
  # A location visited by an analysis tool while simulating or monitoring the execution of a program.
  class ThreadFlowLocation
    attr_accessor :index, :location, :stack, :kinds, :taxa, :module_name, :state, :nesting_level, :execution_order, :execution_time_utc, :importance, :web_request, :web_response, :properties

    def initialize(index: -1, location: nil, stack: nil, kinds: [], taxa: [], module_name: nil, state: nil, nesting_level: nil, execution_order: -1, execution_time_utc: nil, importance: "important", web_request: nil, web_response: nil, properties: nil)
      @index = index
      @location = location
      @stack = stack
      @kinds = kinds
      @taxa = taxa
      @module_name = module_name
      @state = state
      @nesting_level = nesting_level
      @execution_order = execution_order
      @execution_time_utc = execution_time_utc
      @importance = importance
      @web_request = web_request
      @web_response = web_response
      @properties = properties
    end

    def to_h
      h = {}
      h["index"] = @index if @index && @index != -1
      h["location"] = @location&.to_h unless @location.nil?
      h["stack"] = @stack&.to_h unless @stack.nil?
      h["kinds"] = @kinds if @kinds&.any?
      h["taxa"] = @taxa&.map(&:to_h) if @taxa&.any?
      h["module"] = @module_name unless @module_name.nil?
      h["state"] = @state unless @state.nil?
      h["nestingLevel"] = @nesting_level unless @nesting_level.nil?
      h["executionOrder"] = @execution_order if @execution_order && @execution_order != -1
      h["executionTimeUtc"] = @execution_time_utc unless @execution_time_utc.nil?
      h["importance"] = @importance&.to_s if @importance && @importance != "important"
      h["webRequest"] = @web_request&.to_h unless @web_request.nil?
      h["webResponse"] = @web_response&.to_h unless @web_response.nil?
      h["properties"] = @properties unless @properties.nil?
      h
    end

    def to_json(pretty: false)
      pretty ? JSON.pretty_generate(to_h) : JSON.generate(to_h)
    end

    def self.from_hash(h)
      return nil if h.nil?
      new(
        index: h["index"] || -1,
        location: Location.from_hash(h["location"]),
        stack: Stack.from_hash(h["stack"]),
        kinds: h["kinds"] || [],
        taxa: h["taxa"]&.map { |v| ReportingDescriptorReference.from_hash(v) } || [],
        module_name: h["module"],
        state: h["state"],
        nesting_level: h["nestingLevel"],
        execution_order: h["executionOrder"] || -1,
        execution_time_utc: h["executionTimeUtc"],
        importance: h["importance"] || "important",
        web_request: WebRequest.from_hash(h["webRequest"]),
        web_response: WebResponse.from_hash(h["webResponse"]),
        properties: h["properties"]
      )
    end

    def ==(other)
      return false unless other.is_a?(ThreadFlowLocation)
      @index == other.index && @location == other.location && @stack == other.stack && @kinds == other.kinds && @taxa == other.taxa && @module_name == other.module_name && @state == other.state && @nesting_level == other.nesting_level && @execution_order == other.execution_order && @execution_time_utc == other.execution_time_utc && @importance == other.importance && @web_request == other.web_request && @web_response == other.web_response && @properties == other.properties
    end

    alias eql? ==

    def hash
      [@index, @location, @stack, @kinds, @taxa, @module_name, @state, @nesting_level, @execution_order, @execution_time_utc, @importance, @web_request, @web_response, @properties].hash
    end
  end
end
