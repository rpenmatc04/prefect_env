from docker_variants.cycle_app1.alpha import start_pipeline


if __name__ == "__main__":
    # This call instantly loops forever because the dependency graph never terminates.
    print(start_pipeline())
