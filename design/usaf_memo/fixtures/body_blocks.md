~~~card-yaml
$quill: usaf_memo@0.4.4
$kind: main
addressing:
  memo_for: 123 OG/CC
  memo_from: 123 CS/SCX
  subject: Equations and Code Blocks in the Body
  date: 2026-12-23
  signature_block: |-
    JOHN B. SMITH, Maj, USAF

    Director of Operations
letterhead:
  letterhead_title: |-
    DEPARTMENT OF THE AIR FORCE

    123RD COMMUNICATIONS SQUADRON
~~~

The link budget sets the received power.

$$P_r = P_t + G_t + G_r - L$$

```
pr = pt + gt + gr - loss
print(pr)
```

This paragraph is number 2.

- The free-space loss grows with distance.

  $$L = 20 \log_{10}(d) + 20 \log_{10}(f)$$

  ```
  loss = 20 * log10(d) + 20 * log10(f)
  ```

- This subparagraph is letter b.

This paragraph is number 3.
