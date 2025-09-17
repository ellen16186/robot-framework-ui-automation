import os

_COMMON = {
    "BROWSER": os.getenv("RF_BROWSER", "chrome"),
    "HEADLESS": os.getenv("RF_HEADLESS", "True"),
    "DEFAULT_TIMEOUT": "10s",
    "WINDOW_SIZE": os.getenv("RF_WINDOW_SIZE", "1920,1080"),
}

_ENVS = {
    "localhost": {"BASE_URL": "http://localhost:8080/"},
    "staging":   {"BASE_URL": "https://www.saucedemo.com"},
    "prod":      {"BASE_URL": "https://www.saucedemo.com"},
}

def get_variables(env: str = None):
    env = env or os.getenv("RF_ENV", "staging")
    if env not in _ENVS:
        raise ValueError(f"Unknown ENV '{env}'. Allowed: {list(_ENVS.keys())}")
    merged = {**_COMMON, **_ENVS[env]}
    
    # All saucedemo users
    merged["STANDARD_USER"] = os.getenv("STANDARD_USER", "standard_user")
    merged["LOCKED_USER"] = os.getenv("LOCKED_USER", "locked_out_user")
    merged["PROBLEM_USER"] = os.getenv("PROBLEM_USER", "problem_user")
    merged["PERFORMANCE_USER"] = os.getenv("PERFORMANCE_USER", "performance_glitch_user")
    merged["ERROR_USER"] = os.getenv("ERROR_USER", "error_user")
    merged["VISUAL_USER"] = os.getenv("VISUAL_USER", "visual_user")
    
    # Shared password for all users
    merged["SHARED_PASSWORD"] = os.getenv("SHARED_PASSWORD", "secret_sauce")
    
    print(f"[env_loader] ENV={env} BASE_URL={merged['BASE_URL']} BROWSER={merged['BROWSER']}")
    return merged
