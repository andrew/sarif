# frozen_string_literal: true

module Sarif
  # A set of threadFlows which together describe a pattern of code execution relevant to detecting a result.
  class CodeFlow
    attr_accessor :message, :thread_flows, :properties

    def initialize(message: nil, thread_flows:, properties: nil)
      @message = message
      @thread_flows = thread_flows
      @properties = properties
    end

    def to_h
      h = {}
      h["message"] = @message&.to_h unless @message.nil?
      h["threadFlows"] = @thread_flows&.map(&:to_h)
      h["properties"] = @properties unless @properties.nil?
      h
    end

    def to_json(pretty: false)
      pretty ? JSON.pretty_generate(to_h) : JSON.generate(to_h)
    end

    def self.from_hash(h)
      return nil if h.nil?
      new(
        message: Message.from_hash(h["message"]),
        thread_flows: h["threadFlows"]&.map { |v| ThreadFlow.from_hash(v) },
        properties: h["properties"]
      )
    end

    def ==(other)
      return false unless other.is_a?(CodeFlow)
      @message == other.message && @thread_flows == other.thread_flows && @properties == other.properties
    end

    alias eql? ==

    def hash
      [@message, @thread_flows, @properties].hash
    end
  end
end
