# frozen_string_literal: true

module Sarif
  # A location within a programming artifact.
  class Location
    attr_accessor :id, :physical_location, :logical_locations, :message, :annotations, :relationships, :properties

    def initialize(id: -1, physical_location: nil, logical_locations: [], message: nil, annotations: [], relationships: [], properties: nil)
      @id = id
      @physical_location = physical_location
      @logical_locations = logical_locations
      @message = message
      @annotations = annotations
      @relationships = relationships
      @properties = properties
    end

    def to_h
      h = {}
      h["id"] = @id if @id && @id != -1
      h["physicalLocation"] = @physical_location&.to_h unless @physical_location.nil?
      h["logicalLocations"] = @logical_locations&.map(&:to_h) if @logical_locations&.any?
      h["message"] = @message&.to_h unless @message.nil?
      h["annotations"] = @annotations&.map(&:to_h) if @annotations&.any?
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
        id: h["id"] || -1,
        physical_location: PhysicalLocation.from_hash(h["physicalLocation"]),
        logical_locations: h["logicalLocations"]&.map { |v| LogicalLocation.from_hash(v) } || [],
        message: Message.from_hash(h["message"]),
        annotations: h["annotations"]&.map { |v| Region.from_hash(v) } || [],
        relationships: h["relationships"]&.map { |v| LocationRelationship.from_hash(v) } || [],
        properties: h["properties"]
      )
    end

    def ==(other)
      return false unless other.is_a?(Location)
      @id == other.id && @physical_location == other.physical_location && @logical_locations == other.logical_locations && @message == other.message && @annotations == other.annotations && @relationships == other.relationships && @properties == other.properties
    end

    alias eql? ==

    def hash
      [@id, @physical_location, @logical_locations, @message, @annotations, @relationships, @properties].hash
    end
  end
end
