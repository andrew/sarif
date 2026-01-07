# frozen_string_literal: true

module Sarif
  # Represents a node in a graph.
  class Node
    attr_accessor :id, :label, :location, :children, :properties

    def initialize(id:, label: nil, location: nil, children: [], properties: nil)
      @id = id
      @label = label
      @location = location
      @children = children
      @properties = properties
    end

    def to_h
      h = {}
      h["id"] = @id
      h["label"] = @label&.to_h unless @label.nil?
      h["location"] = @location&.to_h unless @location.nil?
      h["children"] = @children&.map(&:to_h) if @children&.any?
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
        label: Message.from_hash(h["label"]),
        location: Location.from_hash(h["location"]),
        children: h["children"]&.map { |v| Node.from_hash(v) } || [],
        properties: h["properties"]
      )
    end

    def ==(other)
      return false unless other.is_a?(Node)
      @id == other.id && @label == other.label && @location == other.location && @children == other.children && @properties == other.properties
    end

    alias eql? ==

    def hash
      [@id, @label, @location, @children, @properties].hash
    end
  end
end
