// ARTEX: A program other than lsass.exe connects to Kerberos (port 88)
// Author: Deniz Ciftci
// On Windows, Kerberos tickets are asked for by lsass.exe. A program that opens its own connection to a domain controller's
// port 88 builds its own requests, as Rubeus, Impacket and Kekeo do for Kerberoast, AS-REP roast and pass-the-ticket.
// Windows only. A known product that does its own Kerberos (a Java app, an identity sensor) can be excluded after a baseline run.
config case_sensitive = false
| dataset = xdr_data
| filter event_type = ENUM.NETWORK and event_sub_type in (ENUM.NETWORK_STREAM_CONNECT, ENUM.NETWORK_STREAM_CONNECT_FAILED)
| filter agent_os_type = ENUM.AGENT_OS_WINDOWS and action_remote_port = 88
| filter actor_process_image_name != "lsass.exe"
| comp count() as connections, min(_time) as first_seen, max(_time) as last_seen, values(action_remote_ip) as dcs, values(actor_process_image_path) as paths, values(actor_process_command_line) as cmds by agent_hostname, actor_effective_username, actor_process_image_name
| alter cmds = arrayrange(cmds, 0, 10)
| sort asc connections
