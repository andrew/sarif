# frozen_string_literal: true

module Sarif
  # A result produced by an analysis tool.
  class Result
    attr_accessor :rule_id, :rule_index, :rule, :kind, :level, :message, :analysis_target, :locations, :guid, :correlation_guid, :occurrence_count, :partial_fingerprints, :fingerprints, :stacks, :code_flows, :graphs, :graph_traversals, :related_locations, :suppressions, :baseline_state, :rank, :attachments, :hosted_viewer_uri, :work_item_uris, :provenance, :fixes, :taxa, :web_request, :web_response, :properties

    def initialize(rule_id: nil, rule_index: -1, rule: nil, kind: "fail", level: "warning", message:, analysis_target: nil, locations: [], guid: nil, correlation_guid: nil, occurrence_count: nil, partial_fingerprints: nil, fingerprints: nil, stacks: [], code_flows: [], graphs: [], graph_traversals: [], related_locations: [], suppressions: nil, baseline_state: nil, rank: -1.0, attachments: [], hosted_viewer_uri: nil, work_item_uris: nil, provenance: nil, fixes: [], taxa: [], web_request: nil, web_response: nil, properties: nil)
      @rule_id = rule_id
      @rule_index = rule_index
      @rule = rule
      @kind = kind
      @level = level
      @message = message
      @analysis_target = analysis_target
      @locations = locations
      @guid = guid
      @correlation_guid = correlation_guid
      @occurrence_count = occurrence_count
      @partial_fingerprints = partial_fingerprints
      @fingerprints = fingerprints
      @stacks = stacks
      @code_flows = code_flows
      @graphs = graphs
      @graph_traversals = graph_traversals
      @related_locations = related_locations
      @suppressions = suppressions
      @baseline_state = baseline_state
      @rank = rank
      @attachments = attachments
      @hosted_viewer_uri = hosted_viewer_uri
      @work_item_uris = work_item_uris
      @provenance = provenance
      @fixes = fixes
      @taxa = taxa
      @web_request = web_request
      @web_response = web_response
      @properties = properties
    end

    def to_h
      h = {}
      h["ruleId"] = @rule_id unless @rule_id.nil?
      h["ruleIndex"] = @rule_index if @rule_index && @rule_index != -1
      h["rule"] = @rule&.to_h unless @rule.nil?
      h["kind"] = @kind&.to_s if @kind && @kind != "fail"
      h["level"] = @level&.to_s if @level && @level != "warning"
      h["message"] = @message&.to_h
      h["analysisTarget"] = @analysis_target&.to_h unless @analysis_target.nil?
      h["locations"] = @locations&.map(&:to_h) if @locations&.any?
      h["guid"] = @guid unless @guid.nil?
      h["correlationGuid"] = @correlation_guid unless @correlation_guid.nil?
      h["occurrenceCount"] = @occurrence_count unless @occurrence_count.nil?
      h["partialFingerprints"] = @partial_fingerprints unless @partial_fingerprints.nil?
      h["fingerprints"] = @fingerprints unless @fingerprints.nil?
      h["stacks"] = @stacks&.map(&:to_h) if @stacks&.any?
      h["codeFlows"] = @code_flows&.map(&:to_h) if @code_flows&.any?
      h["graphs"] = @graphs&.map(&:to_h) if @graphs&.any?
      h["graphTraversals"] = @graph_traversals&.map(&:to_h) if @graph_traversals&.any?
      h["relatedLocations"] = @related_locations&.map(&:to_h) if @related_locations&.any?
      h["suppressions"] = @suppressions&.map(&:to_h) if @suppressions&.any?
      h["baselineState"] = @baseline_state&.to_s unless @baseline_state.nil?
      h["rank"] = @rank if @rank && @rank != -1
      h["attachments"] = @attachments&.map(&:to_h) if @attachments&.any?
      h["hostedViewerUri"] = @hosted_viewer_uri unless @hosted_viewer_uri.nil?
      h["workItemUris"] = @work_item_uris if @work_item_uris&.any?
      h["provenance"] = @provenance&.to_h unless @provenance.nil?
      h["fixes"] = @fixes&.map(&:to_h) if @fixes&.any?
      h["taxa"] = @taxa&.map(&:to_h) if @taxa&.any?
      h["webRequest"] = @web_request&.to_h unless @web_request.nil?
      h["webResponse"] = @web_response&.to_h unless @web_response.nil?
      h["properties"] = @properties unless @properties.nil?
      h
    end

    def to_json(pretty: false)
      pretty ? JSON.pretty_generate(to_h) : JSON.generate(to_h)
    end

    def self.from_hash(h)
      return nil if h.nil?
      new(
        rule_id: h["ruleId"],
        rule_index: h["ruleIndex"] || -1,
        rule: ReportingDescriptorReference.from_hash(h["rule"]),
        kind: h["kind"] || "fail",
        level: h["level"] || "warning",
        message: Message.from_hash(h["message"]),
        analysis_target: ArtifactLocation.from_hash(h["analysisTarget"]),
        locations: h["locations"]&.map { |v| Location.from_hash(v) } || [],
        guid: h["guid"],
        correlation_guid: h["correlationGuid"],
        occurrence_count: h["occurrenceCount"],
        partial_fingerprints: h["partialFingerprints"],
        fingerprints: h["fingerprints"],
        stacks: h["stacks"]&.map { |v| Stack.from_hash(v) } || [],
        code_flows: h["codeFlows"]&.map { |v| CodeFlow.from_hash(v) } || [],
        graphs: h["graphs"]&.map { |v| Graph.from_hash(v) } || [],
        graph_traversals: h["graphTraversals"]&.map { |v| GraphTraversal.from_hash(v) } || [],
        related_locations: h["relatedLocations"]&.map { |v| Location.from_hash(v) } || [],
        suppressions: h["suppressions"]&.map { |v| Suppression.from_hash(v) },
        baseline_state: h["baselineState"],
        rank: h["rank"] || -1.0,
        attachments: h["attachments"]&.map { |v| Attachment.from_hash(v) } || [],
        hosted_viewer_uri: h["hostedViewerUri"],
        work_item_uris: h["workItemUris"],
        provenance: ResultProvenance.from_hash(h["provenance"]),
        fixes: h["fixes"]&.map { |v| Fix.from_hash(v) } || [],
        taxa: h["taxa"]&.map { |v| ReportingDescriptorReference.from_hash(v) } || [],
        web_request: WebRequest.from_hash(h["webRequest"]),
        web_response: WebResponse.from_hash(h["webResponse"]),
        properties: h["properties"]
      )
    end

    def ==(other)
      return false unless other.is_a?(Result)
      @rule_id == other.rule_id && @rule_index == other.rule_index && @rule == other.rule && @kind == other.kind && @level == other.level && @message == other.message && @analysis_target == other.analysis_target && @locations == other.locations && @guid == other.guid && @correlation_guid == other.correlation_guid && @occurrence_count == other.occurrence_count && @partial_fingerprints == other.partial_fingerprints && @fingerprints == other.fingerprints && @stacks == other.stacks && @code_flows == other.code_flows && @graphs == other.graphs && @graph_traversals == other.graph_traversals && @related_locations == other.related_locations && @suppressions == other.suppressions && @baseline_state == other.baseline_state && @rank == other.rank && @attachments == other.attachments && @hosted_viewer_uri == other.hosted_viewer_uri && @work_item_uris == other.work_item_uris && @provenance == other.provenance && @fixes == other.fixes && @taxa == other.taxa && @web_request == other.web_request && @web_response == other.web_response && @properties == other.properties
    end

    alias eql? ==

    def hash
      [@rule_id, @rule_index, @rule, @kind, @level, @message, @analysis_target, @locations, @guid, @correlation_guid, @occurrence_count, @partial_fingerprints, @fingerprints, @stacks, @code_flows, @graphs, @graph_traversals, @related_locations, @suppressions, @baseline_state, @rank, @attachments, @hosted_viewer_uri, @work_item_uris, @provenance, @fixes, @taxa, @web_request, @web_response, @properties].hash
    end
  end
end
