# frozen_string_literal: true

module Sarif
  # A region within an artifact where a result was detected.
  class Region
    attr_accessor :start_line, :start_column, :end_line, :end_column, :char_offset, :char_length, :byte_offset, :byte_length, :snippet, :message, :source_language, :properties

    def initialize(start_line: nil, start_column: nil, end_line: nil, end_column: nil, char_offset: -1, char_length: nil, byte_offset: -1, byte_length: nil, snippet: nil, message: nil, source_language: nil, properties: nil)
      @start_line = start_line
      @start_column = start_column
      @end_line = end_line
      @end_column = end_column
      @char_offset = char_offset
      @char_length = char_length
      @byte_offset = byte_offset
      @byte_length = byte_length
      @snippet = snippet
      @message = message
      @source_language = source_language
      @properties = properties
    end

    def to_h
      h = {}
      h["startLine"] = @start_line unless @start_line.nil?
      h["startColumn"] = @start_column unless @start_column.nil?
      h["endLine"] = @end_line unless @end_line.nil?
      h["endColumn"] = @end_column unless @end_column.nil?
      h["charOffset"] = @char_offset if @char_offset && @char_offset != -1
      h["charLength"] = @char_length unless @char_length.nil?
      h["byteOffset"] = @byte_offset if @byte_offset && @byte_offset != -1
      h["byteLength"] = @byte_length unless @byte_length.nil?
      h["snippet"] = @snippet&.to_h unless @snippet.nil?
      h["message"] = @message&.to_h unless @message.nil?
      h["sourceLanguage"] = @source_language unless @source_language.nil?
      h["properties"] = @properties unless @properties.nil?
      h
    end

    def to_json(pretty: false)
      pretty ? JSON.pretty_generate(to_h) : JSON.generate(to_h)
    end

    def self.from_hash(h)
      return nil if h.nil?
      new(
        start_line: h["startLine"],
        start_column: h["startColumn"],
        end_line: h["endLine"],
        end_column: h["endColumn"],
        char_offset: h["charOffset"] || -1,
        char_length: h["charLength"],
        byte_offset: h["byteOffset"] || -1,
        byte_length: h["byteLength"],
        snippet: ArtifactContent.from_hash(h["snippet"]),
        message: Message.from_hash(h["message"]),
        source_language: h["sourceLanguage"],
        properties: h["properties"]
      )
    end

    def ==(other)
      return false unless other.is_a?(Region)
      @start_line == other.start_line && @start_column == other.start_column && @end_line == other.end_line && @end_column == other.end_column && @char_offset == other.char_offset && @char_length == other.char_length && @byte_offset == other.byte_offset && @byte_length == other.byte_length && @snippet == other.snippet && @message == other.message && @source_language == other.source_language && @properties == other.properties
    end

    alias eql? ==

    def hash
      [@start_line, @start_column, @end_line, @end_column, @char_offset, @char_length, @byte_offset, @byte_length, @snippet, @message, @source_language, @properties].hash
    end
  end
end
