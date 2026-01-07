# frozen_string_literal: true

module Sarif
  # A proposed fix for the problem represented by a result object. A fix specifies a set of artifacts to modify. For each artifact, it specifies a set of bytes to remove, and provides a set of new bytes to replace them.
  class Fix
    attr_accessor :description, :artifact_changes, :properties

    def initialize(description: nil, artifact_changes:, properties: nil)
      @description = description
      @artifact_changes = artifact_changes
      @properties = properties
    end

    def to_h
      h = {}
      h["description"] = @description&.to_h unless @description.nil?
      h["artifactChanges"] = @artifact_changes&.map(&:to_h)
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
        artifact_changes: h["artifactChanges"]&.map { |v| ArtifactChange.from_hash(v) },
        properties: h["properties"]
      )
    end

    def ==(other)
      return false unless other.is_a?(Fix)
      @description == other.description && @artifact_changes == other.artifact_changes && @properties == other.properties
    end

    alias eql? ==

    def hash
      [@description, @artifact_changes, @properties].hash
    end
  end
end
