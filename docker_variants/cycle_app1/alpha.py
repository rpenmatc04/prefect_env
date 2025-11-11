from docker_variants.cycle_app1.beta import trigger_beta


def start_pipeline() -> str:
    """Entrypoint that immediately delegates to beta."""
    return trigger_beta()
