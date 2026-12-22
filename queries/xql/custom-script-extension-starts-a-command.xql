// ARTEX: Azure VM Custom Script Extension starts a command
// Author: Deniz Ciftci
// CustomScriptHandler.exe runs the command from the extension settings as SYSTEM, always as a child "cmd /C ...".
// Any base64 in the child's command line is decoded (printable characters kept, so UTF-16 PowerShell base64 reads as plain text).
config case_sensitive = false
| dataset = xdr_data
| filter event_type = ENUM.PROCESS and event_sub_type = ENUM.PROCESS_START
| filter agent_os_type = ENUM.AGENT_OS_WINDOWS
| filter actor_process_image_name = "customscripthandler.exe"
| alter b64 = arrayindex(regextract(action_process_image_command_line, "([A-Za-z0-9+/]{40,}={0,2})"), 0)
| alter decoded = if(b64 != null, arraystring(regextract(convert_from_base_64(b64), "[ -~]+"), ""), "")
| fields _time, agent_hostname, actor_process_command_line, action_process_image_command_line, decoded, actor_effective_username
| sort asc _time
