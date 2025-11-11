"""A fake orchestrator that immediately delegates to a cyclic graph."""

from docker_variants.cycle_app2.worker import ensure_worker


def boot() -> None:
    ensure_worker()
