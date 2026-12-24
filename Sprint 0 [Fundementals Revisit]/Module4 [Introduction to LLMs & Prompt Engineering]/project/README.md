# GlobalTech Retail Multilingual Chatbot Prototype

This project contains a strategy memo and a small Python prototype that sends a customer-support prompt to the Google Gemini API.

## Project structure

```text
project/
├── src/
│   └── gemini_bot_prototype.py
├── docs/
│   └── strategy_memo.md
├── data/
│   └── sample_translations.csv
├── .env.example
└── README.md
```

## Requirements

- Python 3.8 or later
- A Google Gemini API key with API access
- Internet connection
- The `google-generativeai` Python package

Install the package:

```bash
python -m pip install google-generativeai
```

## Configure the API key

Do not paste your real API key into the Python file or commit it to Git.

On Linux or macOS, set it in the terminal before running the program:

```bash
export GEMINI_API_KEY="your_real_api_key"
```

On Windows PowerShell:

```powershell
$env:GEMINI_API_KEY="your_real_api_key"
```

The `.env.example` file documents the expected environment-variable names. It is a template; the script reads the key from the environment and does not automatically load a `.env` file.

Optionally, set `GEMINI_MODEL` to a model name available to your API key. If it is not set, the script uses `gemini-pro`, as in the supplied starter file. If that legacy model name is unavailable for your account, set `GEMINI_MODEL` to a currently supported Gemini model name.

## Run the prototype

From the project root:

```bash
python src/gemini_bot_prototype.py
```

The script sends a sample customer complaint to Gemini and prints the generated response. It includes negative prompting and basic exception handling for missing credentials and API errors.

## Translation evaluation data

`data/sample_translations.csv` contains English source text, reference French translations, and machine-generated French translations. The memo describes how the reference and machine-generated columns can be compared using BLEU. The project does not claim a BLEU score has already been calculated.

## Important safety note

Negative prompting can guide model behavior, but it cannot guarantee that every response will be safe, correct, or policy-compliant. A production system needs additional safeguards, approved company knowledge, monitoring, human review, and escalation procedures.
