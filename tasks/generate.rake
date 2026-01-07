# frozen_string_literal: true

require "json"
require "fileutils"

namespace :sarif do
  desc "Generate Ruby classes from SARIF JSON schema"
  task :generate do
    generator = SarifGenerator.new
    generator.generate
  end
end

class SarifGenerator
  SCHEMA_PATH = File.expand_path("../lib/sarif/schema/sarif-schema-2.1.0.json", __dir__)
  OUTPUT_DIR = File.expand_path("../lib/sarif", __dir__)

  def initialize
    @schema = JSON.parse(File.read(SCHEMA_PATH))
  end

  def generate
    generate_log_class
    @schema["definitions"].each do |name, definition|
      generate_class(name, definition)
    end
    puts "Generated #{@schema["definitions"].size + 1} classes"
  end

  def generate_log_class
    props = @schema["properties"]
    required = @schema["required"] || []

    code = build_class("Log", @schema["description"], props, required, root: true)
    write_file("log", code)
  end

  def generate_class(name, definition)
    props = definition["properties"] || {}
    required = definition["required"] || []

    code = build_class(ruby_class_name(name), definition["description"], props, required)
    write_file(ruby_file_name(name), code)
  end

  def build_class(class_name, description, properties, required, root: false)
    attrs = properties.keys.map { |k| ruby_attr_name(k) }
    attr_to_json = properties.keys.map { |k| [ruby_attr_name(k), k] }.to_h

    lines = []
    lines << "# frozen_string_literal: true"
    lines << ""
    lines << "module Sarif"
    lines << "  # #{description}" if description
    lines << "  class #{class_name}"

    # attr_accessor
    if attrs.any?
      lines << "    attr_accessor #{attrs.map { |a| ":#{a}" }.join(", ")}"
      lines << ""
    end

    # initialize
    init_params = build_init_params(properties, required)
    lines << "    def initialize(#{init_params})"
    attrs.each do |attr|
      lines << "      @#{attr} = #{attr}"
    end
    lines << "    end"
    lines << ""

    # to_h
    lines << "    def to_h"
    lines << "      h = {}"
    properties.each do |json_name, prop_def|
      attr = ruby_attr_name(json_name)
      lines.concat(build_to_h_assignment(attr, json_name, prop_def, required.include?(json_name)))
    end
    lines << "      h"
    lines << "    end"
    lines << ""

    # to_json
    lines << "    def to_json(pretty: false)"
    lines << "      pretty ? JSON.pretty_generate(to_h) : JSON.generate(to_h)"
    lines << "    end"
    lines << ""

    # from_hash
    lines << "    def self.from_hash(h)"
    lines << "      return nil if h.nil?"
    lines << "      new("
    from_hash_args = properties.map do |json_name, prop_def|
      attr = ruby_attr_name(json_name)
      value_expr = build_from_hash_value(json_name, prop_def)
      "        #{attr}: #{value_expr}"
    end
    lines << from_hash_args.join(",\n")
    lines << "      )"
    lines << "    end"
    lines << ""

    # == and eql?
    lines << "    def ==(other)"
    lines << "      return false unless other.is_a?(#{class_name})"
    if attrs.any?
      comparisons = attrs.map { |a| "@#{a} == other.#{a}" }
      lines << "      #{comparisons.join(" && ")}"
    else
      lines << "      true"
    end
    lines << "    end"
    lines << ""
    lines << "    alias eql? =="
    lines << ""

    # hash
    lines << "    def hash"
    if attrs.any?
      lines << "      [#{attrs.map { |a| "@#{a}" }.join(", ")}].hash"
    else
      lines << "      0"
    end
    lines << "    end"

    lines << "  end"
    lines << "end"
    lines.join("\n") + "\n"
  end

  def build_init_params(properties, required)
    params = []
    properties.each do |json_name, prop_def|
      attr = ruby_attr_name(json_name)
      if required.include?(json_name)
        params << "#{attr}:"
      else
        default = ruby_default_value(prop_def)
        params << "#{attr}: #{default}"
      end
    end
    params.join(", ")
  end

  def build_to_h_assignment(attr, json_name, prop_def, is_required)
    lines = []
    ref = prop_def["$ref"]
    type = prop_def["type"]
    items = prop_def["items"]
    default = prop_def["default"]

    value_expr = if ref
                   ref_type = ref.split("/").last
                   if ref_type == "propertyBag"
                     "@#{attr}"
                   else
                     "@#{attr}&.to_h"
                   end
                 elsif type.is_a?(Array) && type.include?("array")
                   build_array_to_h(attr, items)
                 elsif type == "array"
                   build_array_to_h(attr, items)
                 elsif prop_def["enum"] && type == "string"
                   "@#{attr}&.to_s"
                 else
                   "@#{attr}"
                 end

    if is_required
      lines << "      h[\"#{json_name}\"] = #{value_expr}"
    else
      condition = build_presence_condition(attr, prop_def, default)
      lines << "      h[\"#{json_name}\"] = #{value_expr} #{condition}"
    end
    lines
  end

  def build_array_to_h(attr, items)
    return "@#{attr}" unless items

    if items["$ref"]
      ref_type = items["$ref"].split("/").last
      if ref_type == "propertyBag"
        "@#{attr}"
      else
        "@#{attr}&.map(&:to_h)"
      end
    elsif items["enum"]
      "@#{attr}&.map(&:to_s)"
    else
      "@#{attr}"
    end
  end

  def build_presence_condition(attr, prop_def, default)
    type = prop_def["type"]

    if type == "array" || (type.is_a?(Array) && type.include?("array"))
      "if @#{attr}&.any?"
    elsif default.nil?
      "unless @#{attr}.nil?"
    elsif default == -1
      "if @#{attr} && @#{attr} != -1"
    elsif default == false
      "if @#{attr}"
    elsif default == true
      "unless @#{attr}"
    elsif default.is_a?(String)
      "if @#{attr} && @#{attr} != #{default.inspect}"
    else
      "unless @#{attr}.nil?"
    end
  end

  def build_from_hash_value(json_name, prop_def)
    ref = prop_def["$ref"]
    type = prop_def["type"]
    items = prop_def["items"]
    default = prop_def["default"]

    base_expr = if ref
                  ref_type = ref.split("/").last
                  if ref_type == "propertyBag"
                    "h[\"#{json_name}\"]"
                  else
                    "#{ruby_class_name(ref_type)}.from_hash(h[\"#{json_name}\"])"
                  end
                elsif type.is_a?(Array) && type.include?("array")
                  build_array_from_hash(json_name, items)
                elsif type == "array"
                  build_array_from_hash(json_name, items)
                else
                  "h[\"#{json_name}\"]"
                end

    apply_default(base_expr, json_name, default)
  end

  def apply_default(base_expr, json_name, default)
    return base_expr if default.nil?

    default_ruby = ruby_default_value({"default" => default})

    case default
    when true, false
      # Booleans need key check to distinguish false from missing
      "h.key?(\"#{json_name}\") ? #{base_expr} : #{default_ruby}"
    when Array
      if default.empty?
        "#{base_expr} || []"
      else
        # Non-empty array default needs key check
        "h.key?(\"#{json_name}\") ? #{base_expr} : #{default_ruby}"
      end
    else
      # Numbers and strings: use || since nil/false aren't valid values for these
      "#{base_expr} || #{default_ruby}"
    end
  end

  def build_array_from_hash(json_name, items)
    return "h[\"#{json_name}\"]" unless items

    if items["$ref"]
      ref_type = items["$ref"].split("/").last
      if ref_type == "propertyBag"
        "h[\"#{json_name}\"]"
      else
        "h[\"#{json_name}\"]&.map { |v| #{ruby_class_name(ref_type)}.from_hash(v) }"
      end
    elsif items["enum"]
      "h[\"#{json_name}\"]"
    else
      "h[\"#{json_name}\"]"
    end
  end

  def ruby_default_value(prop_def)
    default = prop_def["default"]
    return "nil" if default.nil?

    case default
    when String then default.inspect
    when Integer, Float then default.to_s
    when true then "true"
    when false then "false"
    when Array then default.inspect
    else "nil"
    end
  end

  def ruby_class_name(schema_name)
    schema_name.gsub(/([a-z])([A-Z])/, '\1_\2').split("_").map(&:capitalize).join
  end

  def ruby_file_name(schema_name)
    schema_name.gsub(/([a-z])([A-Z])/, '\1_\2').downcase
  end

  RESERVED_WORDS = %w[module class def end if unless while until for do begin rescue ensure raise return yield break next redo retry in then else elsif when case and or not true false nil self super __FILE__ __LINE__ __ENCODING__].freeze

  def ruby_attr_name(json_name)
    return "schema_uri" if json_name == "$schema"
    attr = json_name.gsub(/([a-z])([A-Z])/, '\1_\2').downcase
    RESERVED_WORDS.include?(attr) ? "#{attr}_name" : attr
  end

  def write_file(name, content)
    path = File.join(OUTPUT_DIR, "#{name}.rb")
    File.write(path, content)
    puts "  Generated #{path}"
  end
end
