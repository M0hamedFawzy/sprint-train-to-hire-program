# TerminalMind Labs: Core CLI Text Processors Quick-Reference

**Classification:** INTERNAL PUBLIC  
**Target Audience:** MLOps Engineering / Data Science Teams  
**Environment Context:** Headless Linux (Kali / Debian / Ubuntu)

Welcome to TerminalMind Labs. Since our primary operational footprint consists of highly secured, headless AI infrastructure, graphical tools and heavy IDEs are strictly unavailable. To minimize system overhead during data preparation and ML log ingestion, you must rely on standard POSIX text processing utilities.

This reference sheet covers the essential commands required to parse, filter, and format raw datasets directly from the command line.

---

## 1. `cat` (Concatenate)
The standard tool for reading files sequentially and writing them to standard output (stdout). In our data pipelines, `cat` is typically used as the entry point to feed a raw file into a chain of commands.

**Basic Syntax:**
```bash
cat [filename]
```

**Common Usage:**
```bash
# Stream the contents of a server log into the terminal
cat raw_logs.csv
```

---

## 2. `grep` (Global Regular Expression Print)
Used to search text for lines matching a specific pattern. It acts as our primary filtering tool for isolating relevant data points (like errors, anomalies, or specific IP addresses) from massive server dumps.

**Basic Syntax:**
```bash
grep [options] "search_string" [filename]
```

**Key Flag:**
*   `-i` : Ignore case distinctions. Matches both uppercase and lowercase characters.

**Common Usage:**
```bash
# Extract all lines containing the word 'error', 'ERROR', or 'Error'
grep -i "error" server_output.log
```

---

## 3. `uniq` (Report or Omit Repeated Lines)
Filters out adjacent matching lines from an input stream. It is essential for deduplicating repeated logs or identical error flags during rapid server polling.

*Note: `uniq` only detects duplicates that are directly adjacent (consecutive) to one another.*

**Basic Syntax:**
```bash
uniq [input]
```

**Common Usage:**
```bash
# Remove consecutive duplicate log entries from a stream
uniq
```

---

## 4. `tr` (Translate)
Translates, squeezes, or deletes characters from standard input, writing to standard output. We heavily use `tr` to format raw text outputs for data science pipelines (e.g., converting multiline outputs into single comma-separated strings).

**Basic Syntax:**
```bash
tr [SET1] [SET2]
```

**Key Concept:** Character Replacement
`tr` takes characters from SET1 and replaces them with the corresponding characters in SET2. It does not accept full strings or regular expressions, only individual characters or escape sequences like `\n` (newline) and `\t` (tab).

**Common Usage:**
```bash
# Replace all newline characters with commas to flatten a list
tr '\n' ','
```

---

## Core Pipeline Operators

To build efficient one-liners, you must connect these utilities using standard shell operators.

### The Pipe (`|`)
Takes the standard output (stdout) of the command on the left and passes it as standard input (stdin) to the command on the right.

```bash
# Read a file AND THEN filter it for the word "timeout"
cat dataset.csv | grep -i "timeout"
```

### The Redirect (`>`)
Takes the final standard output of a command or pipeline and writes it to a file. **Warning:** This will overwrite the target file if it already exists.

```bash
# Filter for "timeout" AND THEN save the result to a new file
cat dataset.csv | grep -i "timeout" > cleaned_timeouts.csv
```

---
*Maintained by Yuki Tanaka, Senior MLOps Engineer.*
*For advanced data transformations, request access to the `awk` and `sed` internal wikis.*