<!--
Template for tasks with a checkable answer (library, engine, CLI, service).
Run it with /goal (see README). Keep the whole prompt under 4,000 characters: /goal rejects longer objectives.
Replace everything in <angle brackets>.
-->
Build <what> in <language/runtime> (<constraints: no dependencies, no existing implementation of X, …>) in this directory. Use Code Mode workflows: fan the work out to parallel agents with agent() inside execute scripts.

Public API (<entry file>):
  <exact signatures, inputs and outputs>
  <return shapes, e.g. { columns: string[], rows: any[][] }>
  Errors <how errors are reported, e.g. throw an Error whose message starts with "X error:">.

Semantics: behave exactly like <reference> for everything below.

Scope:
- <feature group 1: concrete list>
- <feature group 2: concrete list>
- <performance: e.g. 20,000 rows with joins must run in well under a second>
- <error cases>

<reference tool> is installed and can be used as a reference to check behaviour. The work is finished when every item in the scope is implemented and verified by tests.
