#!/usr/bin/env python3
# -*- coding: utf-8 -*-

import json
from pathlib import Path

languages = {}
subsets = set()
invalid_subsets = set()

cache_file = Path.home() / '.cache/font-manager/gfc-alpha.json'
lang_file = '../src/font-manager/web/google/LanguageData.vala'

parse_invalid = False

with open(lang_file, 'r') as langs:
    for l in langs:
        if 'InvalidSubsets' in l:
            parse_invalid = True
            continue
        if parse_invalid:
            if l.strip().startswith('"'):
                invalid_subsets.add(l.replace('"', '').replace(',\n', '').strip())
            elif '};' in l:
                parse_invalid = False
        if 'N_(' in l:
            name = l.split(',')[1].replace('"', '').strip()
            languages[name] = l

# jq -s '{ languages: map(.items[].subsets) | add | unique | sort }'
with cache_file.open('r') as gfc:
    cache = json.load(gfc)
    entries = [e['subsets'] for e in cache['items']]
    flattened = [i for l in entries for i in l]
    for i in flattened:
        subsets.add(i)

_subsets = [i for i in languages.keys()]
_subsets_ = [i for i in subsets if i not in invalid_subsets]

if set(_subsets_).difference(set(_subsets)):
    all = set()
    all.update([i for i in subsets])
    all.update([i for i in languages.keys()])

    for entry in sorted(all):
        if entry not in invalid_subsets:
            if entry in languages:
                print(languages[entry])
            else:
                print(f'        {{ N_("XXX : LABEL"), "{entry}", "XXX : SAMPLE" }},')
else:
    print("No updates needed")

