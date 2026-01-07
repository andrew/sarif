# frozen_string_literal: true

module Sarif
  # Represents a path through a graph.
  class GraphTraversal
    attr_accessor :run_graph_index, :result_graph_index, :description, :initial_state, :immutable_state, :edge_traversals, :properties

    def initialize(run_graph_index: -1, result_graph_index: -1, description: nil, initial_state: nil, immutable_state: nil, edge_traversals: [], properties: nil)
      @run_graph_index = run_graph_index
      @result_graph_index = result_graph_index
      @description = description
      @initial_state = initial_state
      @immutable_state = immutable_state
      @edge_traversals = edge_traversals
      @properties = properties
    end

    def to_h
      h = {}
      h["runGraphIndex"] = @run_graph_index if @run_graph_index && @run_graph_index != -1
      h["resultGraphIndex"] = @result_graph_index if @result_graph_index && @result_graph_index != -1
      h["description"] = @description&.to_h unless @description.nil?
      h["initialState"] = @initial_state unless @initial_state.nil?
      h["immutableState"] = @immutable_state unless @immutable_state.nil?
      h["edgeTraversals"] = @edge_traversals&.map(&:to_h) if @edge_traversals&.any?
      h["properties"] = @properties unless @properties.nil?
      h
    end

    def to_json(pretty: false)
      pretty ? JSON.pretty_generate(to_h) : JSON.generate(to_h)
    end

    def self.from_hash(h)
      return nil if h.nil?
      new(
        run_graph_index: h["runGraphIndex"] || -1,
        result_graph_index: h["resultGraphIndex"] || -1,
        description: Message.from_hash(h["description"]),
        initial_state: h["initialState"],
        immutable_state: h["immutableState"],
        edge_traversals: h["edgeTraversals"]&.map { |v| EdgeTraversal.from_hash(v) } || [],
        properties: h["properties"]
      )
    end

    def ==(other)
      return false unless other.is_a?(GraphTraversal)
      @run_graph_index == other.run_graph_index && @result_graph_index == other.result_graph_index && @description == other.description && @initial_state == other.initial_state && @immutable_state == other.immutable_state && @edge_traversals == other.edge_traversals && @properties == other.properties
    end

    alias eql? ==

    def hash
      [@run_graph_index, @result_graph_index, @description, @initial_state, @immutable_state, @edge_traversals, @properties].hash
    end
  end
end
