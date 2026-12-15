---
tags:
  - notes
  - 2026-12-17
---

# 2026-12-17

- Date: 2026-12-17
- Lead discussion: Richel Bilderbeek
- Paper: ...

## Misleading

Figure 1 is misleading:

![Figure 1](paper_figure_1.png)

Figure 1 suggests that there is no difference in initial skill
per category (i.e. active learning versus AI)

Plotting the initial skills per category
shows that the AI people have a higher initial skill:

![Initial skill per category](initial_skill_per_category.png)

If we plot the skill change per category,
we see no relevant difference anymore:

![Skill change per category](skill_change_per_category.png)






## A 50% learning increase is an oversell

![Kestin et al., 2025 figure 1](kestin_et_al_2025_fig_1.svg)

This may be an oversell:

- The pre-test scores differ: of the learners that did both tests,
  AI learners had a 8.8% higher pre-score

![Pre-test scores differ](kestin_et_al_2025_pre_scores_took_two_tests.svg)

- The post-test scores differ: only non-AI learners fluked the post-test
  with a zero or one.

![Only non-AI learners fluked the post-test](kestin_et_al_2025_post_scores_took_two_tests.svg)

However, the effect becomes 1.1% when:

- Selecting for (1) learners that did both test (2) did not fluke any test with
  a 2.0 or lower
- Correcting the post-test scores, by reducing these with the advantage



AI post-score: 
non-AI post-score: 
AI post-score after correction: 4.543103 / 1.065899 = 4.262228

![Only 1.1% increase](kestin_et_al_2025_post_scores_corrected_took_two_tests_without_fluking.svg)

From this we may conclude that AI is best for learners that fluke tests
and irrelevant of regular learners.


### As a story

Here we have Alice and Bob:

Parameter|![Alice](alice.svg)|![Bob](alice.svg)
---------|-------------------|-----------------
Name     |Alice              |Bob

They both did a pre-test. Alice got a grade
that was a little bit higher, so we assume
she is a little bit smarter.

Parameter|![Alice](alice.svg)|![Bob](alice.svg)
---------|-------------------|-----------------
Name     |Alice              |Bob
Prescore |3.654215           |3.428295
Smartness|1.065899           |1.0

They both did a post-test. As expected, Alice got a grade
that was a little bit higher too.

Parameter |![Alice](alice.svg)|![Bob](alice.svg)
----------|-------------------|-----------------
Name      |Alice              |Bob
Pre-score |3.654215           |3.428295
Smartness |1.065899           |1.0
Post-score|4.543103           |4.212209

To normalize on the smartness, we correct Alice's post-score:
4.543103 / 1.065899 = 4.262228.

Parameter           |![Alice](alice.svg)|![Bob](alice.svg)
--------------------|-------------------|-----------------
Name                |Alice              |Bob
Smartness           |1.065899           |1.0
Pre-score           |3.654215           |3.428295
Post-score          |4.543103           |4.212209
Corrected post-score|**4.262228**       |4.212209

And suddenly, both performed equally well when corrected for initial smartness.
