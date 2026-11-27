# Runs `<PROGRAM> docs` and fails unless it exits 0 and prints EXPECTED_DOCS exactly, starting with "## screencap:".
execute_process(COMMAND ${PROGRAM} docs
        OUTPUT_VARIABLE printedDocs
        RESULT_VARIABLE exitCode)
file(READ ${EXPECTED_DOCS} expectedDocs)

# Windows writes stdout in text mode and git may check the file out with CRLF line endings.
string(REPLACE "\r" "" printedDocs "${printedDocs}")
string(REPLACE "\r" "" expectedDocs "${expectedDocs}")

if (NOT exitCode EQUAL 0)
    message(FATAL_ERROR "screencap docs exited ${exitCode}")
endif ()

if (NOT printedDocs STREQUAL expectedDocs)
    message(FATAL_ERROR "screencap docs did not print ${EXPECTED_DOCS}:\n${printedDocs}")
endif ()

string(FIND "${printedDocs}" "## screencap:" titlePosition)

if (NOT titlePosition EQUAL 0)
    message(FATAL_ERROR "screencap docs does not start with the '## screencap:' line")
endif ()
