// ARTEX Detection: kubectl uses a login file from /tmp
config case_sensitive = false
| dataset = xdr_data
| filter event_type = ENUM.PROCESS and event_sub_type = ENUM.PROCESS_START
| filter agent_os_type = ENUM.AGENT_OS_LINUX
| filter action_process_image_command_line ~= "(KUBECONFIG=|--kubeconfig[= ])\W?/tmp/"
| comp count() as runs, min(_time) as first_seen, max(_time) as last_seen, values(actor_process_image_name) as parents, values(action_process_image_command_line) as commands by agent_hostname, actor_effective_username, action_process_image_name
| alter commands = arrayrange(commands, 0, 20)
| sort asc runs
