# frozen_string_literal: true

module Sarif
  # Information about a rule or notification that can be configured at runtime.
  class ReportingConfiguration
    attr_accessor :enabled, :level, :rank, :parameters, :properties

    def initialize(enabled: true, level: "warning", rank: -1.0, parameters: nil, properties: nil)
      @enabled = enabled
      @level = level
      @rank = rank
      @parameters = parameters
      @properties = properties
    end

    def to_h
      h = {}
      h["enabled"] = @enabled unless @enabled
      h["level"] = @level&.to_s if @level && @level != "warning"
      h["rank"] = @rank if @rank && @rank != -1
      h["parameters"] = @parameters unless @parameters.nil?
      h["properties"] = @properties unless @properties.nil?
      h
    end

    def to_json(pretty: false)
      pretty ? JSON.pretty_generate(to_h) : JSON.generate(to_h)
    end

    def self.from_hash(h)
      return nil if h.nil?
      new(
        enabled: h.key?("enabled") ? h["enabled"] : true,
        level: h["level"] || "warning",
        rank: h["rank"] || -1.0,
        parameters: h["parameters"],
        properties: h["properties"]
      )
    end

    def ==(other)
      return false unless other.is_a?(ReportingConfiguration)
      @enabled == other.enabled && @level == other.level && @rank == other.rank && @parameters == other.parameters && @properties == other.properties
    end

    alias eql? ==

    def hash
      [@enabled, @level, @rank, @parameters, @properties].hash
    end
  end
end
