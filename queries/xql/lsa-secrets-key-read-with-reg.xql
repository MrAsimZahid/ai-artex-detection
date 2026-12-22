// ARTEX Detection: reg.exe reads or saves the password parts of the registry
config case_sensitive = false
| dataset = xdr_data
| filter event_type = ENUM.PROCESS and event_sub_type = ENUM.PROCESS_START
| filter action_process_image_name = "reg.exe"
| filter action_process_image_command_line ~= "\b(save|export)\s+\W?(HKLM|HKEY_LOCAL_MACHINE)\\(SECURITY|SAM|SYSTEM)\W?\s" or action_process_image_command_line ~= "\b(query|save|export)\s+\W?(HKLM|HKEY_LOCAL_MACHINE)\\SECURITY\\Policy\\Secrets"
| fields _time, agent_hostname, action_process_image_command_line, actor_process_image_name, actor_process_command_line, actor_effective_username
| sort desc _time
