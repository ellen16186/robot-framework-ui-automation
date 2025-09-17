from robot.api.deco import keyword
from robot.libraries.BuiltIn import BuiltIn
from SeleniumLibrary import SeleniumLibrary
from selenium import webdriver

def _get_bool(value, default=False):
    if value is None:
        return default
    if isinstance(value, bool):
        return value
    s = str(value).strip().lower()
    return s in ("1","true","yes","y","on")

@keyword("Open Configured Browser")
def open_configured_browser(url: str = None):
    bi = BuiltIn()
    sl: SeleniumLibrary = bi.get_library_instance("SeleniumLibrary")

    browser = bi.get_variable_value("${BROWSER}", default="chrome").lower()
    headless = _get_bool(bi.get_variable_value("${HEADLESS}", default=True))
    window_size = bi.get_variable_value("${WINDOW_SIZE}", default="1920,1080")

    if browser in ("chrome", "gc"):
        opts = webdriver.ChromeOptions()
        if headless:
            opts.add_argument("--headless=new")
        opts.add_argument(f"--window-size={window_size}")
        opts.add_argument("--no-sandbox")
        opts.add_argument("--disable-dev-shm-usage")
        opts.add_argument("--disable-password-manager-reauthentication")
        opts.add_experimental_option("useAutomationExtension", False)
        opts.add_experimental_option("excludeSwitches", ["enable-automation"])
        prefs = {
            "credentials_enable_service": False,
            "profile.password_manager_enabled": False
        }
        opts.add_experimental_option("prefs", prefs)
        driver = webdriver.Chrome(options=opts)
    elif browser in ("edge", "msedge"):
        opts = webdriver.EdgeOptions()
        if headless:
            opts.add_argument("--headless=new")
        opts.add_argument(f"--window-size={window_size}")
        driver = webdriver.Edge(options=opts)
    elif browser in ("firefox", "ff"):
        opts = webdriver.FirefoxOptions()
        if headless:
            opts.add_argument("-headless")
        driver = webdriver.Firefox(options=opts)
        w, h = (int(x) for x in str(window_size).split(","))
        driver.set_window_size(w, h)
    else:
        raise AssertionError(f"Unsupported browser: {browser}. Use chrome|edge|firefox")

    sl.register_driver(driver, alias=browser)
    if url:
        driver.get(url)
