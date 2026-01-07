# frozen_string_literal: true

module Sarif
  # A network of nodes and directed edges that describes some aspect of the structure of the code (for example, a call graph).
  class Graph
    attr_accessor :description, :nodes, :edges, :properties

    def initialize(description: nil, nodes: [], edges: [], properties: nil)
      @description = description
      @nodes = nodes
      @edges = edges
      @properties = properties
    end

    def to_h
      h = {}
      h["description"] = @description&.to_h unless @description.nil?
      h["nodes"] = @nodes&.map(&:to_h) if @nodes&.any?
      h["edges"] = @edges&.map(&:to_h) if @edges&.any?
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
        nodes: h["nodes"]&.map { |v| Node.from_hash(v) } || [],
        edges: h["edges"]&.map { |v| Edge.from_hash(v) } || [],
        properties: h["properties"]
      )
    end

    def ==(other)
      return false unless other.is_a?(Graph)
      @description == other.description && @nodes == other.nodes && @edges == other.edges && @properties == other.properties
    end

    alias eql? ==

    def hash
      [@description, @nodes, @edges, @properties].hash
    end
  end
end
