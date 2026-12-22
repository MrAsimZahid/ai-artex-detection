// ARTEX Detection: Commands sent to a kubelet by hand (port 10250)
// Normal Kubernetes work goes through the API server. A command line with a node's port 10250 and run, exec or pods is a person or a script.
config case_sensitive = false
| dataset = xdr_data
| filter event_type = ENUM.PROCESS and event_sub_type = ENUM.PROCESS_START
| filter action_process_image_command_line ~= ":10250/(run|exec|attach|portforward|cri|pods|runningpods|logs|containerLogs)"
| bin _time span = 1h
| comp count() as calls, values(action_process_image_name) as programs, values(actor_process_image_name) as parents, values(action_process_image_command_line) as commands by _time, agent_hostname, actor_effective_username
| alter commands = arrayrange(commands, 0, 20)
| sort desc calls
