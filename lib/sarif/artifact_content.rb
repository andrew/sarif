# frozen_string_literal: true

module Sarif
  # Represents the contents of an artifact.
  class ArtifactContent
    attr_accessor :text, :binary, :rendered, :properties

    def initialize(text: nil, binary: nil, rendered: nil, properties: nil)
      @text = text
      @binary = binary
      @rendered = rendered
      @properties = properties
    end

    def to_h
      h = {}
      h["text"] = @text unless @text.nil?
      h["binary"] = @binary unless @binary.nil?
      h["rendered"] = @rendered&.to_h unless @rendered.nil?
      h["properties"] = @properties unless @properties.nil?
      h
    end

    def to_json(pretty: false)
      pretty ? JSON.pretty_generate(to_h) : JSON.generate(to_h)
    end

    def self.from_hash(h)
      return nil if h.nil?
      new(
        text: h["text"],
        binary: h["binary"],
        rendered: MultiformatMessageString.from_hash(h["rendered"]),
        properties: h["properties"]
      )
    end

    def ==(other)
      return false unless other.is_a?(ArtifactContent)
      @text == other.text && @binary == other.binary && @rendered == other.rendered && @properties == other.properties
    end

    alias eql? ==

    def hash
      [@text, @binary, @rendered, @properties].hash
    end
  end
end
