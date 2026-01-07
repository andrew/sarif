# frozen_string_literal: true

module Sarif
  # Represents a directed edge in a graph.
  class Edge
    attr_accessor :id, :label, :source_node_id, :target_node_id, :properties

    def initialize(id:, label: nil, source_node_id:, target_node_id:, properties: nil)
      @id = id
      @label = label
      @source_node_id = source_node_id
      @target_node_id = target_node_id
      @properties = properties
    end

    def to_h
      h = {}
      h["id"] = @id
      h["label"] = @label&.to_h unless @label.nil?
      h["sourceNodeId"] = @source_node_id
      h["targetNodeId"] = @target_node_id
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
        source_node_id: h["sourceNodeId"],
        target_node_id: h["targetNodeId"],
        properties: h["properties"]
      )
    end

    def ==(other)
      return false unless other.is_a?(Edge)
      @id == other.id && @label == other.label && @source_node_id == other.source_node_id && @target_node_id == other.target_node_id && @properties == other.properties
    end

    alias eql? ==

    def hash
      [@id, @label, @source_node_id, @target_node_id, @properties].hash
    end
  end
end
