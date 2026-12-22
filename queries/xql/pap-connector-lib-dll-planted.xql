// ARTEX Detection: pap_connector_lib.dll written or loaded
// Author: Deniz Ciftci
// The Entra provisioning agent tries to load pap_connector_lib.dll but Microsoft's installer does not ship it, so any file of that name or any load of it shows who put it there.
config case_sensitive = false
| dataset = xdr_data
| filter agent_os_type = ENUM.AGENT_OS_WINDOWS
| filter (event_type = ENUM.FILE and action_file_name = "pap_connector_lib.dll") or (event_type = ENUM.LOAD_IMAGE and action_module_path contains "pap_connector_lib.dll")
| alter file_path = if(event_type = ENUM.FILE, action_file_path, action_module_path)
| alter place = if(file_path contains "microsoft azure ad connect provisioning agent", "agent folder", file_path contains "system32", "System32", "other")
| fields _time, agent_hostname, event_type, event_sub_type, file_path, place, actor_process_image_path, actor_process_command_line, actor_effective_username, action_file_sha256, action_module_sha256
| sort asc _time
