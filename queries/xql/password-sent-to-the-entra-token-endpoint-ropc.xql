// ARTEX: Password sent to the Entra token endpoint (ROPC)
// Author: Deniz Ciftci
// PowerShell script blocks (event 4104) that send a user name and password straight to the Entra ID token endpoint with grant_type set to password.
config case_sensitive = false
| dataset = xdr_data
| filter event_type = ENUM.EVENT_LOG and action_evtlog_event_id = 4104
| filter action_evtlog_message contains "grant_type" and action_evtlog_message contains "login.microsoftonline.com"
| filter action_evtlog_message ~= "(?i)grant_type\W{0,4}password\b"
| filter action_evtlog_message ~= "(?i)login\.microsoftonline\.com/[^/\s]+/oauth2/(v2\.0/)?token"
| fields _time, agent_hostname, actor_effective_username, action_evtlog_message
| sort desc _time
