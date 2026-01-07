# frozen_string_literal: true

module Sarif
  # A change to a single artifact.
  class ArtifactChange
    attr_accessor :artifact_location, :replacements, :properties

    def initialize(artifact_location:, replacements:, properties: nil)
      @artifact_location = artifact_location
      @replacements = replacements
      @properties = properties
    end

    def to_h
      h = {}
      h["artifactLocation"] = @artifact_location&.to_h
      h["replacements"] = @replacements&.map(&:to_h)
      h["properties"] = @properties unless @properties.nil?
      h
    end

    def to_json(pretty: false)
      pretty ? JSON.pretty_generate(to_h) : JSON.generate(to_h)
    end

    def self.from_hash(h)
      return nil if h.nil?
      new(
        artifact_location: ArtifactLocation.from_hash(h["artifactLocation"]),
        replacements: h["replacements"]&.map { |v| Replacement.from_hash(v) },
        properties: h["properties"]
      )
    end

    def ==(other)
      return false unless other.is_a?(ArtifactChange)
      @artifact_location == other.artifact_location && @replacements == other.replacements && @properties == other.properties
    end

    alias eql? ==

    def hash
      [@artifact_location, @replacements, @properties].hash
    end
  end
end
