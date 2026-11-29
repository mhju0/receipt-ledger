# receipt-ledger
Pipeline: Korean receipt image, Azure Computer Vision OCR, LLM structuring to JSON, load into MySQL.
Portfolio repo; no license granted.

Execution: LOCAL

## Layout
- `step1_ocr.py`: OCR text from `receipts/sample.jpg`. `step2_llm.py`: OCR text to structured JSON.
- `step3_db.py`: load results into MySQL. `test_db_connection.py`: DB connectivity check.
- `receipts/`: input images (kept empty in Git). `venv/`: local virtualenv (ignored).

## Commands
- Setup: `pip install -r requirements.txt`; run the steps in order: `python step1_ocr.py`, `step2_llm.py`, `step3_db.py`.
- The scripts run at import time and call Azure, OpenAI, and MySQL. Do not run them without real credentials.

## Verify
- `scripts/check.sh` and `scripts/check.sh --fast` are identical: syntax compile of all scripts; ends with `GATE: PASS`.
- There are no tests.

## Gotchas
- Credentials come from `.env` (gitignored): `COMPUTER_VISION_KEY`, `COMPUTER_VISION_ENDPOINT`, `OPENAI_API_KEY`, `DB_HOST`, `DB_PORT`, `DB_USER`, `DB_PASSWORD`, `DB_NAME`.
- `requirements.txt` does not list `openai` or `pymysql`, which the scripts import; the local `venv/` has them.
- Receipts are personal data: never commit images under `receipts/`.

## Docs
- `README.md` (Korean).
