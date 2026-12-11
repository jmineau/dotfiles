# Opt-in: pip refuses to install outside a virtual environment, so nothing
# lands in the system or user Python by accident. Source from ~/.bashrc.
# Do NOT source this where you install with pip inside conda or pixi
# environments: pip does not count those as virtual environments and would
# refuse there too. `uv pip` is not affected.
export PIP_REQUIRE_VIRTUALENV=true
