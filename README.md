# Robot Framework UI Automation

A comprehensive **Robot Framework** test automation project using **Python + Selenium** for web application testing with visual regression capabilities.

## 🎯 Features

- **Page Object Model** with keyword-driven approach
- **Multi-environment support** (localhost, staging, prod)
- **Cross-browser testing** (Chrome, Firefox, Edge)
- **Visual regression testing** with baseline comparison
- **CI/CD ready** with GitHub Actions
- **Environment variables** management with `.env` support
- **Comprehensive reporting** with screenshots

## 🛠️ Tech Stack

- **Robot Framework 7.0.1**
- **Selenium WebDriver 4.23.1**
- **Python 3.11+**
- **PIL (Pillow)** for visual testing
- **PyYAML** for configuration

## 📋 Prerequisites

- Python 3.11 or higher
- One of: Chrome, Firefox, or Edge browser
- Git (for cloning)

## 🚀 Quick Start

### 1. Clone & Setup
```bash
git clone <repository-url>
cd robot-framework-project
python -m venv .venv

# Activate virtual environment
# macOS/Linux:
source .venv/bin/activate
# Windows:
.venv\Scripts\activate

pip install -r requirements.txt
```

### 2. Environment Configuration
```bash
# Copy environment template
cp .env.example .env

# Edit .env with your settings (optional - defaults work)
```

### 3. Run Tests
```bash
# Run all tests (default: staging environment, headless Chrome)
robot --variablefile resources/variables/env_loader.py:staging -d reports tests

# Run specific test suite
robot --variablefile resources/variables/env_loader.py:staging -d reports tests/smoke

# Run with different browser
robot --variable BROWSER:firefox --variablefile resources/variables/env_loader.py:staging -d reports tests
```

## 🌍 Environment Management

### Available Environments
- **localhost** - Local development server
- **staging** - Staging environment (default)
- **prod** - Production environment

### Usage Examples
```bash
# Explicit environment via CLI
robot --variablefile resources/variables/env_loader.py:prod -d reports tests

# Environment via ENV variable
export RF_ENV=staging
robot --variablefile resources/variables/env_loader.py -d reports tests

# Windows PowerShell
$env:RF_ENV="staging"
robot --variablefile resources/variables/env_loader.py -d reports tests
```

## 🌐 Browser Configuration

### Supported Browsers
- **Chrome** (default)
- **Firefox** 
- **Edge**

### Browser Options
```bash
# Different browsers
robot --variable BROWSER:firefox --variablefile resources/variables/env_loader.py:staging -d reports tests
robot --variable BROWSER:edge --variablefile resources/variables/env_loader.py:staging -d reports tests

# Headed mode (show browser UI)
robot --variable HEADLESS:False --variablefile resources/variables/env_loader.py:staging -d reports tests

# Custom window size
robot --variable WINDOW_SIZE:1366,768 --variablefile resources/variables/env_loader.py:staging -d reports tests
```

## 👁️ Visual Testing

### Run Visual Tests
```bash
# First run creates baseline images
robot --variablefile resources/variables/env_loader.py:staging -d reports tests/visual

# Subsequent runs compare against baseline
robot --variablefile resources/variables/env_loader.py:staging -d reports tests/visual
```

### Visual Test Configuration
- **Baseline images**: Stored in `snapshots/baseline/` directory
- **Current screenshots**: Captured in `snapshots/` during test runs
- **Diff images**: Generated when visual differences exceed threshold
- **Threshold**: Default 3% difference tolerance (configurable)

### Visual Test Workflow
1. **First run**: Creates baseline images automatically
2. **Subsequent runs**: Compares current vs baseline
3. **Failures**: Generates diff images showing differences
4. **Update baseline**: Replace files in `snapshots/baseline/` when UI changes are expected

## 📊 Test Reports

After test execution, reports are generated in `reports/` directory:
- **report.html** - High-level test results summary
- **log.html** - Detailed execution log with screenshots
- **output.xml** - Raw test data (for CI/CD integration)

## 📁 Project Structure

```
robot-framework-project/
├── README.md
├── requirements.txt
├── .env                          # Environment variables (ignored by git)
├── .env.example                  # Environment template
├── robot.yaml                    # Robot Framework configuration
├── resources/
│   ├── keywords/                 # Reusable test keywords
│   │   ├── base_keywords.robot
│   │   ├── login_page.robot
│   │   └── inventory_page.robot
│   ├── variables/                # Test data and configuration
│   │   ├── env_loader.py         # Multi-environment loader
│   │   └── testdata/
│   │       └── users.csv
│   └── locators/                 # UI element locators (YAML)
│       ├── login.yml
│       └── inventory.yml
├── libs/                         # Custom Python libraries
│   ├── base_page.py              # Serenity-style base page
│   ├── browser.py                # Cross-browser helper
│   └── visual_diff/
│       └── diff.py               # Visual comparison library
├── tests/                        # Test suites
│   ├── smoke/                    # Critical path tests
│   │   └── e2e_checkout.robot
│   ├── negative/                 # Error scenario tests
│   │   └── login_negative.robot
│   └── visual/                   # Visual regression tests
│       └── inventory_visual.robot
├── snapshots/                    # Visual testing images
│   └── baseline/                 # Baseline images for comparison
├── reports/                      # Test execution reports (auto-generated)
└── .github/
    └── workflows/
        └── ci.yml                # GitHub Actions CI/CD pipeline
```

## 🔧 Advanced Usage

### Running Specific Test Tags
```bash
# Run only smoke tests
robot --include smoke --variablefile resources/variables/env_loader.py:staging -d reports tests

# Run only visual tests
robot --include visual --variablefile resources/variables/env_loader.py:staging -d reports tests

# Exclude negative tests
robot --exclude negative --variablefile resources/variables/env_loader.py:staging -d reports tests
```

### Custom Test Data
Edit `resources/variables/testdata/users.csv` to add more test users or modify existing ones.

### Adding New Environments
1. Add environment to `_ENVS` in `resources/variables/env_loader.py`
2. Set appropriate `BASE_URL` for the new environment
3. Use: `robot --variablefile resources/variables/env_loader.py:your_env -d reports tests`

## 🚀 CI/CD Integration

### GitHub Actions
The project includes a complete CI/CD pipeline (`.github/workflows/ci.yml`) that:
- Runs tests on Ubuntu, Windows, and macOS
- Tests with Chrome and Firefox browsers
- Uploads test reports as artifacts
- Runs on every push and pull request

### Other CI Systems
Use the `output.xml` file for integration with Jenkins, Azure DevOps, or other CI systems.

## 🐛 Troubleshooting

### Common Issues

**Browser driver issues:**
```bash
# Selenium Manager handles drivers automatically, but if issues occur:
pip install --upgrade selenium
```

**Permission errors on macOS/Linux:**
```bash
chmod +x .venv/bin/activate
```

**Visual test failures:**
- Check if UI has legitimately changed
- Update baseline images if changes are expected
- Adjust threshold in visual test if needed

**Environment variable not found:**
- Ensure `.env` file exists and contains required variables
- Check variable names match between `.env` and `env_loader.py`

## 📝 Writing New Tests

### 1. Create Test File
```robot
*** Settings ***
Library    SeleniumLibrary
Resource   ../../resources/keywords/base_keywords.robot
Variables  ../../resources/variables/env_loader.py

Suite Setup       Open Browser To Base Url
Suite Teardown    Close All Browsers

*** Test Cases ***
Your Test Name
    [Tags]    your_tag
    # Your test steps here
```

### 2. Add New Keywords
Add reusable keywords to appropriate files in `resources/keywords/`

### 3. Add New Locators
Add UI element locators to YAML files in `resources/locators/`

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Add tests for new functionality
4. Ensure all tests pass
5. Submit a pull request

## 🎯 Demo Application

This project tests the **SauceDemo** application (https://www.saucedemo.com), which provides:
- Multiple user types for testing different scenarios
- E-commerce workflow (login → browse → cart → checkout)
- Consistent UI for visual regression testing

### Demo Credentials
- **Standard User**: `standard_user / secret_sauce`
- **Locked User**: `locked_out_user / secret_sauce`
- **Problem User**: `problem_user / secret_sauce`
- **Performance User**: `performance_glitch_user / secret_sauce`

*Note: These are public demo credentials. In real projects, use secure credential management.*