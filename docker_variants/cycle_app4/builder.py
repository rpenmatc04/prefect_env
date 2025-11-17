from docker_variants.cycle_app4.config import get_config


def build(item: str) -> str:
    if item == "config":
        return get_config()
    raise KeyError(item)
