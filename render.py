"""Colour the static XML samples and fill the guide from the published downloads."""
from html import escape, unescape
from pathlib import Path
import re
from textwrap import dedent

root = Path(__file__).resolve().parent
site = root / "site"


def xml(source):
    def tag(match):
        def attribute(token):
            kind = "value" if token[1] else "attr"
            return f'<span class="{kind}">{token[0]}</span>'

        body = re.sub(r"""("[^"]*"|'[^']*')|([\w:.-]+)(?=\s*=)""",
                      attribute, escape(match[0], quote=False))
        return f'<span class="tag">{body}</span>'

    return "".join(tag(part) if part[0].startswith("<") else escape(part[0], quote=False)
                   for part in re.finditer(r"<[^>]*>|[^<]+", source))


def listing(match):
    opening, language, content = match.groups()
    if language == "xml":
        content = xml(unescape(content))
    else:
        content = re.sub(r'\w+', r'<span class="tag">\g<0></span>', content)
    return opening + content + "</code>"


for draft in ("spec", "itinerary"):
    page = site / draft / "1.0/index.html"
    text = page.read_text(encoding="utf-8")
    # Namespace identifiers are XML values, not downloadable pages.
    text = re.sub(r'<a href="(https://openroadbook.com/ns/(?:roadbook|itinerary)/1)" class="bare">\1</a>',
                  r'\1', text)
    text = re.sub(r'(<code class="language-(xml|text)" data-lang="\w+">)(.*?)</code>',
                  listing, text, flags=re.S)
    page.write_text(text, encoding="utf-8")

guide = (root / "spec/guide.html").read_text(encoding="utf-8")
for name in ("minimal", "complete", "time-only"):
    source = (site / f"examples/roadbook/valid/{name}.orb").read_text(encoding="utf-8").rstrip()
    guide = guide.replace("{{" + name + "}}", xml(source))
    if name == "complete":
        instructions = re.findall(r"  <instruction>.*?</instruction>", source, re.S)
        turns = dedent("\n".join(instructions[1:3]))
        guide = guide.replace("{{turns}}", xml(turns))
(site / "examples/index.html").write_text(guide, encoding="utf-8")
