# frozen_string_literal: true

module Sarif
  # Describes a condition relevant to the tool itself, as opposed to being relevant to a target being analyzed by the tool.
  class Notification
    attr_accessor :locations, :message, :level, :thread_id, :time_utc, :exception, :descriptor, :associated_rule, :properties

    def initialize(locations: [], message:, level: "warning", thread_id: nil, time_utc: nil, exception: nil, descriptor: nil, associated_rule: nil, properties: nil)
      @locations = locations
      @message = message
      @level = level
      @thread_id = thread_id
      @time_utc = time_utc
      @exception = exception
      @descriptor = descriptor
      @associated_rule = associated_rule
      @properties = properties
    end

    def to_h
      h = {}
      h["locations"] = @locations&.map(&:to_h) if @locations&.any?
      h["message"] = @message&.to_h
      h["level"] = @level&.to_s if @level && @level != "warning"
      h["threadId"] = @thread_id unless @thread_id.nil?
      h["timeUtc"] = @time_utc unless @time_utc.nil?
      h["exception"] = @exception&.to_h unless @exception.nil?
      h["descriptor"] = @descriptor&.to_h unless @descriptor.nil?
      h["associatedRule"] = @associated_rule&.to_h unless @associated_rule.nil?
      h["properties"] = @properties unless @properties.nil?
      h
    end

    def to_json(pretty: false)
      pretty ? JSON.pretty_generate(to_h) : JSON.generate(to_h)
    end

    def self.from_hash(h)
      return nil if h.nil?
      new(
        locations: h["locations"]&.map { |v| Location.from_hash(v) } || [],
        message: Message.from_hash(h["message"]),
        level: h["level"] || "warning",
        thread_id: h["threadId"],
        time_utc: h["timeUtc"],
        exception: Exception.from_hash(h["exception"]),
        descriptor: ReportingDescriptorReference.from_hash(h["descriptor"]),
        associated_rule: ReportingDescriptorReference.from_hash(h["associatedRule"]),
        properties: h["properties"]
      )
    end

    def ==(other)
      return false unless other.is_a?(Notification)
      @locations == other.locations && @message == other.message && @level == other.level && @thread_id == other.thread_id && @time_utc == other.time_utc && @exception == other.exception && @descriptor == other.descriptor && @associated_rule == other.associated_rule && @properties == other.properties
    end

    alias eql? ==

    def hash
      [@locations, @message, @level, @thread_id, @time_utc, @exception, @descriptor, @associated_rule, @properties].hash
    end
  end
end
