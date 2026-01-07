# frozen_string_literal: true

module Sarif
  # Key/value pairs that provide additional information about the object.
  class PropertyBag
    attr_accessor :tags

    def initialize(tags: [])
      @tags = tags
    end

    def to_h
      h = {}
      h["tags"] = @tags if @tags&.any?
      h
    end

    def to_json(pretty: false)
      pretty ? JSON.pretty_generate(to_h) : JSON.generate(to_h)
    end

    def self.from_hash(h)
      return nil if h.nil?
      new(
        tags: h["tags"] || []
      )
    end

    def ==(other)
      return false unless other.is_a?(PropertyBag)
      @tags == other.tags
    end

    alias eql? ==

    def hash
      [@tags].hash
    end
  end
end
