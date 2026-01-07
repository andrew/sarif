# frozen_string_literal: true

module Sarif
  # A physical or virtual address, or a range of addresses, in an 'addressable region' (memory or a binary file).
  class Address
    attr_accessor :absolute_address, :relative_address, :length, :kind, :name, :fully_qualified_name, :offset_from_parent, :index, :parent_index, :properties

    def initialize(absolute_address: -1, relative_address: nil, length: nil, kind: nil, name: nil, fully_qualified_name: nil, offset_from_parent: nil, index: -1, parent_index: -1, properties: nil)
      @absolute_address = absolute_address
      @relative_address = relative_address
      @length = length
      @kind = kind
      @name = name
      @fully_qualified_name = fully_qualified_name
      @offset_from_parent = offset_from_parent
      @index = index
      @parent_index = parent_index
      @properties = properties
    end

    def to_h
      h = {}
      h["absoluteAddress"] = @absolute_address if @absolute_address && @absolute_address != -1
      h["relativeAddress"] = @relative_address unless @relative_address.nil?
      h["length"] = @length unless @length.nil?
      h["kind"] = @kind unless @kind.nil?
      h["name"] = @name unless @name.nil?
      h["fullyQualifiedName"] = @fully_qualified_name unless @fully_qualified_name.nil?
      h["offsetFromParent"] = @offset_from_parent unless @offset_from_parent.nil?
      h["index"] = @index if @index && @index != -1
      h["parentIndex"] = @parent_index if @parent_index && @parent_index != -1
      h["properties"] = @properties unless @properties.nil?
      h
    end

    def to_json(pretty: false)
      pretty ? JSON.pretty_generate(to_h) : JSON.generate(to_h)
    end

    def self.from_hash(h)
      return nil if h.nil?
      new(
        absolute_address: h["absoluteAddress"] || -1,
        relative_address: h["relativeAddress"],
        length: h["length"],
        kind: h["kind"],
        name: h["name"],
        fully_qualified_name: h["fullyQualifiedName"],
        offset_from_parent: h["offsetFromParent"],
        index: h["index"] || -1,
        parent_index: h["parentIndex"] || -1,
        properties: h["properties"]
      )
    end

    def ==(other)
      return false unless other.is_a?(Address)
      @absolute_address == other.absolute_address && @relative_address == other.relative_address && @length == other.length && @kind == other.kind && @name == other.name && @fully_qualified_name == other.fully_qualified_name && @offset_from_parent == other.offset_from_parent && @index == other.index && @parent_index == other.parent_index && @properties == other.properties
    end

    alias eql? ==

    def hash
      [@absolute_address, @relative_address, @length, @kind, @name, @fully_qualified_name, @offset_from_parent, @index, @parent_index, @properties].hash
    end
  end
end
