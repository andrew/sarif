# frozen_string_literal: true

module Sarif
  # Specifies the location of an artifact.
  class ArtifactLocation
    attr_accessor :uri, :uri_base_id, :index, :description, :properties

    def initialize(uri: nil, uri_base_id: nil, index: -1, description: nil, properties: nil)
      @uri = uri
      @uri_base_id = uri_base_id
      @index = index
      @description = description
      @properties = properties
    end

    def to_h
      h = {}
      h["uri"] = @uri unless @uri.nil?
      h["uriBaseId"] = @uri_base_id unless @uri_base_id.nil?
      h["index"] = @index if @index && @index != -1
      h["description"] = @description&.to_h unless @description.nil?
      h["properties"] = @properties unless @properties.nil?
      h
    end

    def to_json(pretty: false)
      pretty ? JSON.pretty_generate(to_h) : JSON.generate(to_h)
    end

    def self.from_hash(h)
      return nil if h.nil?
      new(
        uri: h["uri"],
        uri_base_id: h["uriBaseId"],
        index: h["index"] || -1,
        description: Message.from_hash(h["description"]),
        properties: h["properties"]
      )
    end

    def ==(other)
      return false unless other.is_a?(ArtifactLocation)
      @uri == other.uri && @uri_base_id == other.uri_base_id && @index == other.index && @description == other.description && @properties == other.properties
    end

    alias eql? ==

    def hash
      [@uri, @uri_base_id, @index, @description, @properties].hash
    end
  end
end
