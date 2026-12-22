// ARTEX Detection: Script or command reads a kubeconfig on a Windows machine
config case_sensitive = false
| dataset = xdr_data
| filter agent_os_type = ENUM.AGENT_OS_WINDOWS
| filter (event_type = ENUM.PROCESS and event_sub_type = ENUM.PROCESS_START) or event_type in (ACTIVE_SCRIPT, DOT_NET) or (event_type = ENUM.EVENT_LOG and action_evtlog_event_id = 4104)
| alter text = if(event_type = ENUM.PROCESS, action_process_image_command_line, if(event_type = ENUM.EVENT_LOG, action_evtlog_message, to_string(dynamic_event_string_map)))
| filter text ~= "(?i)(Get-Content|ReadAllText|ReadAllBytes|Copy-Item|\b(gc|cat|type|copy))\b[\s\S]{0,200}(kubeconfig|[.]kube\W{1,2}config)"
| fields _time, agent_hostname, event_type, actor_process_image_name, actor_effective_username, text
| sort desc _time
