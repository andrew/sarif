# frozen_string_literal: true

module Sarif
  # A suppression that is relevant to a result.
  class Suppression
    attr_accessor :guid, :kind, :status, :justification, :location, :properties

    def initialize(guid: nil, kind:, status: nil, justification: nil, location: nil, properties: nil)
      @guid = guid
      @kind = kind
      @status = status
      @justification = justification
      @location = location
      @properties = properties
    end

    def to_h
      h = {}
      h["guid"] = @guid unless @guid.nil?
      h["kind"] = @kind&.to_s
      h["status"] = @status&.to_s unless @status.nil?
      h["justification"] = @justification unless @justification.nil?
      h["location"] = @location&.to_h unless @location.nil?
      h["properties"] = @properties unless @properties.nil?
      h
    end

    def to_json(pretty: false)
      pretty ? JSON.pretty_generate(to_h) : JSON.generate(to_h)
    end

    def self.from_hash(h)
      return nil if h.nil?
      new(
        guid: h["guid"],
        kind: h["kind"],
        status: h["status"],
        justification: h["justification"],
        location: Location.from_hash(h["location"]),
        properties: h["properties"]
      )
    end

    def ==(other)
      return false unless other.is_a?(Suppression)
      @guid == other.guid && @kind == other.kind && @status == other.status && @justification == other.justification && @location == other.location && @properties == other.properties
    end

    alias eql? ==

    def hash
      [@guid, @kind, @status, @justification, @location, @properties].hash
    end
  end
end
