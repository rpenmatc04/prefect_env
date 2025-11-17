from docker_variants.cycle_app1.beta import trigger_beta


def start_pipeline() -> str:
    """Broken attempt to patch the recursion by forwarding again."""
    return trigger_beta()
