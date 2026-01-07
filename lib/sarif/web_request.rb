# frozen_string_literal: true

module Sarif
  # Describes an HTTP request.
  class WebRequest
    attr_accessor :index, :protocol, :version, :target, :method, :headers, :parameters, :body, :properties

    def initialize(index: -1, protocol: nil, version: nil, target: nil, method: nil, headers: nil, parameters: nil, body: nil, properties: nil)
      @index = index
      @protocol = protocol
      @version = version
      @target = target
      @method = method
      @headers = headers
      @parameters = parameters
      @body = body
      @properties = properties
    end

    def to_h
      h = {}
      h["index"] = @index if @index && @index != -1
      h["protocol"] = @protocol unless @protocol.nil?
      h["version"] = @version unless @version.nil?
      h["target"] = @target unless @target.nil?
      h["method"] = @method unless @method.nil?
      h["headers"] = @headers unless @headers.nil?
      h["parameters"] = @parameters unless @parameters.nil?
      h["body"] = @body&.to_h unless @body.nil?
      h["properties"] = @properties unless @properties.nil?
      h
    end

    def to_json(pretty: false)
      pretty ? JSON.pretty_generate(to_h) : JSON.generate(to_h)
    end

    def self.from_hash(h)
      return nil if h.nil?
      new(
        index: h["index"] || -1,
        protocol: h["protocol"],
        version: h["version"],
        target: h["target"],
        method: h["method"],
        headers: h["headers"],
        parameters: h["parameters"],
        body: ArtifactContent.from_hash(h["body"]),
        properties: h["properties"]
      )
    end

    def ==(other)
      return false unless other.is_a?(WebRequest)
      @index == other.index && @protocol == other.protocol && @version == other.version && @target == other.target && @method == other.method && @headers == other.headers && @parameters == other.parameters && @body == other.body && @properties == other.properties
    end

    alias eql? ==

    def hash
      [@index, @protocol, @version, @target, @method, @headers, @parameters, @body, @properties].hash
    end
  end
end
