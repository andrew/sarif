# frozen_string_literal: true

module Sarif
  # A physical location relevant to a result. Specifies a reference to a programming artifact together with a range of bytes or characters within that artifact.
  class PhysicalLocation
    attr_accessor :address, :artifact_location, :region, :context_region, :properties

    def initialize(address: nil, artifact_location: nil, region: nil, context_region: nil, properties: nil)
      @address = address
      @artifact_location = artifact_location
      @region = region
      @context_region = context_region
      @properties = properties
    end

    def to_h
      h = {}
      h["address"] = @address&.to_h unless @address.nil?
      h["artifactLocation"] = @artifact_location&.to_h unless @artifact_location.nil?
      h["region"] = @region&.to_h unless @region.nil?
      h["contextRegion"] = @context_region&.to_h unless @context_region.nil?
      h["properties"] = @properties unless @properties.nil?
      h
    end

    def to_json(pretty: false)
      pretty ? JSON.pretty_generate(to_h) : JSON.generate(to_h)
    end

    def self.from_hash(h)
      return nil if h.nil?
      new(
        address: Address.from_hash(h["address"]),
        artifact_location: ArtifactLocation.from_hash(h["artifactLocation"]),
        region: Region.from_hash(h["region"]),
        context_region: Region.from_hash(h["contextRegion"]),
        properties: h["properties"]
      )
    end

    def ==(other)
      return false unless other.is_a?(PhysicalLocation)
      @address == other.address && @artifact_location == other.artifact_location && @region == other.region && @context_region == other.context_region && @properties == other.properties
    end

    alias eql? ==

    def hash
      [@address, @artifact_location, @region, @context_region, @properties].hash
    end
  end
end
