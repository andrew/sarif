# frozen_string_literal: true

module Sarif
  # Defines locations of special significance to SARIF consumers.
  class SpecialLocations
    attr_accessor :display_base, :properties

    def initialize(display_base: nil, properties: nil)
      @display_base = display_base
      @properties = properties
    end

    def to_h
      h = {}
      h["displayBase"] = @display_base&.to_h unless @display_base.nil?
      h["properties"] = @properties unless @properties.nil?
      h
    end

    def to_json(pretty: false)
      pretty ? JSON.pretty_generate(to_h) : JSON.generate(to_h)
    end

    def self.from_hash(h)
      return nil if h.nil?
      new(
        display_base: ArtifactLocation.from_hash(h["displayBase"]),
        properties: h["properties"]
      )
    end

    def ==(other)
      return false unless other.is_a?(SpecialLocations)
      @display_base == other.display_base && @properties == other.properties
    end

    alias eql? ==

    def hash
      [@display_base, @properties].hash
    end
  end
end
