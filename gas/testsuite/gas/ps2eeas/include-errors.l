.include 'x'
  msg p.s(2) : error: Include file name must be a quoted string, ".include 'x'"
  exit 3
.include "nonexist";.word 1
  msg p.s(2) : error: Could not open file nonexist, ".include "nonexist""
  exit 3
.include "nonexist" x
  msg p.s(2) : error: Could not open file nonexist, ".include "nonexist" x"
  exit 3
.include "nonexist",
  msg p.s(2) : error: Could not open file nonexist, ".include "nonexist","
  exit 3
.include "."
  msg p.s(2) : error: Could not open file ., ".include ".""
  exit 3
.include "non"exist"
  msg p.s(3) : error: Could not open file non, ".include "non"exist""
  exit 3
.include "a\"b"
  msg p.s(2) : error: Could not open file a\"b, ".include "a\"b""
  exit 3
.include "nonexist
  msg p.s(3) : error: Missing closing quote, ".include "nonexist"
  exit 3
.include x"nonexist"
  msg p.s(2) : error: Include file name must be a quoted string, ".include x"nonexist""
  exit 3
