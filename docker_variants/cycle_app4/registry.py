from docker_variants.cycle_app4.builder import build


def lookup(item: str) -> str:
    return build(item)
