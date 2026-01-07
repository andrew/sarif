# frozen_string_literal: true

module Sarif
  # A call stack that is relevant to a result.
  class Stack
    attr_accessor :message, :frames, :properties

    def initialize(message: nil, frames:, properties: nil)
      @message = message
      @frames = frames
      @properties = properties
    end

    def to_h
      h = {}
      h["message"] = @message&.to_h unless @message.nil?
      h["frames"] = @frames&.map(&:to_h)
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
        frames: h["frames"]&.map { |v| StackFrame.from_hash(v) },
        properties: h["properties"]
      )
    end

    def ==(other)
      return false unless other.is_a?(Stack)
      @message == other.message && @frames == other.frames && @properties == other.properties
    end

    alias eql? ==

    def hash
      [@message, @frames, @properties].hash
    end
  end
end
