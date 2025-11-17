from docker_variants.cycle_app1.alpha import start_pipeline


def bubble_up() -> str:
    """Sends control back to alpha, completing the cycle."""
    return start_pipeline()
