# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Barker’s generating-function conjecture for OEIS A233175

## Original statement

    For every positive integer $n$, let $a(n)$ count the $2\times n$ arrays with entries in $\{0,1,2,3,4,5\}$ that satisfy the following rules. The upper-left entry is $0$. For any two cells in consecutive columns, their entries are distinct and their sum differs from $5$. In row-major order, read the top row from left to right and then the bottom row from left to right. Every occurrence of $2$, $3$, or $4$ has an earlier $1$, and every occurrence of $3$ has an earlier $2$.
    
    Barker conjectures the ordinary generating function identity
    
    $$\sum_{n\ge 1} a(n)x^n=\frac{x(3-28x-16x^2+224x^3)}{(1-4x)(1-8x-32x^2)}.$$

## Source or original work

    R. H. Hardin, OEIS A233175 (5 December 2013). OEIS A233175, revision 7, FORMULA, the “G.f.” line in the “Conjectures from Colin Barker” block dated 10 October 2018. NAME and OFFSET specify the arrays and the indexing.

## Definitions and assumptions

    The two rows and the columns are indexed. There is no adjacency restriction within a column, and no colour is required to occur except the upper-left zero. The series is formal. The Lean count at width zero is $a(0)=0$, since the upper-left cell is absent. The denominator has constant term $1$, so clearing it gives the equivalent identity in $\mathbb{Z}[[x]]$.
