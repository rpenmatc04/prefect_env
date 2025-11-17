from docker_variants.cycle_app4.registry import lookup


def get_config() -> str:
    return lookup("config")
