# frozen_string_literal: true

module Sarif
  # An area within an image.
  class Rectangle
    attr_accessor :top, :left, :bottom, :right, :message, :properties

    def initialize(top: nil, left: nil, bottom: nil, right: nil, message: nil, properties: nil)
      @top = top
      @left = left
      @bottom = bottom
      @right = right
      @message = message
      @properties = properties
    end

    def to_h
      h = {}
      h["top"] = @top unless @top.nil?
      h["left"] = @left unless @left.nil?
      h["bottom"] = @bottom unless @bottom.nil?
      h["right"] = @right unless @right.nil?
      h["message"] = @message&.to_h unless @message.nil?
      h["properties"] = @properties unless @properties.nil?
      h
    end

    def to_json(pretty: false)
      pretty ? JSON.pretty_generate(to_h) : JSON.generate(to_h)
    end

    def self.from_hash(h)
      return nil if h.nil?
      new(
        top: h["top"],
        left: h["left"],
        bottom: h["bottom"],
        right: h["right"],
        message: Message.from_hash(h["message"]),
        properties: h["properties"]
      )
    end

    def ==(other)
      return false unless other.is_a?(Rectangle)
      @top == other.top && @left == other.left && @bottom == other.bottom && @right == other.right && @message == other.message && @properties == other.properties
    end

    alias eql? ==

    def hash
      [@top, @left, @bottom, @right, @message, @properties].hash
    end
  end
end
