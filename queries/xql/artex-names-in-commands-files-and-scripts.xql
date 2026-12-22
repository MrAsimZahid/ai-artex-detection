// ARTEX Detection: ARTEX's own names in commands, files and scripts
// CUS-777777, artx / artex names (artex_stage, artex_out), step folders like \Temp\i267 and i267_name__ files.
config case_sensitive = false
| dataset = xdr_data
| filter (event_type = ENUM.PROCESS and event_sub_type = ENUM.PROCESS_START) or (event_type = ENUM.FILE and event_sub_type in (ENUM.FILE_CREATE_NEW, ENUM.FILE_RENAME)) or event_type in (ACTIVE_SCRIPT, DOT_NET) or (event_type = ENUM.EVENT_LOG and action_evtlog_event_id = 4104)
| alter text = if(event_type = ENUM.PROCESS, concat(action_process_image_path, " ", action_process_image_command_line), if(event_type = ENUM.FILE, action_file_path, if(event_type = ENUM.EVENT_LOG, action_evtlog_message, to_string(dynamic_event_string_map))))
| filter text ~= "(?i)\b(artx|artex)(_[0-9a-z]+)?\b|\bCUS-777777\b|(/tmp/|\\temp\\+)i\d{3}\b|\bi\d{3}_[a-z0-9-]+__"
| comp count() as hits, min(_time) as first_seen, max(_time) as last_seen, values(actor_process_image_name) as programs, values(text) as examples by agent_hostname, event_type
| alter examples = arrayrange(examples, 0, 10)
| sort asc first_seen
