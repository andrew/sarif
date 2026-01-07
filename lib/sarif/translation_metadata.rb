# frozen_string_literal: true

module Sarif
  # Provides additional metadata related to translation.
  class TranslationMetadata
    attr_accessor :name, :full_name, :short_description, :full_description, :download_uri, :information_uri, :properties

    def initialize(name:, full_name: nil, short_description: nil, full_description: nil, download_uri: nil, information_uri: nil, properties: nil)
      @name = name
      @full_name = full_name
      @short_description = short_description
      @full_description = full_description
      @download_uri = download_uri
      @information_uri = information_uri
      @properties = properties
    end

    def to_h
      h = {}
      h["name"] = @name
      h["fullName"] = @full_name unless @full_name.nil?
      h["shortDescription"] = @short_description&.to_h unless @short_description.nil?
      h["fullDescription"] = @full_description&.to_h unless @full_description.nil?
      h["downloadUri"] = @download_uri unless @download_uri.nil?
      h["informationUri"] = @information_uri unless @information_uri.nil?
      h["properties"] = @properties unless @properties.nil?
      h
    end

    def to_json(pretty: false)
      pretty ? JSON.pretty_generate(to_h) : JSON.generate(to_h)
    end

    def self.from_hash(h)
      return nil if h.nil?
      new(
        name: h["name"],
        full_name: h["fullName"],
        short_description: MultiformatMessageString.from_hash(h["shortDescription"]),
        full_description: MultiformatMessageString.from_hash(h["fullDescription"]),
        download_uri: h["downloadUri"],
        information_uri: h["informationUri"],
        properties: h["properties"]
      )
    end

    def ==(other)
      return false unless other.is_a?(TranslationMetadata)
      @name == other.name && @full_name == other.full_name && @short_description == other.short_description && @full_description == other.full_description && @download_uri == other.download_uri && @information_uri == other.information_uri && @properties == other.properties
    end

    alias eql? ==

    def hash
      [@name, @full_name, @short_description, @full_description, @download_uri, @information_uri, @properties].hash
    end
  end
end
