from docker_variants.cycle_app3.loader import load


def enrich() -> str:
    loaded = load()
    return loaded["resolver"].upper()
