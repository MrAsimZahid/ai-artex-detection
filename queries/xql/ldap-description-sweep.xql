// ARTEX: LDAP search for every description
// Author: Deniz Ciftci
// Shows LDAP searches that ask for every account with a filled description (description=*), where admins sometimes write passwords. Needs event 1644 on the DCs or event 30 on Windows clients.
config case_sensitive = false
| dataset = xdr_data
| filter event_type = ENUM.EVENT_LOG and action_evtlog_event_id in (1644, 30)
| alter search_filter = coalesce(json_extract_scalar(action_evtlog_data_fields, "$.param2"), json_extract_scalar(action_evtlog_data_fields, "$.SearchFilter")),
        attribute_list = coalesce(json_extract_scalar(action_evtlog_data_fields, "$.param7"), json_extract_scalar(action_evtlog_data_fields, "$.AttributeList")),
        caller = coalesce(json_extract_scalar(action_evtlog_data_fields, "$.param17"), actor_effective_username),
        returned = to_integer(json_extract_scalar(action_evtlog_data_fields, "$.param4")),
        client_ip = arrayindex(regextract(json_extract_scalar(action_evtlog_data_fields, "$.param5"), "^(\d+\.\d+\.\d+\.\d+):"), 0)
| filter action_evtlog_event_id = 30 or client_ip != null
| filter search_filter ~= "(?i)\(description=\*\)"
| alter client = if(action_evtlog_event_id = 1644, client_ip, agent_hostname)
| fields _time, agent_hostname, client, caller, search_filter, attribute_list, returned, actor_process_image_name
| sort desc _time
