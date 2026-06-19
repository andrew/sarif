# frozen_string_literal: true

require "test_helper"
require "json_schemer"
require "set"
require "stringio"

class TestSarif < Minitest::Test
  def schema
    @schema ||= JSONSchemer.schema(
      Pathname.new(File.expand_path("../lib/sarif/schema/sarif-schema-2.1.0.json", __dir__))
    )
  end

  def test_that_it_has_a_version_number
    refute_nil ::Sarif::VERSION
  end

  def test_minimal_sarif_log
    log = Sarif::Log.new(
      version: "2.1.0",
      runs: []
    )

    assert_equal "2.1.0", log.version
    assert_equal [], log.runs

    json = log.to_h
    assert_equal "2.1.0", json["version"]
    assert_equal [], json["runs"]

    errors = schema.validate(json).to_a
    assert_empty errors, "Schema validation failed: #{errors.map { |e| e["error"] }.join(", ")}"
  end

  def test_sarif_log_with_simple_run
    log = Sarif::Log.new(
      version: "2.1.0",
      runs: [
        Sarif::Run.new(
          tool: Sarif::Tool.new(
            driver: Sarif::ToolComponent.new(
              name: "test-tool",
              version: "1.0.0"
            )
          )
        )
      ]
    )

    assert_equal 1, log.runs.length
    assert_equal "test-tool", log.runs.first.tool.driver.name

    json = log.to_h
    errors = schema.validate(json).to_a
    assert_empty errors, "Schema validation failed: #{errors.map { |e| e["error"] }.join(", ")}"
  end

  def test_run_with_empty_results_array_is_preserved
    run = Sarif::Run.new(
      tool: Sarif::Tool.new(driver: Sarif::ToolComponent.new(name: "test-tool")),
      results: []
    )

    h = run.to_h
    assert h.key?("results"), "results key must be present when explicitly set to []"
    assert_equal [], h["results"]

    log = Sarif::Log.new(version: "2.1.0", runs: [run])
    errors = schema.validate(log.to_h).to_a
    assert_empty errors, "Schema validation failed: #{errors.map { |e| e["error"] }.join(", ")}"
  end

  def test_run_without_results_omits_key
    run = Sarif::Run.new(
      tool: Sarif::Tool.new(driver: Sarif::ToolComponent.new(name: "test-tool"))
    )

    refute run.to_h.key?("results")
  end

  def test_sarif_log_with_result
    log = Sarif::Log.new(
      version: "2.1.0",
      runs: [
        Sarif::Run.new(
          tool: Sarif::Tool.new(
            driver: Sarif::ToolComponent.new(
              name: "test-linter",
              version: "1.0.0"
            )
          ),
          results: [
            Sarif::Result.new(
              rule_id: "no-unused-vars",
              level: "warning",
              message: Sarif::Message.new(text: "Variable 'x' is unused"),
              locations: [
                Sarif::Location.new(
                  physical_location: Sarif::PhysicalLocation.new(
                    artifact_location: Sarif::ArtifactLocation.new(uri: "src/main.rb"),
                    region: Sarif::Region.new(start_line: 10, start_column: 5)
                  )
                )
              ]
            )
          ]
        )
      ]
    )

    result = log.runs.first.results.first
    assert_equal "no-unused-vars", result.rule_id
    assert_equal "warning", result.level
    assert_equal "Variable 'x' is unused", result.message.text
    assert_equal "src/main.rb", result.locations.first.physical_location.artifact_location.uri
    assert_equal 10, result.locations.first.physical_location.region.start_line

    json = log.to_h
    errors = schema.validate(json).to_a
    assert_empty errors, "Schema validation failed: #{errors.map { |e| e["error"] }.join(", ")}"
  end

  def test_to_json
    log = Sarif::Log.new(
      version: "2.1.0",
      runs: []
    )

    json_string = log.to_json
    parsed = JSON.parse(json_string)
    assert_equal "2.1.0", parsed["version"]
  end

  def test_to_json_pretty
    log = Sarif::Log.new(
      version: "2.1.0",
      runs: []
    )

    json_string = log.to_json(pretty: true)
    assert json_string.include?("\n"), "Pretty JSON should have newlines"
  end

  def test_load_from_file
    # Create a temp file with valid SARIF
    require "tempfile"
    file = Tempfile.new(["test", ".sarif"])
    file.write('{"version": "2.1.0", "runs": []}')
    file.close

    log = Sarif.load(file.path)
    assert_equal "2.1.0", log.version
    assert_equal [], log.runs
  ensure
    file&.unlink
  end

  def test_parse_json_string
    json = '{"version": "2.1.0", "runs": []}'
    log = Sarif.parse(json)
    assert_equal "2.1.0", log.version
  end

  def test_dump_to_file
    require "tempfile"
    log = Sarif::Log.new(version: "2.1.0", runs: [])

    file = Tempfile.new(["test", ".sarif"])
    file.close

    Sarif.dump(log, file.path)

    content = File.read(file.path)
    parsed = JSON.parse(content)
    assert_equal "2.1.0", parsed["version"]
  ensure
    file&.unlink
  end

  def test_result_with_rule_definition
    log = Sarif::Log.new(
      version: "2.1.0",
      runs: [
        Sarif::Run.new(
          tool: Sarif::Tool.new(
            driver: Sarif::ToolComponent.new(
              name: "test-linter",
              version: "1.0.0",
              rules: [
                Sarif::ReportingDescriptor.new(
                  id: "no-unused-vars",
                  name: "NoUnusedVars",
                  short_description: Sarif::MultiformatMessageString.new(text: "Disallow unused variables"),
                  default_configuration: Sarif::ReportingConfiguration.new(level: "warning")
                )
              ]
            )
          ),
          results: [
            Sarif::Result.new(
              rule_id: "no-unused-vars",
              rule_index: 0,
              message: Sarif::Message.new(text: "Variable 'x' is unused")
            )
          ]
        )
      ]
    )

    rule = log.runs.first.tool.driver.rules.first
    assert_equal "no-unused-vars", rule.id
    assert_equal "NoUnusedVars", rule.name

    json = log.to_h
    errors = schema.validate(json).to_a
    assert_empty errors, "Schema validation failed: #{errors.map { |e| e["error"] }.join(", ")}"
  end

  def test_round_trip_preserves_defaults
    # Create a result with all defaults
    original = Sarif::Result.new(
      message: Sarif::Message.new(text: "test")
    )

    # Verify original defaults
    assert_equal(-1, original.rule_index)
    assert_equal "fail", original.kind
    assert_equal "warning", original.level
    assert_equal(-1.0, original.rank)
    assert_equal [], original.locations
    assert_equal [], original.stacks

    # Round-trip through JSON
    json = original.to_json
    restored = Sarif::Result.from_hash(JSON.parse(json))

    # Verify defaults are preserved
    assert_equal(-1, restored.rule_index)
    assert_equal "fail", restored.kind
    assert_equal "warning", restored.level
    assert_equal(-1.0, restored.rank)
    assert_equal [], restored.locations
    assert_equal [], restored.stacks
  end

  def test_round_trip_preserves_boolean_defaults
    # ReportingConfiguration has enabled: true as default
    original = Sarif::ReportingConfiguration.new

    assert_equal true, original.enabled

    json = original.to_json
    restored = Sarif::ReportingConfiguration.from_hash(JSON.parse(json))

    assert_equal true, restored.enabled
  end

  def test_round_trip_preserves_explicit_false
    # Explicitly set enabled to false
    original = Sarif::ReportingConfiguration.new(enabled: false)

    assert_equal false, original.enabled

    json = original.to_json
    restored = Sarif::ReportingConfiguration.from_hash(JSON.parse(json))

    assert_equal false, restored.enabled
  end

  def test_round_trip_preserves_non_empty_array_defaults
    # LocationRelationship has kinds: ["relevant"] as default
    original = Sarif::LocationRelationship.new(target: 1)

    assert_equal ["relevant"], original.kinds

    json = original.to_json
    restored = Sarif::LocationRelationship.from_hash(JSON.parse(json))

    assert_equal ["relevant"], restored.kinds
  end

  def test_parse_invalid_json
    assert_raises(Sarif::ParseError) do
      Sarif.parse("not valid json")
    end
  end

  def test_load_missing_file
    assert_raises(Sarif::Error) do
      Sarif.load("/nonexistent/path/file.sarif")
    end
  end

  def test_round_trip_full_log
    log = Sarif::Log.new(
      version: "2.1.0",
      runs: [
        Sarif::Run.new(
          tool: Sarif::Tool.new(
            driver: Sarif::ToolComponent.new(
              name: "test-tool",
              version: "1.0.0"
            )
          ),
          results: [
            Sarif::Result.new(
              rule_id: "test-rule",
              message: Sarif::Message.new(text: "test message")
            )
          ]
        )
      ]
    )

    # Verify run defaults
    run = log.runs.first
    assert_equal "en-US", run.language
    assert_equal ["\r\n", "\n"], run.newline_sequences

    # Round-trip
    json = log.to_json
    restored = Sarif.parse(json)

    # Verify preserved
    restored_run = restored.runs.first
    assert_equal "en-US", restored_run.language
    assert_equal ["\r\n", "\n"], restored_run.newline_sequences
    assert_equal "fail", restored_run.results.first.kind
    assert_equal "warning", restored_run.results.first.level
  end

  def test_equality
    msg1 = Sarif::Message.new(text: "hello")
    msg2 = Sarif::Message.new(text: "hello")
    msg3 = Sarif::Message.new(text: "different")

    assert_equal msg1, msg2
    refute_equal msg1, msg3
  end

  def test_equality_with_nested_objects
    loc1 = Sarif::Location.new(
      physical_location: Sarif::PhysicalLocation.new(
        artifact_location: Sarif::ArtifactLocation.new(uri: "test.rb"),
        region: Sarif::Region.new(start_line: 10)
      )
    )
    loc2 = Sarif::Location.new(
      physical_location: Sarif::PhysicalLocation.new(
        artifact_location: Sarif::ArtifactLocation.new(uri: "test.rb"),
        region: Sarif::Region.new(start_line: 10)
      )
    )
    loc3 = Sarif::Location.new(
      physical_location: Sarif::PhysicalLocation.new(
        artifact_location: Sarif::ArtifactLocation.new(uri: "other.rb"),
        region: Sarif::Region.new(start_line: 10)
      )
    )

    assert_equal loc1, loc2
    refute_equal loc1, loc3
  end

  def test_hash_method
    msg1 = Sarif::Message.new(text: "hello")
    msg2 = Sarif::Message.new(text: "hello")

    assert_equal msg1.hash, msg2.hash

    set = Set.new
    set << msg1
    set << msg2
    assert_equal 1, set.size
  end

  def test_eql_method
    msg1 = Sarif::Message.new(text: "hello")
    msg2 = Sarif::Message.new(text: "hello")

    assert msg1.eql?(msg2)
  end

  def test_validate_valid_log
    log = Sarif::Log.new(version: "2.1.0", runs: [])

    errors = Sarif.validate(log)
    assert_empty errors
  end

  def test_valid_predicate
    log = Sarif::Log.new(version: "2.1.0", runs: [])

    assert Sarif.valid?(log)
  end

  def test_validate_bang_with_valid_log
    log = Sarif::Log.new(version: "2.1.0", runs: [])

    assert Sarif.validate!(log)
  end

  def test_validate_bang_with_invalid_log
    log = Sarif::Log.new(version: "2.1.0", runs: [])
    log.version = nil

    assert_raises(Sarif::ValidationError) do
      Sarif.validate!(log)
    end
  end

  def test_validation_error_contains_errors
    log = Sarif::Log.new(version: "2.1.0", runs: [])
    log.version = nil

    error = assert_raises(Sarif::ValidationError) do
      Sarif.validate!(log)
    end

    refute_empty error.errors
  end

  def test_dump_returns_json_string
    log = Sarif::Log.new(version: "2.1.0", runs: [])
    io = StringIO.new

    result = Sarif.dump(log, io)

    assert_equal log.to_json, result
    assert_instance_of String, result
  end

  def test_schema_accessor
    schema = Sarif.schema

    refute_nil schema
    assert schema.respond_to?(:validate)
  end
end
