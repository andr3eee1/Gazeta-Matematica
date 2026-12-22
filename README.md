# Rezolvări Gazeta Matematică

[![Ask DeepWiki](https://devin.ai/assets/askdeepwiki.png)](https://deepwiki.com/andr3eee1/Gazeta-Matematica)

This repository contains personal solutions to selected problems from the Romanian mathematics journal *Gazeta Matematică* (GM). All solutions are written using the [Typst](https://typst.app/) typesetting system.

The primary goal is to provide clear, step-by-step solutions for challenging high-school and competition-level math problems.

## Repository Structure

The solutions are grouped by school year, because issue numbers repeat every year. Each school year runs from issue 6-7-8 to the following spring.

```
lib/my-math.typ   template and notation used by every file
2025-2026/        issues 6-7-8/2025 to 1/2026
  X.typ           problems from issue X
  sX.typ          problems from the supplement of issue X
  pdf/            compiled PDFs
  img/            images used in the solutions
2026-2027/        issues 6-7-8/2026 onwards, same layout
```

## Usage

You can browse the source code directly in the `.typ` files of each school year. For a properly formatted view, it is recommended to check the pre-compiled files in that year's `pdf/` directory.

To compile the source files yourself, you need to have Typst installed. You can then run the following command in your terminal:
```bash
typst compile --root . 2026-2027/10.typ 2026-2027/pdf/10.pdf
```

Run it from the repository root. `--root .` is needed because the files import `lib/my-math.typ` from the parent folder. No other package has to be installed.

### Template

`lib/my-math.typ` provides:

-   `project`: page setup, title, author and date.
-   `problem(number, author: ...)`: the statement, in a grey box on a new page.
-   `proof`: the solution, closed with a square.
-   `floor(x)`: integer part, written `[x]`.
-   `frp(x)`: fractional part, written `{x}`.
-   `arc(A B)`: circle arc.

## Solved Problems Index

Here is a list of the problems solved in this repository. Some solutions are marked as a work in progress (TODO).

## School year 2025-2026

### Gazeta Matematică 6-7-8 / 2025

-   **29143**: Polygons with a minimum angle difference.
-   **29144**: Triangle with `OH || BC`.
-   **29145**: Inequality with `a+b+c=3`.
-   **29146**: Sequence defined by parity.
-   **29147**: Inequality in an inscriptible hexagon.
-   **29148**: Special terms in an arithmetic progression.
-   **29149**: Sequence defined by a sum involving `a_k * a_{k+1}`.
-   **29150**: Integer values of `x * floor(x) * {x}`.
-   **29151**: Equation `x^2 - y^2 = a^m`. (Solution Incomplete)
-   **29152**: Collinearity in a triangle and its medial triangle. (Solution Incomplete)
-   **29153**: Fixed point for connected points in a parallelogram. (Solution Incomplete)
-   **29154**: The two-day candy distribution problem.
-   **29155**: Ball redistribution problem with decreasing box sizes.
-   **29156**: Concurrency of lines related to the incircle. (Solution Incomplete)

### Gazeta Matematică 9 / 2025

-   **29191**: Inequality involving a permutation of indices.
-   **29192**: Proving a quadrilateral is a parallelogram using vector conditions.
-   **29193**: Isosceles triangle from median/bisector coincidence.
-   **29194**: `floor(sqrt((n+a)(n+b))) = n+a`.
-   **29195**: Vector identity in a triangle with external constructions.
-   **29196**: Finding the integer part of a sum of a sequence.
-   **29197**: Arithmetic progression formed by sums of subsets.

### Gazeta Matematică 10 / 2025

-   **29215**: Determining a sequence from a sum involving `floor`.
-   **29216**: `floor(x) = 1 + sum floor(x/2^k)`.
-   **29217**: Odd sum and a linear combination equal to 1.
-   **29218**: Arithmetic progression with a sum of terms being a perfect square.
-   **29219**: Finite sets of vectors with a weighted sum of zero. (TODO)
-   **29220**: Rearrangement without arithmetic progressions of length 3.
-   **29221**: Euler line intersecting sides of an acute triangle. (TODO)

### Gazeta Matematică 11 / 2025

-   **29239**: Equation `x^2 + floor(x)^2 + {x}^2 = 2`.
-   **29240**: Centroid of centroids and parallelograms.
-   **29241**: System of equations with sums and sums of squares.
-   **29242**: Quadratic equation with integer solutions.
-   **29243**: Inequality with a parameter `t`.
-   **29244**: Equilateral triangle from shared orthocenter/concentric circumcircles. (TODO)
-   **29245**: Rational numbers with integer sums `a+b+c` and `1/a+1/b+1/c`.

---

### Supliment GM 9 / 2025

-   **25241**: Equivalence of two cubic identities.
-   **25242**: Vector barycentric coordinates with areas.
-   **25243**: Four points determining a square.
-   **25244**: Arithmetic progressions and perfect squares.
-   **25245**: Inequality with sums of fractions.
-   **25246**: Intersection of intervals with integers.
-   **25247**: Inequalities involving absolute values.
-   **25248**: Properties of `floor(-x)` and `{-x}`.
-   **25249**: Sum of vectors perpendicular to polygon sides.
-   **25250**: Inequality for product/sum of distinct natural numbers.
-   **25251**: `product(a_i) = sum(a_i)` for odd numbers.
-   **25252**: Inequality for four positive numbers summing to 2.

### Supliment GM 10 / 2025

-   **25289**: Equation `x + floor(x) = 13 * {x}`.
-   **25290**: Condition `floor(x) > floor(x-1/n)`.
-   **25291**: Collinearity of midpoints in a quadrilateral.
-   **25292**: Barycentric coordinate proof.
-   **25293**: Hermite's identity and a related equation.
-   **25294**: Rationality of expressions with `xy, yz, zx` rational.
-   **25295**: Vector algebra and collinearity.
-   **25296**: Vector algebra and collinearity in a parallelogram.
-   **25297**: Divisibility in a sequence.
-   **25298**: Concyclic points from reflections of orthocenter.
-   **25299**: Inequality with `xyz=1`.
-   **25300**: Boundedness of a sequence. (TODO)

### Supliment GM 11 / 2025

-   **25337**: Equation involving `floor(1/(1-x))` and `1/(1-floor(x))`.
-   **25338**: Inequality with `floor(x)^2`.
-   **25339**: Equation with a sum of absolute values having a unique solution.
-   **25340**: Inequality for collinear points in a parallelogram.
-   **25341**: `x^n + 1/x^n` being an integer.
-   **25342**: Counting problems in a set.
-   **25343**: Vector algebra with midpoints.
-   **25344**: Line parallel to trapezoid bases.
-   **25345**: Proving `a=b=c` from an identity.
-   **25346**: Bounding a sum of fractions.
-   **25347**: Properties of orthocenters in an inscriptible quadrilateral.
-   **25348**: Proving `floor((2+sqrt(3))^n)` is odd.

## School year 2026-2027

### Gazeta Matematică 6-7-8 / 2026

-   **29421**: Exponential equation with a symmetry.
-   **29422**: Logarithmic equation solved by monotonicity.
-   **29423**: Trigonometric inequality in an acute triangle.
-   **29424**: Double counting of three-coloured triples.
-   **29425**: Centroid of a cyclic polygon.
-   **29426**: Unit complex numbers and `1/(z-1)`.
-   **29427**: Triangles and integer parts of tangents.
-   **29428**: Roots of -1 and a rational parameter.
-   **29429**: Permutations preserving prime divisors.
-   **29430**: Permutations with divisible partial sums.
-   **29431**: Functional equation on a set and its mirror image.
-   **29432**: Divisibility and a power sequence.
-   **29433**: Cyclic sums and roots of unity.
-   **29434**: Soldiers in a line arrangement.

### Gazeta Matematică 9 / 2026

-   **29462**: Logarithmic recurrence.
-   **29463**: Four unit complex numbers with zero sum.
-   **29464**: Logarithmic equation with a variable base.
-   **29465**: Equality of two sets of cosines.
-   **29466**: Chains of surjective functions.
-   **29467**: Four points with distances in `[1, sqrt(2)]`.
-   **29468**: Smallest variation of a `2k x 2k` table.

### Supliment GM 9 / 2026

-   **26253**: Logarithmic inequality with `abc = 1`.
-   **26254**: Equation with infinitely many natural solutions.
-   **26255**: Cyclic inequality with logarithms.
-   **26256**: Integer part of `28 log_5 3`.
-   **26257**: Domain of a square root with a parameter.
-   **26258**: Logarithmic inequalities on `(0, 1)`.
-   **26259**: Integer relation between logarithms.
-   **26260**: Functional equation `f(f(x)) = x^2 - x + 1`.
-   **26261**: Quadratic equation with a root of modulus at most 2.
-   **26262**: Equation with a fractional part.
-   **26263**: Inequalities with moduli.
-   **26264**: Equality case in a logarithmic inequality.

### Gazeta Matematică 10 / 2026

-   **29486**: Exponential equation solved with AM-GM.
-   **29487**: `|z^2 + z + i| <= 1/sqrt(2)` on the unit circle.
-   **29488**: Functional equation `f(x+y)^2 = f(x^2) + 4^y (f(x) - 1)`.
-   **29489**: Inequality with sums of cubes and a fourth power.
-   **29490**: Counting pairs of unit complex numbers with real sums.
-   **29491**: Largest set where `a - b` does not divide `a + b`.
-   **29492**: Ordering complex numbers so that partial sums stay in the unit disc.

### Supliment GM 10 / 2026

-   **26301**: Cyclic sum of logarithms.
-   **26302**: Symmetric system with sums of powers.
-   **26303**: Logarithmic system with no solutions.
-   **26304**: Coprime terms of `a_(n+1) = a_n^2 - 2`.
-   **26305**: Inequality with nested logarithms.
-   **26306**: Set of complex numbers containing all multiples of `pi`.
-   **26307**: No injective `f` with `f(2^x) + f(5^x) = 1`.
-   **26308**: Convexity of `5^x` and concavity of `log_5 x`.
-   **26309**: Equation `|z| = |z-1| = |z^2-z+1|`.
-   **26310**: Three unit complex numbers with sum 1.
-   **26311**: Rigid numbers and the integer part.
-   **26312**: Inequality with moduli of differences.

### Gazeta Matematică 11 / 2026

-   **29510**: Smallest sum of intersection sizes.
-   **29511**: Logarithmic inequality with `abc = 8`.
-   **29512**: Exponential equation solved by convexity.
-   **29513**: Fibonacci exponents and real products.
-   **29514**: Circumcenter as centroid of the orthic triangle.
-   **29515**: Maximum of an expression in unit complex numbers.
-   **29516**: Functional inequality with `min` and `max`.

### Supliment GM 11 / 2026

-   **26349**: Equation with a square root and a cube root.
-   **26350**: Integer parts of square and cube roots.
-   **26351**: Exponential equation solved with AM-GM.
-   **26352**: Right isosceles triangle from complex relations.
-   **26353**: Integer relation between logarithms.
-   **26354**: Injectivity from a functional equation.
-   **26355**: Non-injective ratio on a chord of the circumcircle.
-   **26356**: Isosceles and equilateral triangles on the graph of `2^x`.
-   **26357**: Parallelogram of centroids and its perimeter.
-   **26358**: Bounds for `|z_1 - z_2|` on two discs.
-   **26359**: Equation with three square roots.
-   **26360**: Logarithmic equation solved by factoring.
