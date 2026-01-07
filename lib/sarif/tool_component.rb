# frozen_string_literal: true

module Sarif
  # A component, such as a plug-in or the driver, of the analysis tool that was run.
  class ToolComponent
    attr_accessor :guid, :name, :organization, :product, :product_suite, :short_description, :full_description, :full_name, :version, :semantic_version, :dotted_quad_file_version, :release_date_utc, :download_uri, :information_uri, :global_message_strings, :notifications, :rules, :taxa, :locations, :language, :contents, :is_comprehensive, :localized_data_semantic_version, :minimum_required_localized_data_semantic_version, :associated_component, :translation_metadata, :supported_taxonomies, :properties

    def initialize(guid: nil, name:, organization: nil, product: nil, product_suite: nil, short_description: nil, full_description: nil, full_name: nil, version: nil, semantic_version: nil, dotted_quad_file_version: nil, release_date_utc: nil, download_uri: nil, information_uri: nil, global_message_strings: nil, notifications: [], rules: [], taxa: [], locations: [], language: "en-US", contents: ["localizedData", "nonLocalizedData"], is_comprehensive: false, localized_data_semantic_version: nil, minimum_required_localized_data_semantic_version: nil, associated_component: nil, translation_metadata: nil, supported_taxonomies: [], properties: nil)
      @guid = guid
      @name = name
      @organization = organization
      @product = product
      @product_suite = product_suite
      @short_description = short_description
      @full_description = full_description
      @full_name = full_name
      @version = version
      @semantic_version = semantic_version
      @dotted_quad_file_version = dotted_quad_file_version
      @release_date_utc = release_date_utc
      @download_uri = download_uri
      @information_uri = information_uri
      @global_message_strings = global_message_strings
      @notifications = notifications
      @rules = rules
      @taxa = taxa
      @locations = locations
      @language = language
      @contents = contents
      @is_comprehensive = is_comprehensive
      @localized_data_semantic_version = localized_data_semantic_version
      @minimum_required_localized_data_semantic_version = minimum_required_localized_data_semantic_version
      @associated_component = associated_component
      @translation_metadata = translation_metadata
      @supported_taxonomies = supported_taxonomies
      @properties = properties
    end

    def to_h
      h = {}
      h["guid"] = @guid unless @guid.nil?
      h["name"] = @name
      h["organization"] = @organization unless @organization.nil?
      h["product"] = @product unless @product.nil?
      h["productSuite"] = @product_suite unless @product_suite.nil?
      h["shortDescription"] = @short_description&.to_h unless @short_description.nil?
      h["fullDescription"] = @full_description&.to_h unless @full_description.nil?
      h["fullName"] = @full_name unless @full_name.nil?
      h["version"] = @version unless @version.nil?
      h["semanticVersion"] = @semantic_version unless @semantic_version.nil?
      h["dottedQuadFileVersion"] = @dotted_quad_file_version unless @dotted_quad_file_version.nil?
      h["releaseDateUtc"] = @release_date_utc unless @release_date_utc.nil?
      h["downloadUri"] = @download_uri unless @download_uri.nil?
      h["informationUri"] = @information_uri unless @information_uri.nil?
      h["globalMessageStrings"] = @global_message_strings unless @global_message_strings.nil?
      h["notifications"] = @notifications&.map(&:to_h) if @notifications&.any?
      h["rules"] = @rules&.map(&:to_h) if @rules&.any?
      h["taxa"] = @taxa&.map(&:to_h) if @taxa&.any?
      h["locations"] = @locations&.map(&:to_h) if @locations&.any?
      h["language"] = @language if @language && @language != "en-US"
      h["contents"] = @contents&.map(&:to_s) if @contents&.any?
      h["isComprehensive"] = @is_comprehensive if @is_comprehensive
      h["localizedDataSemanticVersion"] = @localized_data_semantic_version unless @localized_data_semantic_version.nil?
      h["minimumRequiredLocalizedDataSemanticVersion"] = @minimum_required_localized_data_semantic_version unless @minimum_required_localized_data_semantic_version.nil?
      h["associatedComponent"] = @associated_component&.to_h unless @associated_component.nil?
      h["translationMetadata"] = @translation_metadata&.to_h unless @translation_metadata.nil?
      h["supportedTaxonomies"] = @supported_taxonomies&.map(&:to_h) if @supported_taxonomies&.any?
      h["properties"] = @properties unless @properties.nil?
      h
    end

    def to_json(pretty: false)
      pretty ? JSON.pretty_generate(to_h) : JSON.generate(to_h)
    end

    def self.from_hash(h)
      return nil if h.nil?
      new(
        guid: h["guid"],
        name: h["name"],
        organization: h["organization"],
        product: h["product"],
        product_suite: h["productSuite"],
        short_description: MultiformatMessageString.from_hash(h["shortDescription"]),
        full_description: MultiformatMessageString.from_hash(h["fullDescription"]),
        full_name: h["fullName"],
        version: h["version"],
        semantic_version: h["semanticVersion"],
        dotted_quad_file_version: h["dottedQuadFileVersion"],
        release_date_utc: h["releaseDateUtc"],
        download_uri: h["downloadUri"],
        information_uri: h["informationUri"],
        global_message_strings: h["globalMessageStrings"],
        notifications: h["notifications"]&.map { |v| ReportingDescriptor.from_hash(v) } || [],
        rules: h["rules"]&.map { |v| ReportingDescriptor.from_hash(v) } || [],
        taxa: h["taxa"]&.map { |v| ReportingDescriptor.from_hash(v) } || [],
        locations: h["locations"]&.map { |v| ArtifactLocation.from_hash(v) } || [],
        language: h["language"] || "en-US",
        contents: h.key?("contents") ? h["contents"] : ["localizedData", "nonLocalizedData"],
        is_comprehensive: h.key?("isComprehensive") ? h["isComprehensive"] : false,
        localized_data_semantic_version: h["localizedDataSemanticVersion"],
        minimum_required_localized_data_semantic_version: h["minimumRequiredLocalizedDataSemanticVersion"],
        associated_component: ToolComponentReference.from_hash(h["associatedComponent"]),
        translation_metadata: TranslationMetadata.from_hash(h["translationMetadata"]),
        supported_taxonomies: h["supportedTaxonomies"]&.map { |v| ToolComponentReference.from_hash(v) } || [],
        properties: h["properties"]
      )
    end

    def ==(other)
      return false unless other.is_a?(ToolComponent)
      @guid == other.guid && @name == other.name && @organization == other.organization && @product == other.product && @product_suite == other.product_suite && @short_description == other.short_description && @full_description == other.full_description && @full_name == other.full_name && @version == other.version && @semantic_version == other.semantic_version && @dotted_quad_file_version == other.dotted_quad_file_version && @release_date_utc == other.release_date_utc && @download_uri == other.download_uri && @information_uri == other.information_uri && @global_message_strings == other.global_message_strings && @notifications == other.notifications && @rules == other.rules && @taxa == other.taxa && @locations == other.locations && @language == other.language && @contents == other.contents && @is_comprehensive == other.is_comprehensive && @localized_data_semantic_version == other.localized_data_semantic_version && @minimum_required_localized_data_semantic_version == other.minimum_required_localized_data_semantic_version && @associated_component == other.associated_component && @translation_metadata == other.translation_metadata && @supported_taxonomies == other.supported_taxonomies && @properties == other.properties
    end

    alias eql? ==

    def hash
      [@guid, @name, @organization, @product, @product_suite, @short_description, @full_description, @full_name, @version, @semantic_version, @dotted_quad_file_version, @release_date_utc, @download_uri, @information_uri, @global_message_strings, @notifications, @rules, @taxa, @locations, @language, @contents, @is_comprehensive, @localized_data_semantic_version, @minimum_required_localized_data_semantic_version, @associated_component, @translation_metadata, @supported_taxonomies, @properties].hash
    end
  end
end
