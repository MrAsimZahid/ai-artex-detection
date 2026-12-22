// ARTEX Detection: Ticket, certificate or password database read and turned into base64
config case_sensitive = false
| dataset = xdr_data
| filter event_type in (ACTIVE_SCRIPT, DOT_NET) or (event_type = ENUM.EVENT_LOG and action_evtlog_event_id = 4104)
| alter script = if(event_type = ENUM.EVENT_LOG, action_evtlog_message, to_string(dynamic_event_string_map))
| filter script contains "ToBase64String"
| filter script ~= "(?i)ReadAllBytes[\s\S]{0,200}[.](kirbi|ccache|pfx|p12|pem|dit|hiv)\b"
| fields _time, agent_hostname, event_type, actor_process_image_name, actor_effective_username, script
| sort desc _time
