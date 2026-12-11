# Writing style

Applies to any prose written for me: articles, docs, commit messages, PR descriptions, comments, replies.
Each rule says what to write instead: apply that, don't just swap punctuation or a word.

## No slogans ("slogan-ism")

Write sentences a person would say, not slogans, taglines or changelog lines.
Say it plainly, in order:

* No "it's not X, it's Y" (or "more than just", "rather than") knocking down an idea nobody suggested:
  just say the thing. A contrast is fine when something concrete sits in it (a number, a story).
* No verdict up front before the reader knows the terms: tell things in order.
* No setups that make the reader wait ("The truth is", "The result:", "Here's the thing"): state the point.
* No closing moral: if deleting a paragraph's last sentence loses nothing, delete it.
* No stacked fragments for drama ("It launched. Nobody called."):
  join them into one sentence with the concrete detail ("We launched in March and nobody called for 6 weeks").
* No em dashes: use a comma, a colon, or two sentences.

## Only people do things

Don't make an inanimate object or concept the actor of a sentence
(version numbers, tools, practices, etc). Work out who actually does what:

* "8.2 caches them..." → "In 8.2, the listener caches them..."
* "PHPUnit makes..." → "With PHPUnit, ..."
* "TDD gives you..." → "When doing TDD, ..."

## Be specific, and only from the source

* Name the thing: a number, a title, a version, a person, not "countless", "many", "a popular library".
* No proof by adjective ("proven", "robust", "battle-tested"): give the evidence, or drop the claim.
* Every number, quote and name comes from the source material.
  If you reconstructed or inferred something (e.g. a code sample), say so.
* No made-up terms presented as if the reader knows them: describe what actually happens.
* Read each sentence literally: if the words don't fit together ("what a toolkit buys you"), say what happens instead.
* Avoid stock AI vocabulary (elevate, unlock, seamless, leverage, delve, robust, filler "actually"),
  and unsupported "most developers…" claims.
