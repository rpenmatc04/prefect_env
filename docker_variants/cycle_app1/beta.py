from docker_variants.cycle_app1.gamma import bubble_up


def trigger_beta() -> str:
    """Calls gamma which will recurse back to alpha."""
    return bubble_up()
