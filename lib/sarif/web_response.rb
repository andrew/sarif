# frozen_string_literal: true

module Sarif
  # Describes the response to an HTTP request.
  class WebResponse
    attr_accessor :index, :protocol, :version, :status_code, :reason_phrase, :headers, :body, :no_response_received, :properties

    def initialize(index: -1, protocol: nil, version: nil, status_code: nil, reason_phrase: nil, headers: nil, body: nil, no_response_received: false, properties: nil)
      @index = index
      @protocol = protocol
      @version = version
      @status_code = status_code
      @reason_phrase = reason_phrase
      @headers = headers
      @body = body
      @no_response_received = no_response_received
      @properties = properties
    end

    def to_h
      h = {}
      h["index"] = @index if @index && @index != -1
      h["protocol"] = @protocol unless @protocol.nil?
      h["version"] = @version unless @version.nil?
      h["statusCode"] = @status_code unless @status_code.nil?
      h["reasonPhrase"] = @reason_phrase unless @reason_phrase.nil?
      h["headers"] = @headers unless @headers.nil?
      h["body"] = @body&.to_h unless @body.nil?
      h["noResponseReceived"] = @no_response_received if @no_response_received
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
        status_code: h["statusCode"],
        reason_phrase: h["reasonPhrase"],
        headers: h["headers"],
        body: ArtifactContent.from_hash(h["body"]),
        no_response_received: h.key?("noResponseReceived") ? h["noResponseReceived"] : false,
        properties: h["properties"]
      )
    end

    def ==(other)
      return false unless other.is_a?(WebResponse)
      @index == other.index && @protocol == other.protocol && @version == other.version && @status_code == other.status_code && @reason_phrase == other.reason_phrase && @headers == other.headers && @body == other.body && @no_response_received == other.no_response_received && @properties == other.properties
    end

    alias eql? ==

    def hash
      [@index, @protocol, @version, @status_code, @reason_phrase, @headers, @body, @no_response_received, @properties].hash
    end
  end
end
