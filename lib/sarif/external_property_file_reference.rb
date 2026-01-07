# frozen_string_literal: true

module Sarif
  # Contains information that enables a SARIF consumer to locate the external property file that contains the value of an externalized property associated with the run.
  class ExternalPropertyFileReference
    attr_accessor :location, :guid, :item_count, :properties

    def initialize(location: nil, guid: nil, item_count: -1, properties: nil)
      @location = location
      @guid = guid
      @item_count = item_count
      @properties = properties
    end

    def to_h
      h = {}
      h["location"] = @location&.to_h unless @location.nil?
      h["guid"] = @guid unless @guid.nil?
      h["itemCount"] = @item_count if @item_count && @item_count != -1
      h["properties"] = @properties unless @properties.nil?
      h
    end

    def to_json(pretty: false)
      pretty ? JSON.pretty_generate(to_h) : JSON.generate(to_h)
    end

    def self.from_hash(h)
      return nil if h.nil?
      new(
        location: ArtifactLocation.from_hash(h["location"]),
        guid: h["guid"],
        item_count: h["itemCount"] || -1,
        properties: h["properties"]
      )
    end

    def ==(other)
      return false unless other.is_a?(ExternalPropertyFileReference)
      @location == other.location && @guid == other.guid && @item_count == other.item_count && @properties == other.properties
    end

    alias eql? ==

    def hash
      [@location, @guid, @item_count, @properties].hash
    end
  end
end
