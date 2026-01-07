# frozen_string_literal: true

module Sarif
  # Information that describes a run's identity and role within an engineering system process.
  class RunAutomationDetails
    attr_accessor :description, :id, :guid, :correlation_guid, :properties

    def initialize(description: nil, id: nil, guid: nil, correlation_guid: nil, properties: nil)
      @description = description
      @id = id
      @guid = guid
      @correlation_guid = correlation_guid
      @properties = properties
    end

    def to_h
      h = {}
      h["description"] = @description&.to_h unless @description.nil?
      h["id"] = @id unless @id.nil?
      h["guid"] = @guid unless @guid.nil?
      h["correlationGuid"] = @correlation_guid unless @correlation_guid.nil?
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
        id: h["id"],
        guid: h["guid"],
        correlation_guid: h["correlationGuid"],
        properties: h["properties"]
      )
    end

    def ==(other)
      return false unless other.is_a?(RunAutomationDetails)
      @description == other.description && @id == other.id && @guid == other.guid && @correlation_guid == other.correlation_guid && @properties == other.properties
    end

    alias eql? ==

    def hash
      [@description, @id, @guid, @correlation_guid, @properties].hash
    end
  end
end
