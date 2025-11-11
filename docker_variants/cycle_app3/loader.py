from docker_variants.cycle_app3.resolver import resolve


def load() -> dict[str, str]:
    return {"resolver": resolve()}
