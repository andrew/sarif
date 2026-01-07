# frozen_string_literal: true

module Sarif
  # A function call within a stack trace.
  class StackFrame
    attr_accessor :location, :module_name, :thread_id, :parameters, :properties

    def initialize(location: nil, module_name: nil, thread_id: nil, parameters: [], properties: nil)
      @location = location
      @module_name = module_name
      @thread_id = thread_id
      @parameters = parameters
      @properties = properties
    end

    def to_h
      h = {}
      h["location"] = @location&.to_h unless @location.nil?
      h["module"] = @module_name unless @module_name.nil?
      h["threadId"] = @thread_id unless @thread_id.nil?
      h["parameters"] = @parameters if @parameters&.any?
      h["properties"] = @properties unless @properties.nil?
      h
    end

    def to_json(pretty: false)
      pretty ? JSON.pretty_generate(to_h) : JSON.generate(to_h)
    end

    def self.from_hash(h)
      return nil if h.nil?
      new(
        location: Location.from_hash(h["location"]),
        module_name: h["module"],
        thread_id: h["threadId"],
        parameters: h["parameters"] || [],
        properties: h["properties"]
      )
    end

    def ==(other)
      return false unless other.is_a?(StackFrame)
      @location == other.location && @module_name == other.module_name && @thread_id == other.thread_id && @parameters == other.parameters && @properties == other.properties
    end

    alias eql? ==

    def hash
      [@location, @module_name, @thread_id, @parameters, @properties].hash
    end
  end
end
