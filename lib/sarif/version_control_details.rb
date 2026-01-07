# frozen_string_literal: true

module Sarif
  # Specifies the information necessary to retrieve a desired revision from a version control system.
  class VersionControlDetails
    attr_accessor :repository_uri, :revision_id, :branch, :revision_tag, :as_of_time_utc, :mapped_to, :properties

    def initialize(repository_uri:, revision_id: nil, branch: nil, revision_tag: nil, as_of_time_utc: nil, mapped_to: nil, properties: nil)
      @repository_uri = repository_uri
      @revision_id = revision_id
      @branch = branch
      @revision_tag = revision_tag
      @as_of_time_utc = as_of_time_utc
      @mapped_to = mapped_to
      @properties = properties
    end

    def to_h
      h = {}
      h["repositoryUri"] = @repository_uri
      h["revisionId"] = @revision_id unless @revision_id.nil?
      h["branch"] = @branch unless @branch.nil?
      h["revisionTag"] = @revision_tag unless @revision_tag.nil?
      h["asOfTimeUtc"] = @as_of_time_utc unless @as_of_time_utc.nil?
      h["mappedTo"] = @mapped_to&.to_h unless @mapped_to.nil?
      h["properties"] = @properties unless @properties.nil?
      h
    end

    def to_json(pretty: false)
      pretty ? JSON.pretty_generate(to_h) : JSON.generate(to_h)
    end

    def self.from_hash(h)
      return nil if h.nil?
      new(
        repository_uri: h["repositoryUri"],
        revision_id: h["revisionId"],
        branch: h["branch"],
        revision_tag: h["revisionTag"],
        as_of_time_utc: h["asOfTimeUtc"],
        mapped_to: ArtifactLocation.from_hash(h["mappedTo"]),
        properties: h["properties"]
      )
    end

    def ==(other)
      return false unless other.is_a?(VersionControlDetails)
      @repository_uri == other.repository_uri && @revision_id == other.revision_id && @branch == other.branch && @revision_tag == other.revision_tag && @as_of_time_utc == other.as_of_time_utc && @mapped_to == other.mapped_to && @properties == other.properties
    end

    alias eql? ==

    def hash
      [@repository_uri, @revision_id, @branch, @revision_tag, @as_of_time_utc, @mapped_to, @properties].hash
    end
  end
end
