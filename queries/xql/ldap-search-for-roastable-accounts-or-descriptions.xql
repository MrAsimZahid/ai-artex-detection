// ARTEX: LDAP search for roastable accounts or descriptions
// Author: Deniz Ciftci
// Needs LDAP query logging on the domain controllers: Directory Service event 1644 with "15 Field Engineering" = 5 and low search thresholds.
// A search for every account with an SPN (servicePrincipalName=*) is Kerberoast recon.
// A search for accounts without Kerberos pre-authentication (userAccountControl bit 4194304) is AS-REP roast recon. Event 1644 writes it as userAccountControl&4194304, tools send the OID form.
// A search for every user with any description (description=*) looks for passwords written in the description field.
// Only IPv4 clients are kept, which leaves out the DC's own searches (Internal, SAM, [::1], [fe80]). Add your DCs' own IP addresses where the query says so.
config case_sensitive = false
| dataset = xdr_data
| filter event_type = ENUM.EVENT_LOG and action_evtlog_event_id = 1644
| alter search_filter = json_extract_scalar(action_evtlog_data_fields, "$.param2"),
        client = json_extract_scalar(action_evtlog_data_fields, "$.param5"),
        attribute_list = json_extract_scalar(action_evtlog_data_fields, "$.param7"),
        returned = json_extract_scalar(action_evtlog_data_fields, "$.param4"),
        caller = json_extract_scalar(action_evtlog_data_fields, "$.param17")
| filter search_filter ~= "(?i)\(servicePrincipalName=\*\)|\(userAccountControl&4194304\)|\(userAccountControl:1\.2\.840\.113556\.1\.4\.803:=4194304\)|\(description=\*\)"
| alter client_ip = arrayindex(regextract(client, "^(\d+\.\d+\.\d+\.\d+):"), 0)
| filter client_ip != null
// Add your DCs' own IP addresses here: | filter client_ip not in ("10.0.0.10", "10.0.0.11")
| fields _time, agent_hostname, client_ip, caller, search_filter, attribute_list, returned
| sort asc _time
