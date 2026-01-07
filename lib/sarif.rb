# frozen_string_literal: true

require "json"

require_relative "sarif/version"

# Generated classes
require_relative "sarif/address"
require_relative "sarif/artifact"
require_relative "sarif/artifact_change"
require_relative "sarif/artifact_content"
require_relative "sarif/artifact_location"
require_relative "sarif/attachment"
require_relative "sarif/code_flow"
require_relative "sarif/configuration_override"
require_relative "sarif/conversion"
require_relative "sarif/edge"
require_relative "sarif/edge_traversal"
require_relative "sarif/exception"
require_relative "sarif/external_properties"
require_relative "sarif/external_property_file_reference"
require_relative "sarif/external_property_file_references"
require_relative "sarif/fix"
require_relative "sarif/graph"
require_relative "sarif/graph_traversal"
require_relative "sarif/invocation"
require_relative "sarif/location"
require_relative "sarif/location_relationship"
require_relative "sarif/log"
require_relative "sarif/logical_location"
require_relative "sarif/message"
require_relative "sarif/multiformat_message_string"
require_relative "sarif/node"
require_relative "sarif/notification"
require_relative "sarif/physical_location"
require_relative "sarif/property_bag"
require_relative "sarif/rectangle"
require_relative "sarif/region"
require_relative "sarif/replacement"
require_relative "sarif/reporting_configuration"
require_relative "sarif/reporting_descriptor"
require_relative "sarif/reporting_descriptor_reference"
require_relative "sarif/reporting_descriptor_relationship"
require_relative "sarif/result"
require_relative "sarif/result_provenance"
require_relative "sarif/run"
require_relative "sarif/run_automation_details"
require_relative "sarif/special_locations"
require_relative "sarif/stack"
require_relative "sarif/stack_frame"
require_relative "sarif/suppression"
require_relative "sarif/thread_flow"
require_relative "sarif/thread_flow_location"
require_relative "sarif/tool"
require_relative "sarif/tool_component"
require_relative "sarif/tool_component_reference"
require_relative "sarif/translation_metadata"
require_relative "sarif/version_control_details"
require_relative "sarif/web_request"
require_relative "sarif/web_response"

module Sarif
  class Error < StandardError; end
  class ParseError < Error; end
  class ValidationError < Error
    attr_reader :errors

    def initialize(errors)
      @errors = errors
      super("SARIF validation failed: #{errors.first["error"]}")
    end
  end

  SCHEMA_PATH = File.expand_path("sarif/schema/sarif-schema-2.1.0.json", __dir__)

  def self.load(path)
    parse(File.read(path))
  rescue Errno::ENOENT
    raise Error, "File not found: #{path}"
  end

  def self.parse(json_string)
    data = JSON.parse(json_string)
    Log.from_hash(data)
  rescue JSON::ParserError => e
    raise ParseError, "Invalid JSON: #{e.message}"
  rescue ArgumentError => e
    raise ParseError, "Invalid SARIF structure: #{e.message}"
  end

  def self.dump(log, path_or_io, pretty: false)
    json = log.to_json(pretty: pretty)
    if path_or_io.respond_to?(:write)
      path_or_io.write(json)
    else
      File.write(path_or_io, json)
    end
    json
  end

  def self.schema
    @schema ||= begin
      require "json_schemer"
      JSONSchemer.schema(Pathname.new(SCHEMA_PATH))
    end
  end

  def self.validate(log)
    schema.validate(log.to_h).to_a
  end

  def self.valid?(log)
    validate(log).empty?
  end

  def self.validate!(log)
    errors = validate(log)
    raise ValidationError, errors unless errors.empty?
    true
  end
end
