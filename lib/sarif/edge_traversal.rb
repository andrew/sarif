# frozen_string_literal: true

module Sarif
  # Represents the traversal of a single edge during a graph traversal.
  class EdgeTraversal
    attr_accessor :edge_id, :message, :final_state, :step_over_edge_count, :properties

    def initialize(edge_id:, message: nil, final_state: nil, step_over_edge_count: nil, properties: nil)
      @edge_id = edge_id
      @message = message
      @final_state = final_state
      @step_over_edge_count = step_over_edge_count
      @properties = properties
    end

    def to_h
      h = {}
      h["edgeId"] = @edge_id
      h["message"] = @message&.to_h unless @message.nil?
      h["finalState"] = @final_state unless @final_state.nil?
      h["stepOverEdgeCount"] = @step_over_edge_count unless @step_over_edge_count.nil?
      h["properties"] = @properties unless @properties.nil?
      h
    end

    def to_json(pretty: false)
      pretty ? JSON.pretty_generate(to_h) : JSON.generate(to_h)
    end

    def self.from_hash(h)
      return nil if h.nil?
      new(
        edge_id: h["edgeId"],
        message: Message.from_hash(h["message"]),
        final_state: h["finalState"],
        step_over_edge_count: h["stepOverEdgeCount"],
        properties: h["properties"]
      )
    end

    def ==(other)
      return false unless other.is_a?(EdgeTraversal)
      @edge_id == other.edge_id && @message == other.message && @final_state == other.final_state && @step_over_edge_count == other.step_over_edge_count && @properties == other.properties
    end

    alias eql? ==

    def hash
      [@edge_id, @message, @final_state, @step_over_edge_count, @properties].hash
    end
  end
end
