# frozen_string_literal: true

module Sarif
  # Static Analysis Results Format (SARIF) Version 2.1.0 JSON Schema: a standard format for the output of static analysis tools.
  class Log
    attr_accessor :schema_uri, :version, :runs, :inline_external_properties, :properties

    def initialize(schema_uri: nil, version:, runs:, inline_external_properties: nil, properties: nil)
      @schema_uri = schema_uri
      @version = version
      @runs = runs
      @inline_external_properties = inline_external_properties
      @properties = properties
    end

    def to_h
      h = {}
      h["$schema"] = @schema_uri unless @schema_uri.nil?
      h["version"] = @version&.to_s
      h["runs"] = @runs&.map(&:to_h)
      h["inlineExternalProperties"] = @inline_external_properties&.map(&:to_h) if @inline_external_properties&.any?
      h["properties"] = @properties unless @properties.nil?
      h
    end

    def to_json(pretty: false)
      pretty ? JSON.pretty_generate(to_h) : JSON.generate(to_h)
    end

    def self.from_hash(h)
      return nil if h.nil?
      new(
        schema_uri: h["$schema"],
        version: h["version"],
        runs: h["runs"]&.map { |v| Run.from_hash(v) },
        inline_external_properties: h["inlineExternalProperties"]&.map { |v| ExternalProperties.from_hash(v) },
        properties: h["properties"]
      )
    end

    def ==(other)
      return false unless other.is_a?(Log)
      @schema_uri == other.schema_uri && @version == other.version && @runs == other.runs && @inline_external_properties == other.inline_external_properties && @properties == other.properties
    end

    alias eql? ==

    def hash
      [@schema_uri, @version, @runs, @inline_external_properties, @properties].hash
    end
  end
end
