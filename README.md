# SauceDemo Test Suite

This project contains automated tests for the SauceDemo application using Robot Framework and Browser library.

## Prerequisites

Ensure the following are installed on your system:
- Python 3.8 or higher
- pip (Python package manager)
- Node.js (required for the Browser library)

### Installing Prerequisites

1. **Install Python**:
   - Download and install Python from [python.org](https://www.python.org/downloads).
   - Ensure `Add Python to PATH` is selected during installation.
   - Pip is included with Python. Verify installation:
     ```bash
     $ pip --version
     ```

3. **Install Node.js**:
   - Download and install Node.js from [nodejs.org](https://nodejs.org/en/download).
   - Verify installation:
     ```bash
     $ node --version
     $ npm --version
     ```

## Setup Instructions

1. **Create a Virtual Environment** (optional but recommended):
   ```bash
   $ python -m venv venv
   $ source venv/bin/activate  # On Windows: venv\Scripts\activate
   ```
   
2. **Clone the Repository**:
   ```bash
   $ git clone <repository-url>
   $ cd <repository-directory>
    ```
   
3. **Install tools and dependencies**:
    ```bash
    $ pip install -r requirements.txt
    ```
   
4. **Install Browser Library dependencies**:
    ```bash
    $ rfbrowser init
    ```
   
## Running Tests

1. **Go to repository root directory**
2. **Run all tests**:
   ```bash
   $ robot tests
   ```
   
## Troubleshooting
- If you encounter issues with the Browser library, try cleaning and reinitializing:
  ```bash
  $ rfbrowser clean-node
  $ rfbrowser init
  ```