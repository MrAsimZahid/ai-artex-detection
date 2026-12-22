// Palo Alto Cortex XDR: Azure VM Run Command, what ran on the VM
// Author: Deniz Ciftci

// Azure VM Run Command: what ran on the VM (Windows + Linux, incl. descendants)
// MITRE T1651 - Cloud Administration Command
config case_sensitive = false timeframe = 7d
| dataset = xdr_data
| filter event_type = ENUM.PROCESS and event_sub_type = ENUM.PROCESS_START
| filter action_process_image_name not in ("conhost.exe", "runcommandextension.exe", "runcommandhandlerwindows.exe")
| alter source = if(
      actor_process_image_path contains "microsoft.cplat.core.runcommand"
        or causality_actor_process_image_path contains "microsoft.cplat.core.runcommand"
        or actor_process_command_line contains "microsoft.cplat.core.runcommand", "Windows Run Command",
      actor_process_command_line contains "/var/lib/waagent/run-command"
        or actor_process_command_line contains "/var/lib/waagent/microsoft.cplat.core.runcommand"
        or action_process_image_command_line contains "/var/lib/waagent/run-command"
        or action_process_image_command_line contains "/var/lib/waagent/microsoft.cplat.core.runcommand", "Linux Run Command",
      null)
| filter source != null
     or causality_actor_process_instance_id in (
        dataset = xdr_data
        | filter event_type = ENUM.PROCESS and event_sub_type = ENUM.PROCESS_START
        | filter actor_process_image_path contains "microsoft.cplat.core.runcommand"
              or actor_process_command_line contains "/var/lib/waagent/run-command"
              or actor_process_command_line contains "/var/lib/waagent/microsoft.cplat.core.runcommand"
              or action_process_image_command_line contains "/var/lib/waagent/run-command"
              or action_process_image_command_line contains "/var/lib/waagent/microsoft.cplat.core.runcommand"
        | fields causality_actor_process_instance_id)
|alter child_command = action_process_image_command_line
| comp count() as runs,
       values(agent_hostname) as hosts,
       values(actor_process_image_name) as parent,
       values(actor_process_command_line) as parent_command,
       values(action_process_image_name) as child,
       values(action_process_username) as run_as,
       values(action_process_image_sha256) as child_sha256,
       values(source) as source,
       min(_time) as first_seen, max(_time) as last_seen
  by child_command
| sort desc runs
| fields hosts, parent, parent_command, child, child_command, run_as, child_sha256, source, runs, first_seen, last_seen
