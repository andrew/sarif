# frozen_string_literal: true

module Sarif
  # Identifies a particular toolComponent object, either the driver or an extension.
  class ToolComponentReference
    attr_accessor :name, :index, :guid, :properties

    def initialize(name: nil, index: -1, guid: nil, properties: nil)
      @name = name
      @index = index
      @guid = guid
      @properties = properties
    end

    def to_h
      h = {}
      h["name"] = @name unless @name.nil?
      h["index"] = @index if @index && @index != -1
      h["guid"] = @guid unless @guid.nil?
      h["properties"] = @properties unless @properties.nil?
      h
    end

    def to_json(pretty: false)
      pretty ? JSON.pretty_generate(to_h) : JSON.generate(to_h)
    end

    def self.from_hash(h)
      return nil if h.nil?
      new(
        name: h["name"],
        index: h["index"] || -1,
        guid: h["guid"],
        properties: h["properties"]
      )
    end

    def ==(other)
      return false unless other.is_a?(ToolComponentReference)
      @name == other.name && @index == other.index && @guid == other.guid && @properties == other.properties
    end

    alias eql? ==

    def hash
      [@name, @index, @guid, @properties].hash
    end
  end
end
