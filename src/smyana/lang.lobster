// ------------------------------------------------------------------ the words in Bulgarian (D-235)
// Dominic, 2026-12-01: "How easy would it be to get Bulgarian translations for everything with like a button or
// something to change it?" Everything on the screen is drawn in English and turned into the other language as it is
// drawn: tr(), on every gl.text and gl.text_size. data/lang/bg.json holds the words, keyed by the English: a line as
// it is drawn, or a line with % where a number, a name or a place goes (those are turned too, as the game's data writes them). A line with nothing
// for it in the file stays English, so a new line in the game never breaks the other language. Old Standard, the
// game's face, is made for Cyrillic as well as Latin.

var lang = "en"  // "en" or "bg"
var lang_words = dictionary<string, string>(1)
var lang_forms = []::[string]                    // the lines with %: their English cut at each %, then the other language's line
var lang_turned = dictionary<string, string>(1)  // what each line drawn so far came to, so a frame looks nothing up twice
var lang_loaded = ""

def lang_load():
    if lang_loaded == lang: return
    lang_loaded = lang
    lang_words = dictionary<string, string>(1024)
    lang_forms = []
    lang_turned = dictionary<string, string>(1024)
    if lang == "en": return
    let o = lib_data("lang/" + lang + ".json")
    for(o.keys) k, n:
        if not starts_with(k, "_") and o.a[n].kind == J_STR:
            if find_string(k, "%") >= 0:
                let f = holes(k)
                f.push(o.a[n].s)
                lang_forms.push(f)
            else: lang_words.set(k, o.a[n].s)

// `s` cut at each %.
def holes(s:string) -> [string]:
    let out = []::string
    var at = 0
    while true:
        let n = find_string(s, "%", at)
        if n < 0:
            out.push(substring(s, at, s.length - at))
            return out
        out.push(substring(s, at, n - at))
        at = n + 1

// The other language: "en" <-> "bg".
def lang_switch():
    lang = if lang == "en": "bg" else: "en"

// What `s` is in the language chosen; `s` itself where there is nothing for it.
def tr(s:string) -> string:
    if lang == "en" or s == "": return s
    lang_load()
    return tr_loaded(s)

def tr_loaded(s:string) -> string:
    let was = lang_turned.get(s, "\n")
    if was != "\n": return was
    var out = lang_words.get(s, "\n")
    if out == "\n": out = tr_form(s)
    lang_turned.set(s, out)
    return out

// `s` by the first line with % that fits it, each % turned in its turn; `s` if none fits.
def tr_form(s:string) -> string:
    for(lang_forms) f:
        let parts = f.length - 1
        let first = f[0]
        let last = f[parts - 1]
        if starts_with(s, first) and s.length >= first.length + last.length and substring(s, s.length - last.length, last.length) == last:
            let caught = []::string
            var at = first.length
            var ok = true
            for(parts - 1) j:
                if ok:
                    let p = f[j + 1]
                    let end = if j + 1 == parts - 1: s.length - last.length else: find_string(s, p, at + 1)
                    if end <= at: ok = false
                    else:
                        caught.push(substring(s, at, end - at))
                        at = end + p.length
            if ok:
                let bits = holes(f[parts])
                var out = bits[0]
                for(bits.length - 1) j: out += (if j < caught.length: tr_loaded(caught[j]) else: "") + bits[j + 1]
                // ("в" is "във" before a word that begins with в or ф)
                for([ "в", "ф", "В", "Ф" ]) c: out = replace_string(out, " в " + c, " във " + c)
                return out
    return s

// The word that switches the language, in the language it switches to.
def lang_other_word() -> string: return if lang == "en": "Български" else: "English"
