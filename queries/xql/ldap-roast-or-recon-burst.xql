// ARTEX: LDAP roast search or recon burst
// Author: Deniz Ciftci
// Shows one caller's LDAP searches per hour when they include a roasting or password search (description, SPN, AS-REP, delegation, LAPS or gMSA) or three different discovery types. Needs event 1644 on the DCs or event 30 on Windows clients.
config case_sensitive = false
| dataset = xdr_data
| filter event_type = ENUM.EVENT_LOG and action_evtlog_event_id in (1644, 30)
| alter search_filter = coalesce(json_extract_scalar(action_evtlog_data_fields, "$.param2"), json_extract_scalar(action_evtlog_data_fields, "$.SearchFilter")),
        attribute_list = coalesce(json_extract_scalar(action_evtlog_data_fields, "$.param7"), json_extract_scalar(action_evtlog_data_fields, "$.AttributeList")),
        caller = coalesce(json_extract_scalar(action_evtlog_data_fields, "$.param17"), actor_effective_username),
        returned = to_integer(json_extract_scalar(action_evtlog_data_fields, "$.param4")),
        client_ip = arrayindex(regextract(json_extract_scalar(action_evtlog_data_fields, "$.param5"), "^(\d+\.\d+\.\d+\.\d+):"), 0)
| filter action_evtlog_event_id = 30 or client_ip != null
| alter client = if(action_evtlog_event_id = 1644, client_ip, agent_hostname),
        machine_caller = if(caller ~= "\$$" or caller ~= "(?i)^nt authority", 1, 0)
| alter query_type = if(search_filter ~= "(?i)\(description=\*\)", "Description sweep",
        if(search_filter ~= "(?i)\(description=[^)]*(pass|pwd)[^)]*\)", "Password word in description",
        if(search_filter ~= "(?i)\(servicePrincipalName=\*\)", "Kerberoast recon",
        if(search_filter ~= "(?i)userAccountControl(&|:1\.2\.840\.113556\.1\.4\.803:=)4194304", "AS-REP roast recon",
        if(search_filter ~= "(?i)msDS-AllowedToDelegateTo|msDS-AllowedToActOnBehalfOfOtherIdentity|userAccountControl(&|:1\.2\.840\.113556\.1\.4\.803:=)524288", "Delegation recon",
        if(attribute_list ~= "(?i)ms-Mcs-AdmPwd|msLAPS-|msDS-ManagedPassword" and machine_caller = 0, "LAPS or gMSA password read",
        if(search_filter ~= "(?i)pKICertificateTemplate|PKI-Certificate-Template|pKIEnrollmentService|certificationAuthority", "AD CS recon",
        if(search_filter ~= "(?i)adminCount=1", "Admin recon",
        if(search_filter ~= "(?i)objectClass=user|objectCategory=person|sAMAccountType=805306368", "User enumeration",
        if(search_filter ~= "(?i)objectClass=group|objectCategory=group", "Group enumeration",
        if(search_filter ~= "(?i)objectClass=computer|sAMAccountType=805306369", "Computer enumeration", "Other")))))))))))
| filter query_type != "Other"
| alter strong = if(query_type in ("Description sweep", "Password word in description", "Kerberoast recon", "AS-REP roast recon", "Delegation recon", "LAPS or gMSA password read"), 1, 0)
| bin _time span = 1h
| comp count() as searches, count_distinct(query_type) as search_types, max(strong) as strong_hit, values(query_type) as types, values(search_filter) as filters, values(attribute_list) as attributes, values(actor_process_image_name) as programs, values(agent_hostname) as reported_by, sum(returned) as returned_total by _time, client, caller
| filter strong_hit = 1 or search_types >= 3
| sort desc _time
