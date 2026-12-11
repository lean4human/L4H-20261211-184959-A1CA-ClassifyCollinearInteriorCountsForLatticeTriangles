# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Classifying forced collinearity in lattice triangles for arbitrary boundary counts

## Original statement

    For arbitrary boundary counts $n$, classify the positive integers $k$ that are $B_n$-collinear. This means that at least one lattice triangle has exactly $n$ boundary lattice points and exactly $k$ interior lattice points, and that in every lattice triangle with those two counts all interior lattice points are collinear.
    
    The Lean target expresses the classification by the following finite arithmetic criterion. For $n\ge 3$ and $k\ge 1$, take the positive divisors $d$ of $D$ and the integers $0\le a<h$. Retain the pairs $(d,a)$ satisfying the displayed equality.
    
    $$
    D=2k+n-2,\qquad h=D/d,\qquad d+\gcd(a,h)+\gcd(|a-d|,h)=n.
    $$
    
    For each retained pair, use the following quantities for $1\le y<h$.
    
    $$
    \begin{aligned}
    L_y &= \left\lfloor \frac{ay}{h}\right\rfloor+1,
    &
    U_y &= \left\lceil \frac{d(h-y)+ay}{h}\right\rceil,\\
    m_y &= U_y-L_y,
    &
    F(t) &= \frac{t(t-1)}2,\qquad G(t)=\frac{t(t-1)(2t-1)}6,\\
    X_y &= F(U_y)-F(L_y),
    &
    Q_y &= G(U_y)-G(L_y).
    \end{aligned}
    $$
    
    Form the five sums, taking an empty sum to be zero.
    
    $$
    (S_x,S_y,S_{xx},S_{xy},S_{yy})
      = \sum_{y=1}^{h-1}(X_y,\,y m_y,\,Q_y,\,y X_y,\,y^2 m_y).
    $$
    
    The test for each retained pair is the following equality.
    
    $$
    (kS_{xx}-S_x^2)(kS_{yy}-S_y^2)=(kS_{xy}-S_xS_y)^2.
    $$
    
    Prove that $k$ is $B_n$-collinear exactly when $n\ge 3$, at least one pair is retained, and every retained pair passes the test.

## Source or original work

    Jonathan Sakunkoo, Annabella Sakunkoo and Dana Paquin, arXiv preprint 2608.00889, version one, 2026. Section Six, printed page ten, third paragraph, second question. Definition in Section One, printed page two.

## Definitions and assumptions

    A lattice triangle is the real convex hull of three noncollinear points of $\mathbb{Z}^2$. The boundary count includes the vertices and all other lattice points on the edges. The interior count uses the topological interior in $\mathbb{R}^2$. Collinear means lying on a common real affine line.
