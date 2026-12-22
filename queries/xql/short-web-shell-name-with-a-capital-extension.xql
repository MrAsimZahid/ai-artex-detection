// ARTEX Detection: The web server itself writes a script file
// w3wp.exe creates a file it could run afterwards. Uploads of pictures or PDFs do not match.
config case_sensitive = false
| dataset = xdr_data
| filter event_type = ENUM.FILE and event_sub_type in (ENUM.FILE_CREATE_NEW, ENUM.FILE_RENAME)
| filter agent_os_type = ENUM.AGENT_OS_WINDOWS and actor_process_image_name = "w3wp.exe"
| filter action_file_name ~= "\.(ashx|asmx|aspx|asp|asax|ascx|cshtml|config|soap|svc|php|jsp)$"
| fields _time, agent_hostname, event_sub_type, action_file_path, action_file_sha256, actor_process_command_line, actor_effective_username
| sort desc _time
