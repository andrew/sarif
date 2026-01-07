# frozen_string_literal: true

module Sarif
  # Information about the relation of one reporting descriptor to another.
  class ReportingDescriptorRelationship
    attr_accessor :target, :kinds, :description, :properties

    def initialize(target:, kinds: ["relevant"], description: nil, properties: nil)
      @target = target
      @kinds = kinds
      @description = description
      @properties = properties
    end

    def to_h
      h = {}
      h["target"] = @target&.to_h
      h["kinds"] = @kinds if @kinds&.any?
      h["description"] = @description&.to_h unless @description.nil?
      h["properties"] = @properties unless @properties.nil?
      h
    end

    def to_json(pretty: false)
      pretty ? JSON.pretty_generate(to_h) : JSON.generate(to_h)
    end

    def self.from_hash(h)
      return nil if h.nil?
      new(
        target: ReportingDescriptorReference.from_hash(h["target"]),
        kinds: h.key?("kinds") ? h["kinds"] : ["relevant"],
        description: Message.from_hash(h["description"]),
        properties: h["properties"]
      )
    end

    def ==(other)
      return false unless other.is_a?(ReportingDescriptorRelationship)
      @target == other.target && @kinds == other.kinds && @description == other.description && @properties == other.properties
    end

    alias eql? ==

    def hash
      [@target, @kinds, @description, @properties].hash
    end
  end
end
