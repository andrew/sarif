# frozen_string_literal: true

module Sarif
  # Information about how to locate a relevant reporting descriptor.
  class ReportingDescriptorReference
    attr_accessor :id, :index, :guid, :tool_component, :properties

    def initialize(id: nil, index: -1, guid: nil, tool_component: nil, properties: nil)
      @id = id
      @index = index
      @guid = guid
      @tool_component = tool_component
      @properties = properties
    end

    def to_h
      h = {}
      h["id"] = @id unless @id.nil?
      h["index"] = @index if @index && @index != -1
      h["guid"] = @guid unless @guid.nil?
      h["toolComponent"] = @tool_component&.to_h unless @tool_component.nil?
      h["properties"] = @properties unless @properties.nil?
      h
    end

    def to_json(pretty: false)
      pretty ? JSON.pretty_generate(to_h) : JSON.generate(to_h)
    end

    def self.from_hash(h)
      return nil if h.nil?
      new(
        id: h["id"],
        index: h["index"] || -1,
        guid: h["guid"],
        tool_component: ToolComponentReference.from_hash(h["toolComponent"]),
        properties: h["properties"]
      )
    end

    def ==(other)
      return false unless other.is_a?(ReportingDescriptorReference)
      @id == other.id && @index == other.index && @guid == other.guid && @tool_component == other.tool_component && @properties == other.properties
    end

    alias eql? ==

    def hash
      [@id, @index, @guid, @tool_component, @properties].hash
    end
  end
end
