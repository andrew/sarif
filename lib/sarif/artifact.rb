# frozen_string_literal: true

module Sarif
  # A single artifact. In some cases, this artifact might be nested within another artifact.
  class Artifact
    attr_accessor :description, :location, :parent_index, :offset, :length, :roles, :mime_type, :contents, :encoding, :source_language, :hashes, :last_modified_time_utc, :properties

    def initialize(description: nil, location: nil, parent_index: -1, offset: nil, length: -1, roles: [], mime_type: nil, contents: nil, encoding: nil, source_language: nil, hashes: nil, last_modified_time_utc: nil, properties: nil)
      @description = description
      @location = location
      @parent_index = parent_index
      @offset = offset
      @length = length
      @roles = roles
      @mime_type = mime_type
      @contents = contents
      @encoding = encoding
      @source_language = source_language
      @hashes = hashes
      @last_modified_time_utc = last_modified_time_utc
      @properties = properties
    end

    def to_h
      h = {}
      h["description"] = @description&.to_h unless @description.nil?
      h["location"] = @location&.to_h unless @location.nil?
      h["parentIndex"] = @parent_index if @parent_index && @parent_index != -1
      h["offset"] = @offset unless @offset.nil?
      h["length"] = @length if @length && @length != -1
      h["roles"] = @roles&.map(&:to_s) if @roles&.any?
      h["mimeType"] = @mime_type unless @mime_type.nil?
      h["contents"] = @contents&.to_h unless @contents.nil?
      h["encoding"] = @encoding unless @encoding.nil?
      h["sourceLanguage"] = @source_language unless @source_language.nil?
      h["hashes"] = @hashes unless @hashes.nil?
      h["lastModifiedTimeUtc"] = @last_modified_time_utc unless @last_modified_time_utc.nil?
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
        location: ArtifactLocation.from_hash(h["location"]),
        parent_index: h["parentIndex"] || -1,
        offset: h["offset"],
        length: h["length"] || -1,
        roles: h["roles"] || [],
        mime_type: h["mimeType"],
        contents: ArtifactContent.from_hash(h["contents"]),
        encoding: h["encoding"],
        source_language: h["sourceLanguage"],
        hashes: h["hashes"],
        last_modified_time_utc: h["lastModifiedTimeUtc"],
        properties: h["properties"]
      )
    end

    def ==(other)
      return false unless other.is_a?(Artifact)
      @description == other.description && @location == other.location && @parent_index == other.parent_index && @offset == other.offset && @length == other.length && @roles == other.roles && @mime_type == other.mime_type && @contents == other.contents && @encoding == other.encoding && @source_language == other.source_language && @hashes == other.hashes && @last_modified_time_utc == other.last_modified_time_utc && @properties == other.properties
    end

    alias eql? ==

    def hash
      [@description, @location, @parent_index, @offset, @length, @roles, @mime_type, @contents, @encoding, @source_language, @hashes, @last_modified_time_utc, @properties].hash
    end
  end
end
