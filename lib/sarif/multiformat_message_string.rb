# frozen_string_literal: true

module Sarif
  # A message string or message format string rendered in multiple formats.
  class MultiformatMessageString
    attr_accessor :text, :markdown, :properties

    def initialize(text:, markdown: nil, properties: nil)
      @text = text
      @markdown = markdown
      @properties = properties
    end

    def to_h
      h = {}
      h["text"] = @text
      h["markdown"] = @markdown unless @markdown.nil?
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
        markdown: h["markdown"],
        properties: h["properties"]
      )
    end

    def ==(other)
      return false unless other.is_a?(MultiformatMessageString)
      @text == other.text && @markdown == other.markdown && @properties == other.properties
    end

    alias eql? ==

    def hash
      [@text, @markdown, @properties].hash
    end
  end
end
