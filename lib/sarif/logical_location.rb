# frozen_string_literal: true

module Sarif
  # A logical location of a construct that produced a result.
  class LogicalLocation
    attr_accessor :name, :index, :fully_qualified_name, :decorated_name, :parent_index, :kind, :properties

    def initialize(name: nil, index: -1, fully_qualified_name: nil, decorated_name: nil, parent_index: -1, kind: nil, properties: nil)
      @name = name
      @index = index
      @fully_qualified_name = fully_qualified_name
      @decorated_name = decorated_name
      @parent_index = parent_index
      @kind = kind
      @properties = properties
    end

    def to_h
      h = {}
      h["name"] = @name unless @name.nil?
      h["index"] = @index if @index && @index != -1
      h["fullyQualifiedName"] = @fully_qualified_name unless @fully_qualified_name.nil?
      h["decoratedName"] = @decorated_name unless @decorated_name.nil?
      h["parentIndex"] = @parent_index if @parent_index && @parent_index != -1
      h["kind"] = @kind unless @kind.nil?
      h["properties"] = @properties unless @properties.nil?
      h
    end

    def to_json(pretty: false)
      pretty ? JSON.pretty_generate(to_h) : JSON.generate(to_h)
    end

    def self.from_hash(h)
      return nil if h.nil?
      new(
        name: h["name"],
        index: h["index"] || -1,
        fully_qualified_name: h["fullyQualifiedName"],
        decorated_name: h["decoratedName"],
        parent_index: h["parentIndex"] || -1,
        kind: h["kind"],
        properties: h["properties"]
      )
    end

    def ==(other)
      return false unless other.is_a?(LogicalLocation)
      @name == other.name && @index == other.index && @fully_qualified_name == other.fully_qualified_name && @decorated_name == other.decorated_name && @parent_index == other.parent_index && @kind == other.kind && @properties == other.properties
    end

    alias eql? ==

    def hash
      [@name, @index, @fully_qualified_name, @decorated_name, @parent_index, @kind, @properties].hash
    end
  end
end
