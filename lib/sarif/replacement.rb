# frozen_string_literal: true

module Sarif
  # The replacement of a single region of an artifact.
  class Replacement
    attr_accessor :deleted_region, :inserted_content, :properties

    def initialize(deleted_region:, inserted_content: nil, properties: nil)
      @deleted_region = deleted_region
      @inserted_content = inserted_content
      @properties = properties
    end

    def to_h
      h = {}
      h["deletedRegion"] = @deleted_region&.to_h
      h["insertedContent"] = @inserted_content&.to_h unless @inserted_content.nil?
      h["properties"] = @properties unless @properties.nil?
      h
    end

    def to_json(pretty: false)
      pretty ? JSON.pretty_generate(to_h) : JSON.generate(to_h)
    end

    def self.from_hash(h)
      return nil if h.nil?
      new(
        deleted_region: Region.from_hash(h["deletedRegion"]),
        inserted_content: ArtifactContent.from_hash(h["insertedContent"]),
        properties: h["properties"]
      )
    end

    def ==(other)
      return false unless other.is_a?(Replacement)
      @deleted_region == other.deleted_region && @inserted_content == other.inserted_content && @properties == other.properties
    end

    alias eql? ==

    def hash
      [@deleted_region, @inserted_content, @properties].hash
    end
  end
end
