
#!/usr/bin/python3

from ansible.module_utils.basic import AnsibleModule
import subprocess


def run_systemctl(action, service):
    return subprocess.run(
        ["systemctl", action, service],
        capture_output=True,
        text=True
    )


def main():

    module = AnsibleModule(
        argument_spec={
            "service_name": {
                "type": "str",
                "required": True
            },
            "state": {
                "type": "str",
                "choices": ["started", "stopped"],
                "default": "started"
            }
        },
        supports_check_mode=True
    )

    service = module.params["service_name"]
    desired_state = module.params["state"]

    status = run_systemctl("is-active", service)

    is_active = (
        status.returncode == 0
        and status.stdout.strip() == "active"
    )

    if desired_state == "started" and is_active:
        module.exit_json(
            changed=False,
            service=service,
            state="started",
            msg="Service is already running."
        )

    if desired_state == "stopped" and not is_active:
        module.exit_json(
            changed=False,
            service=service,
            state="stopped",
            msg="Service is already stopped."
        )

    if module.check_mode:
        module.exit_json(
            changed=True,
            service=service,
            state=desired_state,
            msg="Service would be changed."
        )

    action = "start" if desired_state == "started" else "stop"

    result = run_systemctl(action, service)

    if result.returncode != 0:
        module.fail_json(
            msg="Failed to change service state.",
            stderr=result.stderr
        )

    verify = run_systemctl("is-active", service)

    if desired_state == "started":
        success = (
            verify.returncode == 0
            and verify.stdout.strip() == "active"
        )
    else:
        success = verify.stdout.strip() != "active"

    if not success:
        module.fail_json(
            msg="Service did not reach the requested state.",
            service=service,
            output=verify.stdout,
            error=verify.stderr
        )

    module.exit_json(
        changed=True,
        service=service,
        state=desired_state,
        msg="Service state changed successfully."
    )


if __name__ == "__main__":
    main()
