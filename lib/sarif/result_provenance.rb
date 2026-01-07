# frozen_string_literal: true

module Sarif
  # Contains information about how and when a result was detected.
  class ResultProvenance
    attr_accessor :first_detection_time_utc, :last_detection_time_utc, :first_detection_run_guid, :last_detection_run_guid, :invocation_index, :conversion_sources, :properties

    def initialize(first_detection_time_utc: nil, last_detection_time_utc: nil, first_detection_run_guid: nil, last_detection_run_guid: nil, invocation_index: -1, conversion_sources: [], properties: nil)
      @first_detection_time_utc = first_detection_time_utc
      @last_detection_time_utc = last_detection_time_utc
      @first_detection_run_guid = first_detection_run_guid
      @last_detection_run_guid = last_detection_run_guid
      @invocation_index = invocation_index
      @conversion_sources = conversion_sources
      @properties = properties
    end

    def to_h
      h = {}
      h["firstDetectionTimeUtc"] = @first_detection_time_utc unless @first_detection_time_utc.nil?
      h["lastDetectionTimeUtc"] = @last_detection_time_utc unless @last_detection_time_utc.nil?
      h["firstDetectionRunGuid"] = @first_detection_run_guid unless @first_detection_run_guid.nil?
      h["lastDetectionRunGuid"] = @last_detection_run_guid unless @last_detection_run_guid.nil?
      h["invocationIndex"] = @invocation_index if @invocation_index && @invocation_index != -1
      h["conversionSources"] = @conversion_sources&.map(&:to_h) if @conversion_sources&.any?
      h["properties"] = @properties unless @properties.nil?
      h
    end

    def to_json(pretty: false)
      pretty ? JSON.pretty_generate(to_h) : JSON.generate(to_h)
    end

    def self.from_hash(h)
      return nil if h.nil?
      new(
        first_detection_time_utc: h["firstDetectionTimeUtc"],
        last_detection_time_utc: h["lastDetectionTimeUtc"],
        first_detection_run_guid: h["firstDetectionRunGuid"],
        last_detection_run_guid: h["lastDetectionRunGuid"],
        invocation_index: h["invocationIndex"] || -1,
        conversion_sources: h["conversionSources"]&.map { |v| PhysicalLocation.from_hash(v) } || [],
        properties: h["properties"]
      )
    end

    def ==(other)
      return false unless other.is_a?(ResultProvenance)
      @first_detection_time_utc == other.first_detection_time_utc && @last_detection_time_utc == other.last_detection_time_utc && @first_detection_run_guid == other.first_detection_run_guid && @last_detection_run_guid == other.last_detection_run_guid && @invocation_index == other.invocation_index && @conversion_sources == other.conversion_sources && @properties == other.properties
    end

    alias eql? ==

    def hash
      [@first_detection_time_utc, @last_detection_time_utc, @first_detection_run_guid, @last_detection_run_guid, @invocation_index, @conversion_sources, @properties].hash
    end
  end
end
