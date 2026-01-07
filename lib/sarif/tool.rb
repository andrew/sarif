# frozen_string_literal: true

module Sarif
  # The analysis tool that was run.
  class Tool
    attr_accessor :driver, :extensions, :properties

    def initialize(driver:, extensions: [], properties: nil)
      @driver = driver
      @extensions = extensions
      @properties = properties
    end

    def to_h
      h = {}
      h["driver"] = @driver&.to_h
      h["extensions"] = @extensions&.map(&:to_h) if @extensions&.any?
      h["properties"] = @properties unless @properties.nil?
      h
    end

    def to_json(pretty: false)
      pretty ? JSON.pretty_generate(to_h) : JSON.generate(to_h)
    end

    def self.from_hash(h)
      return nil if h.nil?
      new(
        driver: ToolComponent.from_hash(h["driver"]),
        extensions: h["extensions"]&.map { |v| ToolComponent.from_hash(v) } || [],
        properties: h["properties"]
      )
    end

    def ==(other)
      return false unless other.is_a?(Tool)
      @driver == other.driver && @extensions == other.extensions && @properties == other.properties
    end

    alias eql? ==

    def hash
      [@driver, @extensions, @properties].hash
    end
  end
end
