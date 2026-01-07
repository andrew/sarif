# frozen_string_literal: true

module Sarif
  # An artifact relevant to a result.
  class Attachment
    attr_accessor :description, :artifact_location, :regions, :rectangles, :properties

    def initialize(description: nil, artifact_location:, regions: [], rectangles: [], properties: nil)
      @description = description
      @artifact_location = artifact_location
      @regions = regions
      @rectangles = rectangles
      @properties = properties
    end

    def to_h
      h = {}
      h["description"] = @description&.to_h unless @description.nil?
      h["artifactLocation"] = @artifact_location&.to_h
      h["regions"] = @regions&.map(&:to_h) if @regions&.any?
      h["rectangles"] = @rectangles&.map(&:to_h) if @rectangles&.any?
      h["properties"] = @properties unless @properties.nil?
      h
    end

    def to_json(pretty: false)
      pretty ? JSON.pretty_generate(to_h) : JSON.generate(to_h)
    end

    def self.from_hash(h)
      return nil if h.nil?
      new(
        description: Message.from_hash(h["description"]),
        artifact_location: ArtifactLocation.from_hash(h["artifactLocation"]),
        regions: h["regions"]&.map { |v| Region.from_hash(v) } || [],
        rectangles: h["rectangles"]&.map { |v| Rectangle.from_hash(v) } || [],
        properties: h["properties"]
      )
    end

    def ==(other)
      return false unless other.is_a?(Attachment)
      @description == other.description && @artifact_location == other.artifact_location && @regions == other.regions && @rectangles == other.rectangles && @properties == other.properties
    end

    alias eql? ==

    def hash
      [@description, @artifact_location, @regions, @rectangles, @properties].hash
    end
  end
end
