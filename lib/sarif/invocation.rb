# frozen_string_literal: true

module Sarif
  # The runtime environment of the analysis tool run.
  class Invocation
    attr_accessor :command_line, :arguments, :response_files, :start_time_utc, :end_time_utc, :exit_code, :rule_configuration_overrides, :notification_configuration_overrides, :tool_execution_notifications, :tool_configuration_notifications, :exit_code_description, :exit_signal_name, :exit_signal_number, :process_start_failure_message, :execution_successful, :machine, :account, :process_id, :executable_location, :working_directory, :environment_variables, :stdin, :stdout, :stderr, :stdout_stderr, :properties

    def initialize(command_line: nil, arguments: nil, response_files: nil, start_time_utc: nil, end_time_utc: nil, exit_code: nil, rule_configuration_overrides: [], notification_configuration_overrides: [], tool_execution_notifications: [], tool_configuration_notifications: [], exit_code_description: nil, exit_signal_name: nil, exit_signal_number: nil, process_start_failure_message: nil, execution_successful:, machine: nil, account: nil, process_id: nil, executable_location: nil, working_directory: nil, environment_variables: nil, stdin: nil, stdout: nil, stderr: nil, stdout_stderr: nil, properties: nil)
      @command_line = command_line
      @arguments = arguments
      @response_files = response_files
      @start_time_utc = start_time_utc
      @end_time_utc = end_time_utc
      @exit_code = exit_code
      @rule_configuration_overrides = rule_configuration_overrides
      @notification_configuration_overrides = notification_configuration_overrides
      @tool_execution_notifications = tool_execution_notifications
      @tool_configuration_notifications = tool_configuration_notifications
      @exit_code_description = exit_code_description
      @exit_signal_name = exit_signal_name
      @exit_signal_number = exit_signal_number
      @process_start_failure_message = process_start_failure_message
      @execution_successful = execution_successful
      @machine = machine
      @account = account
      @process_id = process_id
      @executable_location = executable_location
      @working_directory = working_directory
      @environment_variables = environment_variables
      @stdin = stdin
      @stdout = stdout
      @stderr = stderr
      @stdout_stderr = stdout_stderr
      @properties = properties
    end

    def to_h
      h = {}
      h["commandLine"] = @command_line unless @command_line.nil?
      h["arguments"] = @arguments if @arguments&.any?
      h["responseFiles"] = @response_files&.map(&:to_h) if @response_files&.any?
      h["startTimeUtc"] = @start_time_utc unless @start_time_utc.nil?
      h["endTimeUtc"] = @end_time_utc unless @end_time_utc.nil?
      h["exitCode"] = @exit_code unless @exit_code.nil?
      h["ruleConfigurationOverrides"] = @rule_configuration_overrides&.map(&:to_h) if @rule_configuration_overrides&.any?
      h["notificationConfigurationOverrides"] = @notification_configuration_overrides&.map(&:to_h) if @notification_configuration_overrides&.any?
      h["toolExecutionNotifications"] = @tool_execution_notifications&.map(&:to_h) if @tool_execution_notifications&.any?
      h["toolConfigurationNotifications"] = @tool_configuration_notifications&.map(&:to_h) if @tool_configuration_notifications&.any?
      h["exitCodeDescription"] = @exit_code_description unless @exit_code_description.nil?
      h["exitSignalName"] = @exit_signal_name unless @exit_signal_name.nil?
      h["exitSignalNumber"] = @exit_signal_number unless @exit_signal_number.nil?
      h["processStartFailureMessage"] = @process_start_failure_message unless @process_start_failure_message.nil?
      h["executionSuccessful"] = @execution_successful
      h["machine"] = @machine unless @machine.nil?
      h["account"] = @account unless @account.nil?
      h["processId"] = @process_id unless @process_id.nil?
      h["executableLocation"] = @executable_location&.to_h unless @executable_location.nil?
      h["workingDirectory"] = @working_directory&.to_h unless @working_directory.nil?
      h["environmentVariables"] = @environment_variables unless @environment_variables.nil?
      h["stdin"] = @stdin&.to_h unless @stdin.nil?
      h["stdout"] = @stdout&.to_h unless @stdout.nil?
      h["stderr"] = @stderr&.to_h unless @stderr.nil?
      h["stdoutStderr"] = @stdout_stderr&.to_h unless @stdout_stderr.nil?
      h["properties"] = @properties unless @properties.nil?
      h
    end

    def to_json(pretty: false)
      pretty ? JSON.pretty_generate(to_h) : JSON.generate(to_h)
    end

    def self.from_hash(h)
      return nil if h.nil?
      new(
        command_line: h["commandLine"],
        arguments: h["arguments"],
        response_files: h["responseFiles"]&.map { |v| ArtifactLocation.from_hash(v) },
        start_time_utc: h["startTimeUtc"],
        end_time_utc: h["endTimeUtc"],
        exit_code: h["exitCode"],
        rule_configuration_overrides: h["ruleConfigurationOverrides"]&.map { |v| ConfigurationOverride.from_hash(v) } || [],
        notification_configuration_overrides: h["notificationConfigurationOverrides"]&.map { |v| ConfigurationOverride.from_hash(v) } || [],
        tool_execution_notifications: h["toolExecutionNotifications"]&.map { |v| Notification.from_hash(v) } || [],
        tool_configuration_notifications: h["toolConfigurationNotifications"]&.map { |v| Notification.from_hash(v) } || [],
        exit_code_description: h["exitCodeDescription"],
        exit_signal_name: h["exitSignalName"],
        exit_signal_number: h["exitSignalNumber"],
        process_start_failure_message: h["processStartFailureMessage"],
        execution_successful: h["executionSuccessful"],
        machine: h["machine"],
        account: h["account"],
        process_id: h["processId"],
        executable_location: ArtifactLocation.from_hash(h["executableLocation"]),
        working_directory: ArtifactLocation.from_hash(h["workingDirectory"]),
        environment_variables: h["environmentVariables"],
        stdin: ArtifactLocation.from_hash(h["stdin"]),
        stdout: ArtifactLocation.from_hash(h["stdout"]),
        stderr: ArtifactLocation.from_hash(h["stderr"]),
        stdout_stderr: ArtifactLocation.from_hash(h["stdoutStderr"]),
        properties: h["properties"]
      )
    end

    def ==(other)
      return false unless other.is_a?(Invocation)
      @command_line == other.command_line && @arguments == other.arguments && @response_files == other.response_files && @start_time_utc == other.start_time_utc && @end_time_utc == other.end_time_utc && @exit_code == other.exit_code && @rule_configuration_overrides == other.rule_configuration_overrides && @notification_configuration_overrides == other.notification_configuration_overrides && @tool_execution_notifications == other.tool_execution_notifications && @tool_configuration_notifications == other.tool_configuration_notifications && @exit_code_description == other.exit_code_description && @exit_signal_name == other.exit_signal_name && @exit_signal_number == other.exit_signal_number && @process_start_failure_message == other.process_start_failure_message && @execution_successful == other.execution_successful && @machine == other.machine && @account == other.account && @process_id == other.process_id && @executable_location == other.executable_location && @working_directory == other.working_directory && @environment_variables == other.environment_variables && @stdin == other.stdin && @stdout == other.stdout && @stderr == other.stderr && @stdout_stderr == other.stdout_stderr && @properties == other.properties
    end

    alias eql? ==

    def hash
      [@command_line, @arguments, @response_files, @start_time_utc, @end_time_utc, @exit_code, @rule_configuration_overrides, @notification_configuration_overrides, @tool_execution_notifications, @tool_configuration_notifications, @exit_code_description, @exit_signal_name, @exit_signal_number, @process_start_failure_message, @execution_successful, @machine, @account, @process_id, @executable_location, @working_directory, @environment_variables, @stdin, @stdout, @stderr, @stdout_stderr, @properties].hash
    end
  end
end
