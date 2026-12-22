// ARTEX: curl pushes an image or creates or deletes a pod by hand
// Author: Deniz Ciftci
// Normal image pushes use docker, podman, buildah, crane or skopeo, and normal pod changes use kubectl, not curl or wget.
// A curl or wget call that writes to the registry API (/v2/NAME/manifests/TAG or /v2/NAME/blobs/uploads) is a hand-made image push.
// A curl or wget call with a bearer token that creates or deletes a pod (/api/v1/namespaces/NS/pods) is a hand-made pod change.
config case_sensitive = false
| dataset = xdr_data
| filter event_type = ENUM.PROCESS and event_sub_type = ENUM.PROCESS_START
| filter agent_os_type = ENUM.AGENT_OS_LINUX
| filter action_process_image_name in ("curl", "wget")
| filter (action_process_image_command_line ~= "/v2/\S+/(manifests/|blobs/uploads)" and action_process_image_command_line ~= "(-X\s*(PUT|POST|PATCH)\b|--request\s+(PUT|POST|PATCH)\b|--data-binary|\s-T\s|--upload-file|--method=(PUT|POST|PATCH)|--body-file|--post-file)")
    or (action_process_image_command_line ~= "/api/v1/namespaces/\S+/pods" and action_process_image_command_line ~= "Authorization:\s*Bearer" and action_process_image_command_line ~= "(--data-binary|--data\s|-d\s|-X\s*(POST|DELETE|PATCH))")
| fields _time, agent_hostname, actor_effective_username, actor_process_image_name, actor_process_command_line, action_process_image_command_line
| sort asc _time
