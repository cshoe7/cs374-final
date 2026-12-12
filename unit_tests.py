"""
pytest checks that ./scheme reads exactly what parser.y / scanner.l say.

pip install pytest

pytest -v unit_tests.py
"""
import os
import subprocess

import pytest

INTERP = os.environ.get("SCHEME", "./scheme")

def run(program):
    r = subprocess.run([INTERP], input=program, capture_output=True,
                       text=True, timeout=10)
    return r.returncode, r.stdout.strip(), r.stderr.strip()

"""Comparison where numbers compare by value"""
def same_text(got, want):
    g, w = got.split("\n"), want.split("\n")
    if len(g) != len(w):
        return False
    for a, b in zip(g, w):
        try:
            if float(a) != float(b):
                return False
        except ValueError:
            if a != b:
                return False
    return True

OUTPUT_CASES = [
    pytest.param("", "", id="empty-program"),
    pytest.param(" \t\n\n  ", "", id="only-whitespace"),
    pytest.param("; nothing here\n", "", id="only-a-comment"),
    pytest.param("; hi\n5", "5", id="comment-then-data"),
    pytest.param("5 ; hi", "5", id="comment-after-data"),
    pytest.param("; ( ( (\n5", "5", id="parens-in-comment-ignored"),
    pytest.param("1\t2\n3", "1\n2\n3", id="tabs-and-newlines"),
    pytest.param("42", "42", id="integer"),
    pytest.param("0", "0", id="zero"),
    pytest.param("-7", "-7", id="negative-integer"),
    pytest.param("2.5", "2.5", id="decimal"),
    pytest.param("-0.25", "-0.25", id="negative-decimal"),
    pytest.param("#t","#t", id="true"),
    pytest.param("#f", "#f", id="false"),
    pytest.param("'foo","foo",id="symbol"),
    pytest.param("'a-b?!", "a-b?!", id="symbol-with-punctuation"),
    pytest.param("'1+", "1+", id="1+-is-a-symbol"),
    pytest.param("'12abc", "12abc", id="12abc-is-a-symbol"),
    pytest.param("'#true", "#true", id="#true-is-a-symbol"),
    pytest.param("'-5", "-5", id="quoted-number"),
    pytest.param("'(1 2 3)", "(1 2 3)", id="list-of-numbers"),
    pytest.param("'()", "()", id="empty-list"),
    pytest.param("'(1 (2 3) 4)", "(1 (2 3) 4)", id="nested-list"),
    pytest.param("'(a 1 #t)", "(a 1 #t)", id="mixed-list"),
    pytest.param("'(  1   2  )", "(1 2)", id="spaces-inside-parens"),
    pytest.param("1 '(a) #f", "1\n(a)\n#f", id="results-in-order"),
]


@pytest.mark.parametrize("program, expected", OUTPUT_CASES)
def test_output(program, expected):
    _, out, _ = run(program)
    assert same_text(out, expected), f"wanted {expected!r}, got {out!r}"

@pytest.mark.parametrize("program", [
    pytest.param("(1 2", id="missing-close-paren"),
    pytest.param(")",    id="extra-close-paren"),
    pytest.param("'",    id="quote-with-nothing-after"),
])
def test_syntax_error(program):
    code, out, err = run(program)
    assert code != 0, "should exit with a nonzero status"
    assert "error" in (out + err).lower(), f"no error message, got {(out + err)!r}"