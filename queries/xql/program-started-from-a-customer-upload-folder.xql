// ARTEX Detection: Program started from a website's upload folder
config case_sensitive = false
| dataset = xdr_data
| filter event_type = ENUM.PROCESS and event_sub_type = ENUM.PROCESS_START
| filter agent_os_type = ENUM.AGENT_OS_WINDOWS
| filter action_process_image_path ~= "\\uploads?\\."
| filter causality_actor_process_image_name = "w3wp.exe" or action_process_image_path contains "inetpub" or action_process_image_path contains "wwwroot"
| fields _time, agent_hostname, action_process_image_path, action_process_image_command_line, action_process_image_sha256, actor_process_command_line, actor_effective_username
| sort desc _time
