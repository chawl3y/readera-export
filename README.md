---
filecreated: 2025-05-28
fileupdated: 2025-05-28
filetags: [current]
---

# readera-export

## Overview

`readera-export` is a simple `bash` script that extracts your highlights and their associated notes from a ReadEra backup's `library.json` file and formats them into a clean, human-readable Markdown file. This script is designed for users who want to leverage their ReadEra highlights in external personal knowledge management systems or simply have a plain text backup of their annotations.

The script filters out standard bookmarks, focusing solely on the actual highlighted text and any additional notes you've made on those highlights.

## Features

- Extracts Highlights: Pulls all highlighted text from your ReadEra documents.
- Includes Highlight Notes: Incorporates any additional notes you've attached to your highlights.
- Markdown Output: Formats the extracted content into an ATX-style Markdown file, organized by book title with distinct sections for highlights.
- Customizable Output: Allows you to specify the output filename.
- Error Handling: Includes basic checks to ensure the input file exists.

---

## Usage

### Prerequisites

You'll need `jq` installed on your system. Most Linux distributions have `jq` available in their package managers.

For Debian/Ubuntu:

```bash
sudo apt-get install jq
```

For Fedora:

```bash
sudo dnf install jq
```

### Running the Script

Save the script: Save the script content (provided previously) into a file named `readera-export.sh` (or any other name you prefer).

Make it executable:

```bash
chmod +x readera-export.sh
```

Run the script:

```bash
./readera-export.sh <path/to/library.json> [output_file.md]
```

Replace `<path/to/library.json>` with the actual path to your `library.json` file from your ReadEra backup.  `[output_file.md]` is an optional argument. If provided, your highlights will be saved to this filename. If omitted, the output will default to `my_readera_highlights.md`.

**Examples:**

* Export to default file:

    ```bash
    ./readera-export.sh ~/Downloads/ReadEraBackup/library.json
    ```

    This will create `my_readera_highlights.md` in your current directory.

* Export to a custom file:

    ```bash
    ./readera-export.sh ~/Documents/ReadEraBackups/my_reader_data/library.json ~/notes/my_readera_annotations.md
    ```

    This will save the output to `~/notes/my_readera_annotations.md`.

# generate_schema.py

## Overview

`generate_schema.py` is a Python script designed to infer a JSON Schema from a given JSON data file. It leverages the `genson` library to analyze the structure and data types within your JSON input, producing a standardized JSON Schema that describes the data.

## Features

- JSON Schema Generation: Automatically infers a JSON Schema from any valid JSON input file.
- Structure Understanding: Provides a complete overview of all keys, their data types (string, integer, array, object, etc.), and nesting levels.
- Identifies Required Fields: The generated schema will indicate which fields are consistently present in the analyzed data (marked as required).
- Human-Readable Output: Saves the inferred schema in a pretty-printed JSON format, making it easy to read and review.

## Usage

### Prerequisites

You'll need Python 3 and the `genson` library installed. If you don't have `genson` yet, you can install it using pip:

```bash
pip install genson
```

### Running the Script

Save the script: Save the Python code into a file named generate_schema.py (or any other name you prefer).

Run the script: Place the script in the same directory as your library.json file.

```bash
python generate_schema.py
```

This will create `library_schema.json` in the same directory.

A sample of the schema file is included in this repository: `readera_schema.json`
