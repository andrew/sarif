# frozen_string_literal: true

module Sarif
  # Describes a sequence of code locations that specify a path through a single thread of execution such as an operating system or fiber.
  class ThreadFlow
    attr_accessor :id, :message, :initial_state, :immutable_state, :locations, :properties

    def initialize(id: nil, message: nil, initial_state: nil, immutable_state: nil, locations:, properties: nil)
      @id = id
      @message = message
      @initial_state = initial_state
      @immutable_state = immutable_state
      @locations = locations
      @properties = properties
    end

    def to_h
      h = {}
      h["id"] = @id unless @id.nil?
      h["message"] = @message&.to_h unless @message.nil?
      h["initialState"] = @initial_state unless @initial_state.nil?
      h["immutableState"] = @immutable_state unless @immutable_state.nil?
      h["locations"] = @locations&.map(&:to_h)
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
        message: Message.from_hash(h["message"]),
        initial_state: h["initialState"],
        immutable_state: h["immutableState"],
        locations: h["locations"]&.map { |v| ThreadFlowLocation.from_hash(v) },
        properties: h["properties"]
      )
    end

    def ==(other)
      return false unless other.is_a?(ThreadFlow)
      @id == other.id && @message == other.message && @initial_state == other.initial_state && @immutable_state == other.immutable_state && @locations == other.locations && @properties == other.properties
    end

    alias eql? ==

    def hash
      [@id, @message, @initial_state, @immutable_state, @locations, @properties].hash
    end
  end
end
