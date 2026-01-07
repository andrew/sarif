# frozen_string_literal: true

module Sarif
  # Describes a runtime exception encountered during the execution of an analysis tool.
  class Exception
    attr_accessor :kind, :message, :stack, :inner_exceptions, :properties

    def initialize(kind: nil, message: nil, stack: nil, inner_exceptions: [], properties: nil)
      @kind = kind
      @message = message
      @stack = stack
      @inner_exceptions = inner_exceptions
      @properties = properties
    end

    def to_h
      h = {}
      h["kind"] = @kind unless @kind.nil?
      h["message"] = @message unless @message.nil?
      h["stack"] = @stack&.to_h unless @stack.nil?
      h["innerExceptions"] = @inner_exceptions&.map(&:to_h) if @inner_exceptions&.any?
      h["properties"] = @properties unless @properties.nil?
      h
    end

    def to_json(pretty: false)
      pretty ? JSON.pretty_generate(to_h) : JSON.generate(to_h)
    end

    def self.from_hash(h)
      return nil if h.nil?
      new(
        kind: h["kind"],
        message: h["message"],
        stack: Stack.from_hash(h["stack"]),
        inner_exceptions: h["innerExceptions"]&.map { |v| Exception.from_hash(v) } || [],
        properties: h["properties"]
      )
    end

    def ==(other)
      return false unless other.is_a?(Exception)
      @kind == other.kind && @message == other.message && @stack == other.stack && @inner_exceptions == other.inner_exceptions && @properties == other.properties
    end

    alias eql? ==

    def hash
      [@kind, @message, @stack, @inner_exceptions, @properties].hash
    end
  end
end
