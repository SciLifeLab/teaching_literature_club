---
tags:
  - notes
  - 2026-12-17
---

# 2026-12-17

- Date: 2026-12-17
- Lead discussion: Richel Bilderbeek
- Paper: ...


## Discussion

Talk: why I chose this paper

???- question "Answers"

    I attended
    [a 'Training Clinic' talk about how to avoid AI problems in training](https://docs.google.com/presentation/d/1lC8aLgXzzV-PSEZBcp0HBSbJPdIfD1qDIaO5dG6Qw9g).

    There was a slide about AI with an incredible effect size,
    a '2x learning gain'.

    ![The slide in question](slide_from_training_clinic.png)

    I wanted to check if I believed its conclusions.

???- question "Questions I will ask as an easy copy-paste"

    ```text
    1. What grade on a scale from 1 (worst) to 10 (best)
       would you give this paper?
    2. How would you summarize this paper in one line?
    3. How would you praise the paper?
    4. How would you criticise the paper?
    5. Do you believe that we should do what this paper advises?
    6. How does this paper make us better teachers?
    ```

What grade on a scale from 1 (worst) to 10 (best) would you give this paper?

???- question "Answers"

    - R: 5
    - ...
    - ...


How would you summarize this paper in one line?

???- question "Answers"

    - R: AI tutors do little

How would you praise the paper?

???- question "Answers"

    - R: The paper is open access. The data is public.
    - ...
    - ...
    - ...

How would you criticise the paper?

???- question "Answers"

    - R: the baseline in figure 1 is misleading. Closer inspection
      shows the effect is weak.
    - ...
    - ...
    - ...

Do you believe that we should do what this paper advises?

???- question "Answers"

    - R: We should consider experimenting with it
    - ...
    - ...
    - ...


How does this paper make us better teachers?

???- question "Answers"

    - R: It makes us (even) more confident that we stay relevant.
    - ...
    - ...
    - ...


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

- The post-test scores differ: only non-AI learners flunked the post-test
  with a zero or one.

![Only non-AI learners flunked the post-test](kestin_et_al_2025_post_scores_took_two_tests.svg)

However, the effect becomes 1.1% when:

- Selecting for (1) learners that did both test (2) did not flunk any test with
  a 2.0 or lower
- Correcting the post-test scores, by reducing these with the advantage


AI post-score:
non-AI post-score:
AI post-score after correction: 4.543103 / 1.065899 = 4.262228

![Only 1.1% increase](kestin_et_al_2025_post_scores_corrected_took_two_tests_without_flunking.svg)

From this we may conclude that AI is best for learners that flunk tests
and irrelevant of regular learners.

## Why there is no difference

=== "1"

    Here we have Alice and Bob:

    Parameter|![Alice](alice.svg)|![Bob](bob.svg)
    ---------|-------------------|-----------------
    Name     |Alice              |Bob

=== "2"

    They both did a pre-test. Alice got a grade
    that was a little bit higher, so we assume
    she is a little bit smarter.

    Parameter|![Alice](alice.svg)|![Bob](bob.svg)
    ---------|-------------------|-----------------
    Name     |Alice              |Bob
    Pre-score|3.654215           |3.428295
    Smartness|1.065899           |1.0

=== "3"

    They both did a post-test. As expected, Alice got a grade
    that was a little bit higher too.

    Parameter |![Alice](alice.svg)|![Bob](bob.svg)
    ----------|-------------------|-----------------
    Name      |Alice              |Bob
    Pre-score |3.654215           |3.428295
    Smartness |1.065899           |1.0
    Post-score|4.543103           |4.212209

=== "4"

    To normalize on the smartness, we correct Alice's post-score:
    4.543103 / 1.065899 = 4.262228.

    Parameter           |![Alice](alice.svg)|![Bob](bob.svg)
    --------------------|-------------------|-----------------
    Name                |Alice              |Bob
    Smartness           |1.065899           |1.0
    Pre-score           |3.654215           |3.428295
    Post-score          |4.543103           |4.212209
    Corrected post-score|**4.262228**       |4.212209

    And suddenly, both performed equally well when corrected for initial smartness.

=== "5"

    The numbers used for Alice and Bob were the means of the AI and non-AI
    group respectively,
    **for learners that scored a 2 or higher at both tests**.
    It is only non-AI learners that flunk their post-test with a grade
    below 2.

    The paper does correctly mention a ceiling effect: Alice
    her pre-corrected post-score could not be much higher.

## Appendix

### How did the Training Clinic calculate a 2x effect?

Here is my theory, in a story.

Here we have Alice and Bob:

Parameter|![Alice](alice.svg)|![Bob](bob.svg)
---------|-------------------|-----------------
Name     |Alice              |Bob

They both did a pre-test and post-test.

Parameter |![Alice](alice.svg)|![Bob](bob.svg)
----------|-------------------|-----------------
Name      |Alice              |Bob
Pre-score |2.797              |2.558
Post-score|4.31               |3.566

As their pre-score is not significantly different, we use a
mean pre-score instead:

Parameter     |![Alice](alice.svg)|![Bob](bob.svg)
--------------|-------------------|-----------------
Name          |Alice              |Bob
Pre-score     |2.797              |2.558
Mean pre-score|2.665348           |2.665348
Post-score    |4.31               |3.566

We can calculate the difference between post-score and pre-score:

- Alice: 4.31 - 2.665348 = 1.644652
- Bob: 3.566 - 2.665348 = 0.900652

Parameter     |![Alice](alice.svg)|![Bob](bob.svg)
--------------|-------------------|-----------------
Name          |Alice              |Bob
Pre-score     |?                  |?
Mean pre-score|2.665348           |2.665348
Post-score    |4.31               |3.566
Difference    |1.644652           |0.900652

How much more did Alice gain: `1.644652 / 0.900652 =` 1.826068226 ~ 2x

Problems:

- Pre-score and post-score are incomparable. This is easy to see:
  assume the pre-score test was too easy and everybody would get a perfect
  (i.e. 5 out of 5) score. Then we would be comparing learning
  reductions :monocle:

## Why there is no difference, without tabs

Here we have Alice and Bob:

Parameter|![Alice](alice.svg)|![Bob](bob.svg)
---------|-------------------|-----------------
Name     |Alice              |Bob

They both did a pre-test. Alice got a grade
that was a little bit higher, so we assume
she is a little bit smarter.

Parameter|![Alice](alice.svg)|![Bob](bob.svg)
---------|-------------------|-----------------
Name     |Alice              |Bob
Pre-score|3.654215           |3.428295
Smartness|1.065899           |1.0

They both did a post-test. As expected, Alice got a grade
that was a little bit higher too.

Parameter |![Alice](alice.svg)|![Bob](bob.svg)
----------|-------------------|-----------------
Name      |Alice              |Bob
Pre-score |3.654215           |3.428295
Smartness |1.065899           |1.0
Post-score|4.543103           |4.212209

To normalize on the smartness, we correct Alice's post-score:
4.543103 / 1.065899 = 4.262228.

Parameter           |![Alice](alice.svg)|![Bob](bob.svg)
--------------------|-------------------|-----------------
Name                |Alice              |Bob
Smartness           |1.065899           |1.0
Pre-score           |3.654215           |3.428295
Post-score          |4.543103           |4.212209
Corrected post-score|**4.262228**       |4.212209

And suddenly, both performed equally well when corrected for initial smartness.

The paper does correctly mention a ceiling effect: Alice
her pre-corrected post-score could not be much higher.
