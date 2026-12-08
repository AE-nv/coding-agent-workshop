from slug import slugify


def test_simple_title():
    assert slugify("Hello World") == "hello-world"


def test_punctuation_is_removed():
    assert slugify("Agents, Tools & Loops!") == "agents-tools-loops"


def test_surrounding_spaces_are_ignored():
    assert slugify("  Hello World  ") == "hello-world"
