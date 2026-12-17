~~~
$quill: usaf_memo@0.4.2
$kind: main
addressing:
  memo_for: |-
    123 OG/CC

    123 MXG/CC

    123 WG/CC
  in_turn: true
  memo_from: 123 CS/SCX
  subject: Annual Records Management Review
  date: 2026-10-15
  signature_block: |-
    JOHN B. SMITH, Maj, USAF

    Director of Operations
additional:
  attachments: ["Records Management Self-Inspection Checklist, 1 September 2026"]
~~~

Each office reviews the attached checklist in turn and records its response beside its office symbol.

~~~
$kind: in_turn_response
response:
  office: 123 OG/CC
  initials: RCR
  date: 2026-10-21
  decision: comments_attached
  comments_attachment: 123 OG File Plan Review Results, 21 October 2026
~~~

~~~
$kind: in_turn_response
response:
  office: 123 MXG/CC
  initials: JQP
  date: 2026-10-23
  decision: concur
~~~

~~~
$kind: indorsement
addressing:
  from: 123 OG/CC
  for: 123 CS/SCX
  date: 2026-10-21
  signature_block: |-
    RICHARD C. ROE, Col, USAF

    Commander
additional:
  action: approve
  role: coordinating
  attachments: ["123 OG File Plan Review Results, 21 October 2026"]
  cc: 123 WG/CCE
~~~

The group's comments are attached for the wing's review.
