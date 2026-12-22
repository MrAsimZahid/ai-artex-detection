// ARTEX: Managed identity token requested from the Azure metadata service
// Author: Deniz Ciftci
// A program is started with the Instance Metadata Service token address (169.254.169.254/metadata/identity/oauth2/token)
// in its command line, so it asks for an access token of the VM's managed identity.
// Azure's own agents ask for their tokens inside their own process, so such a command line is usually a person or a script (curl, wget, a shell).
// Windows and Linux. The rarest groups come first; a known automation account can be excluded after a baseline run.
config case_sensitive = false
| dataset = xdr_data
| filter event_type = ENUM.PROCESS and event_sub_type = ENUM.PROCESS_START
| filter action_process_image_command_line contains "169.254.169.254" and action_process_image_command_line contains "/metadata/identity/oauth2/token"
| alter resource = arrayindex(regextract(action_process_image_command_line, "resource=([^&\s'\"]+)"), 0)
| comp count() as hits, min(_time) as first_seen, max(_time) as last_seen, values(resource) as resources, values(actor_process_image_name) as parents, values(action_process_image_command_line) as cmds by agent_hostname, actor_effective_username, action_process_image_name
| alter cmds = arrayrange(cmds, 0, 10)
| sort asc hits
