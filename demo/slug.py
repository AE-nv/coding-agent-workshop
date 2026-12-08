"""Turn a title into a URL slug."""
import re


def slugify(text):
    """Return a lowercase slug: words joined by single dashes."""
    text = text.lower()
    text = re.sub(r"[^a-z0-9\s-]", "", text)
    text = re.sub(r"[\s-]+", "-", text)
    return text
