# frozen_string_literal: true

module Sarif
  # Metadata that describes a specific report produced by the tool, as part of the analysis it provides or its runtime reporting.
  class ReportingDescriptor
    attr_accessor :id, :deprecated_ids, :guid, :deprecated_guids, :name, :deprecated_names, :short_description, :full_description, :message_strings, :default_configuration, :help_uri, :help, :relationships, :properties

    def initialize(id:, deprecated_ids: nil, guid: nil, deprecated_guids: nil, name: nil, deprecated_names: nil, short_description: nil, full_description: nil, message_strings: nil, default_configuration: nil, help_uri: nil, help: nil, relationships: [], properties: nil)
      @id = id
      @deprecated_ids = deprecated_ids
      @guid = guid
      @deprecated_guids = deprecated_guids
      @name = name
      @deprecated_names = deprecated_names
      @short_description = short_description
      @full_description = full_description
      @message_strings = message_strings
      @default_configuration = default_configuration
      @help_uri = help_uri
      @help = help
      @relationships = relationships
      @properties = properties
    end

    def to_h
      h = {}
      h["id"] = @id
      h["deprecatedIds"] = @deprecated_ids if @deprecated_ids&.any?
      h["guid"] = @guid unless @guid.nil?
      h["deprecatedGuids"] = @deprecated_guids if @deprecated_guids&.any?
      h["name"] = @name unless @name.nil?
      h["deprecatedNames"] = @deprecated_names if @deprecated_names&.any?
      h["shortDescription"] = @short_description&.to_h unless @short_description.nil?
      h["fullDescription"] = @full_description&.to_h unless @full_description.nil?
      h["messageStrings"] = @message_strings unless @message_strings.nil?
      h["defaultConfiguration"] = @default_configuration&.to_h unless @default_configuration.nil?
      h["helpUri"] = @help_uri unless @help_uri.nil?
      h["help"] = @help&.to_h unless @help.nil?
      h["relationships"] = @relationships&.map(&:to_h) if @relationships&.any?
      h["properties"] = @properties unless @properties.nil?
      h
    end

    def to_json(pretty: false)
      pretty ? JSON.pretty_generate(to_h) : JSON.generate(to_h)
    end

    def self.from_hash(h)
      return nil if h.nil?
      new(
        id: h["id"],
        deprecated_ids: h["deprecatedIds"],
        guid: h["guid"],
        deprecated_guids: h["deprecatedGuids"],
        name: h["name"],
        deprecated_names: h["deprecatedNames"],
        short_description: MultiformatMessageString.from_hash(h["shortDescription"]),
        full_description: MultiformatMessageString.from_hash(h["fullDescription"]),
        message_strings: h["messageStrings"],
        default_configuration: ReportingConfiguration.from_hash(h["defaultConfiguration"]),
        help_uri: h["helpUri"],
        help: MultiformatMessageString.from_hash(h["help"]),
        relationships: h["relationships"]&.map { |v| ReportingDescriptorRelationship.from_hash(v) } || [],
        properties: h["properties"]
      )
    end

    def ==(other)
      return false unless other.is_a?(ReportingDescriptor)
      @id == other.id && @deprecated_ids == other.deprecated_ids && @guid == other.guid && @deprecated_guids == other.deprecated_guids && @name == other.name && @deprecated_names == other.deprecated_names && @short_description == other.short_description && @full_description == other.full_description && @message_strings == other.message_strings && @default_configuration == other.default_configuration && @help_uri == other.help_uri && @help == other.help && @relationships == other.relationships && @properties == other.properties
    end

    alias eql? ==

    def hash
      [@id, @deprecated_ids, @guid, @deprecated_guids, @name, @deprecated_names, @short_description, @full_description, @message_strings, @default_configuration, @help_uri, @help, @relationships, @properties].hash
    end
  end
end
