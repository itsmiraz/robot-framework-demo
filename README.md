# Robot Framework Demo

## Setup
```bash
python -m venv venv
source venv/bin/activate  # Windows: venv\Scripts\activate
pip install -r requirements.txt
```

## Configure
Copy `.env.example` to `.env` and set credentials.

## Run Tests
```bash
python run_tests.py
python run_tests.py advanced
```

## Reports
After execution:
- report.html
- log.html
- output.xml