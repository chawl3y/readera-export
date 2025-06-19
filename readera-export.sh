#!/usr/bin/env bash
#===============================================================================
#
#          FILE: readera-export
#         USAGE:  
#   DESCRIPTION: 
#         NOTES: 
#        AUTHOR: C Hawley
#       CREATED: 2025-05-28
#       UPDATED: 2025-06-19
#
#===============================================================================

set -o nounset                               # Treat unset variables as an error

# --- Argument Parsing ---
if [[ -z "${1:-}" ]]; then
  echo "Usage: $(basename "$0") <path/to/library.json> [output_file.md]"
  echo "Error: No input file provided." >&2
  exit 1
fi

INPUT_FILE="$1"
OUTPUT_FILE="${2:-my_readera_highlights.md}" # Use second argument or default filename

if [[ ! -f "$INPUT_FILE" ]]; then
  echo "Error: Input file not found: '$INPUT_FILE'" >&2
  exit 1
fi

# --- jq Command ---
jq -r '
  .docs[] |
  # Only process documents that have citations (highlights/notes)
  select(.citations | length > 0) |
  {
    title: .data.doc_file_name_title,
    citations: [
      .citations[] |
      {
        text: .note_body,
        page: .note_page,
        mark_type: .note_mark,
        extra_note: .note_extra
      }
    ]
  } |
  "# " + .title + "\n\n" +
  "## Highlights:\n" +
  (
    if (.citations | length > 0) then
      (.citations[] |
          "(Page: " + (.page | tostring) + ")\n" + "- " + .text + 
        (if (.extra_note | length > 0) then " \n---\nNote: " + .extra_note else "" end) + "\n"
      )
    else
      # This "else" block should technically not be reached due to the initial select,
      # but we keep it for robustness or if the filter ever changes.
      "- No highlights found.\n"
    end
  ) + "\n---\n"
' "$INPUT_FILE" > "$OUTPUT_FILE"

# Fix smart quotes

sed -i 's/[“”]/"/g; s/[‘’]/\x27/g' "$OUTPUT_FILE"

echo "Successfully exported highlights to '$OUTPUT_FILE'"
