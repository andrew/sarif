# frozen_string_literal: true

module Sarif
  # Encapsulates a message intended to be read by the end user.
  class Message
    attr_accessor :text, :markdown, :id, :arguments, :properties

    def initialize(text: nil, markdown: nil, id: nil, arguments: [], properties: nil)
      @text = text
      @markdown = markdown
      @id = id
      @arguments = arguments
      @properties = properties
    end

    def to_h
      h = {}
      h["text"] = @text unless @text.nil?
      h["markdown"] = @markdown unless @markdown.nil?
      h["id"] = @id unless @id.nil?
      h["arguments"] = @arguments if @arguments&.any?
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
        id: h["id"],
        arguments: h["arguments"] || [],
        properties: h["properties"]
      )
    end

    def ==(other)
      return false unless other.is_a?(Message)
      @text == other.text && @markdown == other.markdown && @id == other.id && @arguments == other.arguments && @properties == other.properties
    end

    alias eql? ==

    def hash
      [@text, @markdown, @id, @arguments, @properties].hash
    end
  end
end
