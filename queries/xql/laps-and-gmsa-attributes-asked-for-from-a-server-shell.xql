// ARTEX Detection: LAPS or gMSA password attribute named in a command or script
config case_sensitive = false
| dataset = xdr_data
| filter (event_type = ENUM.PROCESS and event_sub_type = ENUM.PROCESS_START) or event_type in (ACTIVE_SCRIPT, DOT_NET) or (event_type = ENUM.EVENT_LOG and action_evtlog_event_id = 4104)
| alter text = if(event_type = ENUM.PROCESS, action_process_image_command_line, if(event_type = ENUM.EVENT_LOG, action_evtlog_message, to_string(dynamic_event_string_map)))
| filter text ~= "(?i)ms-Mcs-AdmPwd|msLAPS-(Encrypted)?Password|msDS-ManagedPassword"
| comp count() as hits, min(_time) as first_seen, max(_time) as last_seen, values(actor_process_image_name) as programs, values(text) as examples by agent_hostname, actor_effective_username, event_type
| alter examples = arrayrange(examples, 0, 10)
| sort asc hits
