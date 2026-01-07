# frozen_string_literal: true

module Sarif
  # Describes how a converter transformed the output of a static analysis tool from the analysis tool's native output format into the SARIF format.
  class Conversion
    attr_accessor :tool, :invocation, :analysis_tool_log_files, :properties

    def initialize(tool:, invocation: nil, analysis_tool_log_files: [], properties: nil)
      @tool = tool
      @invocation = invocation
      @analysis_tool_log_files = analysis_tool_log_files
      @properties = properties
    end

    def to_h
      h = {}
      h["tool"] = @tool&.to_h
      h["invocation"] = @invocation&.to_h unless @invocation.nil?
      h["analysisToolLogFiles"] = @analysis_tool_log_files&.map(&:to_h) if @analysis_tool_log_files&.any?
      h["properties"] = @properties unless @properties.nil?
      h
    end

    def to_json(pretty: false)
      pretty ? JSON.pretty_generate(to_h) : JSON.generate(to_h)
    end

    def self.from_hash(h)
      return nil if h.nil?
      new(
        tool: Tool.from_hash(h["tool"]),
        invocation: Invocation.from_hash(h["invocation"]),
        analysis_tool_log_files: h["analysisToolLogFiles"]&.map { |v| ArtifactLocation.from_hash(v) } || [],
        properties: h["properties"]
      )
    end

    def ==(other)
      return false unless other.is_a?(Conversion)
      @tool == other.tool && @invocation == other.invocation && @analysis_tool_log_files == other.analysis_tool_log_files && @properties == other.properties
    end

    alias eql? ==

    def hash
      [@tool, @invocation, @analysis_tool_log_files, @properties].hash
    end
  end
end
