# frozen_string_literal: true

module Sarif
  # Information about how a specific rule or notification was reconfigured at runtime.
  class ConfigurationOverride
    attr_accessor :configuration, :descriptor, :properties

    def initialize(configuration:, descriptor:, properties: nil)
      @configuration = configuration
      @descriptor = descriptor
      @properties = properties
    end

    def to_h
      h = {}
      h["configuration"] = @configuration&.to_h
      h["descriptor"] = @descriptor&.to_h
      h["properties"] = @properties unless @properties.nil?
      h
    end

    def to_json(pretty: false)
      pretty ? JSON.pretty_generate(to_h) : JSON.generate(to_h)
    end

    def self.from_hash(h)
      return nil if h.nil?
      new(
        configuration: ReportingConfiguration.from_hash(h["configuration"]),
        descriptor: ReportingDescriptorReference.from_hash(h["descriptor"]),
        properties: h["properties"]
      )
    end

    def ==(other)
      return false unless other.is_a?(ConfigurationOverride)
      @configuration == other.configuration && @descriptor == other.descriptor && @properties == other.properties
    end

    alias eql? ==

    def hash
      [@configuration, @descriptor, @properties].hash
    end
  end
end
