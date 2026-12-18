---
layout: post
title: "One wavefunction, two pieces: the exact factorization"
description: "A plain-language tour of our new review in Chemical Physics Reviews: what the exact factorization is, and what it offers for interacting electrons and for molecules in optical cavities."
author_handle: sara
category: blog
image: /assets/images/papers/exact-factorization.png
tags: [explainer]
# DRAFT for Sara to edit. Set `published: true` to put it online.
published: false
---
{% include JB/setup %}

*This post explains our review [Exact factorization of a many-body wavefunction beyond the electron–nuclear problem](/papers/paper/exact-factorization), written with Peter Schürger and Federica Agostini and published in Chemical Physics Reviews.*

## The problem: one function, far too many variables

Everything we want to know about a molecule is, in principle, contained in its wavefunction. The catch is that this single function depends on the positions of *all* electrons and nuclei at once, and the effort needed to handle it grows explosively with the number of particles. Practical quantum chemistry therefore lives on clever ways of splitting the problem into manageable parts.

The best-known split is the Born–Oppenheimer approximation: because nuclei are so much heavier than electrons, one first solves for the electrons with the nuclei held fixed, and then moves the nuclei on the resulting potential energy surface. It works remarkably well, but it is an approximation, and it breaks down exactly where things get interesting, for example when a molecule absorbs light and several electronic states come into play.

## The idea: marginal times conditional

The exact factorization, first proposed in the 1970s under the name "conditional probability amplitudes", keeps the spirit of that split but drops the approximation. It writes the full wavefunction *exactly* as the product of two pieces:

- a **marginal amplitude**, which depends only on a chosen subset of the variables, and
- a **conditional amplitude**, which depends on all variables but treats the chosen ones as parameters.

This mirrors a familiar rule from probability theory: a joint probability equals a marginal probability times a conditional one. The factorization is not a model of the physics; it is an exact rewriting of it, from which equations for each piece can be derived and approximations can be built in a controlled way.

## Beyond electrons and nuclei

Most work so far has used the electron–nuclear version, where it acts as an "exact" Born–Oppenheimer picture and has become a tool for simulating light-induced molecular dynamics. Our review focuses on two less familiar directions.

**Electrons only.** Here one electron is singled out as the reference. Its marginal amplitude turns out to be proportional to the square root of the electron density, the central quantity of density-functional theory (DFT). This gives direct access to density-related potentials and makes the framework well suited for analysing, reconstructing and modelling the Kohn–Sham potential of DFT. One of its earliest uses was to work out how the electron density decays far away from an atom or molecule.

**Photons, electrons and nuclei.** When molecules sit in an optical cavity, two mirrors that trap light (see the figure), they can exchange energy with the confined light so strongly that hybrid light–matter states form. These reshape the potential energy surfaces and with them the chemistry. Including the cavity photons in the factorization gives potentials that already contain this coupling. In a simple model of an electron in a lopsided double well, for instance, tuning the cavity into resonance with the two lowest states makes the excited state spread over both wells instead of sitting in one.

<img src="/assets/images/papers/exact-factorization.png" alt="A molecule between the mirrors of an optical cavity" style="max-width:420px;width:100%;display:block;margin:20px auto 4px;">
<p class="note" style="text-align:center">A molecule in an optical cavity, described by one wavefunction for photons, electrons and nuclei. From Schürger, Giarrusso and Agostini, <em>Chem. Phys. Rev.</em> 7, 031301 (2026).</p>

## Why we care

Beyond being a lens for analysing exact solutions of model systems, the exact factorization is a starting point for new approximations that are systematic rather than ad hoc: because the construction is exact, one can see precisely which contributions an approximation leaves out and add them back. That combination of rigour and practicality is what our work on [electronic-structure theory](/projects/#electronic-structure) and [mathematical foundations](/projects/#mathematics) is about.

**Read more:** the review is available from the journal at [doi:10.1063/5.0330393](https://doi.org/10.1063/5.0330393) and as an open-access preprint on [arXiv:2602.23914](https://arxiv.org/abs/2602.23914).
