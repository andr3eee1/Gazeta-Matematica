#import "../lib/my-math.typ": *

#show: project.with(
  title: "Rezolvari suplimentul gazetei matematice 11 pe 2026",
  author: "Andrei Pana",
  date: datetime.today().display()
)

// ============================================================================
// PROBLEMA 26349
// ============================================================================
#problem(26349, author: $ast ast ast$)[
  Rezolvați ecuația $sqrt(x+3) + root(3, 9-x) = 4$ în mulțimea numerelor reale.
]

#proof[
  Condiția de existență este $x >= -3$. Notăm $u = sqrt(x+3) >= 0$ și $v = root(3, 9-x)$. Atunci $u + v = 4$ și $u^2 + v^3 = 12$. Înlocuind $u = 4 - v$, obținem
  $ (4-v)^2 + v^3 = 12 <=> v^3 + v^2 - 8v + 4 = 0 <=> (v-2)(v^2 + 3v - 2) = 0, $
  deci $v in {2, (-3 + sqrt(17))/2, (-3 - sqrt(17))/2}$. În toate cazurile $v < 4$, deci $u = 4 - v > 0$, iar $x = 9 - v^3 = u^2 - 3 > -3$ este soluție.

  Pentru $v = 2$ obținem $x = 1$.

  Pentru $v^2 = 2 - 3v$ avem $v^3 = 2v - 3v^2 = 11v - 6$, deci $x = 9 - v^3 = 15 - 11v$. Rezultă $x = (63 - 11sqrt(17))/2$, respectiv $x = (63 + 11sqrt(17))/2$.

  Prin urmare, $x in {1, (63 - 11sqrt(17))/2, (63 + 11sqrt(17))/2}$.
]

// ============================================================================
// PROBLEMA 26350
// ============================================================================
#problem(26350, author: $ast ast ast$)[
  Determinați mulțimea numerelor $x$ din intervalul $[0, 1000]$, cu proprietatea că $floor(sqrt(x)) = sqrt(floor(x))$ și $floor(root(3, x)) = root(3, floor(x))$.
]

#proof[
  Fie $x$ cu proprietatea din enunț și $n = floor(x) in NN$. Atunci $sqrt(n)$ și $root(3, n)$ sunt numere naturale, deci $n$ este pătrat perfect și cub perfect. Rezultă că exponenții din descompunerea lui $n$ în factori primi sunt divizibili cu 2 și cu 3, deci cu 6, adică $n = k^6$, cu $k in NN$ (inclusiv pentru $n in {0, 1}$).

  Reciproc, fie $floor(x) = k^6$, cu $k in NN$. Atunci $k^6 <= x < k^6 + 1$, de unde
  $ k^3 <= sqrt(x) < sqrt(k^6 + 1) <= k^3 + 1, quad k^2 <= root(3, x) < root(3, k^6 + 1) <= k^2 + 1. $
  Deci $floor(sqrt(x)) = k^3 = sqrt(floor(x))$ și $floor(root(3, x)) = k^2 = root(3, floor(x))$.

  Din $k^6 <= 1000$ rezultă $k in {0, 1, 2, 3}$, deci $floor(x) in {0, 1, 64, 729}$. Prin urmare, mulțimea cerută este
  $ [0, 2) union [64, 65) union [729, 730). $
]

// ============================================================================
// PROBLEMA 26351
// ============================================================================
#problem(26351, author: $ast ast ast$)[
  Fie $a, b in (1, infinity)$. Rezolvați în $RR$ ecuația
  $ a^(x^2)/b^(2x) + b^(x^2)/a^(2x) = 2/sqrt(a b). $
]

#proof[
  Din inegalitatea mediilor,
  $ a^(x^2)/b^(2x) + b^(x^2)/a^(2x) >= 2 sqrt((a b)^(x^2 - 2x)) = 2 (a b)^((x^2-2x)/2). quad (1) $
  Cum $x^2 - 2x = (x-1)^2 - 1 >= -1$ și $a b > 1$,
  $ 2 (a b)^((x^2-2x)/2) >= 2 (a b)^(-1/2) = 2/sqrt(a b). quad (2) $
  Ecuația este deci echivalentă cu egalitatea în (1) și (2). Egalitatea în (2) are loc dacă și numai dacă $x = 1$, iar pentru $x = 1$ egalitatea în (1) are loc dacă și numai dacă
  $ a/b^2 = b/a^2 <=> a^3 = b^3 <=> a = b. $

  Prin urmare, dacă $a = b$, ecuația are soluția unică $x = 1$, iar dacă $a != b$, ecuația nu are soluții.
]

// ============================================================================
// PROBLEMA 26352
// ============================================================================
#problem(26352, author: $ast ast ast$)[
  Se consideră punctele distincte $A$ și $B$ în planul complex, cu afixele $z_1$, respectiv $z_2$. Dacă $abs(z_1)^2 + z_1 overline(z_2) = 1 + i$ și $abs(z_2)^2 + overline(z_1) z_2 = 1 - i$, demonstrați că triunghiul $A O B$ este dreptunghic isoscel.
]

#proof[
  Conjugând a doua relație obținem $abs(z_2)^2 + z_1 overline(z_2) = 1 + i$. Scăzând-o din prima, rezultă $abs(z_1)^2 = abs(z_2)^2$. Notăm $r = abs(z_1) = abs(z_2)$.

  Din prima relație, $z_1 overline(z_2) = (1 - r^2) + i$. Cum $abs(z_1 overline(z_2)) = r^2$, avem
  $ (1 - r^2)^2 + 1 = r^4 <=> 2 - 2r^2 = 0 <=> r = 1. $
  Deci $z_1 overline(z_2) = i$ și $overline(z_2) = 1/z_2$, adică $z_1 = i z_2$.

  Rezultă $O A = O B = 1$ și $m(angle.spheric A O B) = 90 degree$, deci triunghiul $A O B$ este dreptunghic isoscel.
]

// ============================================================================
// PROBLEMA 26353
// ============================================================================
#problem(26353, author: $ast ast ast$)[
  Se consideră numerele reale $a = log_2 12$, $b = log_3 18$ și $c = log_8 6$.\
  a) Determinați numerele întregi $m$ și $n$ pentru care $m a + n c = 1$.\
  b) Arătați că $a + b > 6$.
]

#proof[
  Notăm $t = log_2 3$. Atunci
  $ a = log_2 (4 dot 3) = 2 + t, quad b = log_3 (9 dot 2) = 2 + 1/t, quad c = (log_2 6)/(log_2 8) = (1+t)/3. $

  a) Arătăm că $t in.not QQ$. Cum $t > 0$, dacă $t = p/q$ cu $p, q in NN^*$, atunci $2^p = 3^q$, fals, deoarece $2^p$ este par și $3^q$ este impar.

  Relația $m a + n c = 1$ este echivalentă cu
  $ m(2+t) + n (1+t)/3 = 1 <=> (3m + n) t = 3 - 6m - n. $
  Cum $m, n in ZZ$ și $t in.not QQ$, rezultă $3m + n = 0$ și $6m + n = 3$, deci $m = 1$ și $n = -3$, valori care verifică relația.

  b) Avem $a + b = 4 + t + 1/t$. Cum $t > 0$ și $t != 1$, $t + 1/t > 2$, deci $a + b > 6$.
]

// ============================================================================
// PROBLEMA 26354
// ============================================================================
#problem(26354, author: $ast ast ast$)[
  Demonstrați că, dacă $f : RR_+ -> RR_+$ este o funcție care verifică egalitatea $f(x f(y)) + f(y f(x)) = 2x y, forall x, y in RR_+$, atunci $f$ este o funcție injectivă.
]

#proof[
  Pentru $y = x$ obținem $2f(x f(x)) = 2x^2$, deci
  $ f(x f(x)) = x^2, quad forall x in RR_+. quad (1) $

  Fie $a, b in RR_+$ cu $f(a) = f(b)$. Pentru $x = a$ și $y = b$ în relația din enunț,
  $ 2a b = f(a f(b)) + f(b f(a)) = f(a f(a)) + f(b f(b)) = a^2 + b^2, $
  unde am folosit (1). Rezultă $(a - b)^2 = 0$, deci $a = b$. Prin urmare, $f$ este injectivă.
]

// ============================================================================
// PROBLEMA 26355
// ============================================================================
#problem(26355, author: $ast ast ast$)[
  Fie $A B C$ un triunghi, $cal(C)(O, R)$ cercul circumscris acestui triunghi și funcția $f : (B C) -> RR$, definită prin $f(M) = (A M)/(M A')$, unde $A'$ este punctul în care $(A M$ intersectează cercul. Cercetați dacă funcția $f$ este injectivă.
]

#proof[
  Arătăm că $f$ nu este injectivă.

  Fie $M in (B C)$ și $D$, $D'$ proiecțiile punctelor $A$, respectiv $A'$ pe $B C$. Cum $A D parallel A' D'$, din teorema fundamentală a asemănării (sau direct, dacă $M = D = D'$),
  $ f(M) = (A M)/(M A') = (A D)/(A' D'). quad (1) $

  Fie $gamma$ arcul $B C$ al cercului care nu conține punctul $A$. Alegem un punct $A'_1 in gamma$, diferit de $B$, $C$ și de mijlocul arcului, și fie $A'_2$ simetricul lui $A'_1$ față de mediatoarea segmentului $[B C]$. Mediatoarea este axă de simetrie a cercului și schimbă între ele punctele $B$ și $C$, deci $A'_2 in gamma$ și $A'_2 != A'_1$.

  Punctele $A$ și $A'_1$, respectiv $A$ și $A'_2$, sunt de o parte și de alta a dreptei $B C$, deci există ${M_1} = (A A'_1) inter (B C)$ și ${M_2} = (A A'_2) inter (B C)$. Dacă $M_1 = M_2$, atunci semidreapta $(A M_1$ ar intersecta a doua oară cercul în două puncte distincte, fals. Deci $M_1 != M_2$.

  Dreapta $A'_1 A'_2$ este paralelă cu $B C$, deci $A'_1$ și $A'_2$ sunt egal depărtate de $B C$. Din (1) rezultă $f(M_1) = f(M_2)$, cu $M_1 != M_2$. Prin urmare, $f$ nu este injectivă.
]

// ============================================================================
// PROBLEMA 26356
// ============================================================================
#problem(26356, author: $ast ast ast$)[
  Fie $A = {z in CC | z = x + i dot 2^x, x in RR}$.\
  a) Arătați că există $z_1, z_2, z_3 in A$ astfel încât afixele lor să fie vârfurile unui triunghi isoscel.\
  b) Arătați că, oricare ar fi $z_1, z_2, z_3 in A$, afixele lor nu pot fi vârfurile unui triunghi echilateral.
]

#proof[
  a) Fie $z_1 = i$ și $z_2 = 1 + 2i$, elemente ale lui $A$ obținute pentru $x = 0$, respectiv $x = 1$. Pentru $z_3 = x + i dot 2^x in A$ avem
  $ abs(z_3 - z_1) = abs(z_3 - z_2) <=> x^2 + (2^x - 1)^2 = (x-1)^2 + (2^x - 2)^2 <=> x + 2^x = 2. $
  Funcția $g(x) = x + 2^x - 2$ este continuă, $g(0) = -1 < 0$ și $g(1) = 1 > 0$, deci există $x_0 in (0,1)$ cu $g(x_0) = 0$. Fie $z_3 = x_0 + i dot 2^(x_0)$.

  Dacă $z_1, z_2, z_3$ ar fi afixele unor puncte coliniare, din $abs(z_3 - z_1) = abs(z_3 - z_2)$ ar rezulta $z_3 = (z_1 + z_2)/2 = 1/2 + 3/2 i$, deci $2^(1/2) = 3/2$, fals. Prin urmare, $z_1, z_2, z_3$ sunt afixele vârfurilor unui triunghi isoscel.

  b) Fie $z_k = x_k + i dot 2^(x_k)$, $k in overline(1\,3)$, distincte, cu $x_1 < x_2 < x_3$, și $M_k$ punctul de afix $z_k$. Cum funcția $x |-> 2^x$ este strict crescătoare,
  $ arrow(M_2 M_1) dot arrow(M_2 M_3) = (x_1 - x_2)(x_3 - x_2) + (2^(x_1) - 2^(x_2))(2^(x_3) - 2^(x_2)) < 0, $
  deci $m(angle.spheric M_1 M_2 M_3) > 90 degree$. Prin urmare, $M_1, M_2, M_3$ nu pot fi vârfurile unui triunghi echilateral.
]

// ============================================================================
// PROBLEMA 26357
// ============================================================================
#problem(26357, author: $ast ast ast$)[
  Fie $M, N, P, Q$ mijloacele laturilor $A B, B C, C D$, respectiv $D A$ ale patrulaterului convex $A B C D$ și $G_1, G_2, G_3, G_4$ centrele de greutate ale triunghiurilor $A B N, B C P, C D Q$, respectiv $D A M$. Demonstrați că:\
  a) $G_1 G_2 G_3 G_4$ este paralelogram;\
  b) perimetrul lui $G_1 G_2 G_3 G_4$ este mai mic decât $A C + B D$.
]

#proof[
  Notăm cu litere mici afixele punctelor $A, B, C, D$ și cu $g_k$ afixul lui $G_k$. Avem
  $ g_1 = 1/3 (a + b + (b+c)/2) = (2a + 3b + c)/6, $
  și analog
  $ g_2 = (2b + 3c + d)/6, quad g_3 = (2c + 3d + a)/6, quad g_4 = (2d + 3a + b)/6. $

  a) Avem $g_1 + g_3 = (a+b+c+d)/2 = g_2 + g_4$, deci segmentele $[G_1 G_3]$ și $[G_2 G_4]$ au același mijloc.

  Fie $u = c - a$ și $v = d - b$. Atunci
  $ g_2 - g_1 = (2u + v)/6, quad g_3 - g_2 = (2v - u)/6. quad (1) $
  Cum $A C$ și $B D$ sunt concurente și distincte, vectorii $arrow(A C)$ și $arrow(B D)$ sunt necoliniari, iar $2 dot 2 - 1 dot (-1) = 5 != 0$, deci $arrow(G_1 G_2)$ și $arrow(G_2 G_3)$ sunt necoliniari. Prin urmare, $G_1 G_2 G_3 G_4$ este paralelogram.

  b) Cum $u$ și $v$ corespund unor vectori necoliniari, inegalitatea triunghiului este strictă, deci din (1)
  $ G_1 G_2 < (2A C + B D)/6, quad G_2 G_3 < (A C + 2B D)/6. $
  Perimetrul paralelogramului este
  $ 2(G_1 G_2 + G_2 G_3) < 2 dot (3A C + 3B D)/6 = A C + B D. $
]

// ============================================================================
// PROBLEMA 26358
// ============================================================================
#problem(26358, author: $ast ast ast$)[
  Fie $z_1, z_2 in CC$, astfel încât $abs(z_1 - 1 - i) <= 1$ și $abs(z_2 + 2 + 2i) <= 2$. Demonstrați că $3(sqrt(2) - 1) <= abs(z_1 - z_2) <= 3(sqrt(2) + 1)$.
]

#proof[
  Notăm $u = z_1 - (1 + i)$ și $v = z_2 + (2 + 2i)$, cu $abs(u) <= 1$ și $abs(v) <= 2$. Atunci
  $ z_1 - z_2 = (3 + 3i) + (u - v), $
  unde $abs(3 + 3i) = 3sqrt(2)$ și $abs(u - v) <= abs(u) + abs(v) <= 3$. Din inegalitatea triunghiului,
  $ abs(z_1 - z_2) <= abs(3 + 3i) + abs(u - v) <= 3sqrt(2) + 3 = 3(sqrt(2) + 1), $
  $ abs(z_1 - z_2) >= abs(3 + 3i) - abs(u - v) >= 3sqrt(2) - 3 = 3(sqrt(2) - 1). $
]

// ============================================================================
// PROBLEMA 26359
// ============================================================================
#problem(26359, author: "George-Florin Șerban")[
  Rezolvați în mulțimea numerelor reale ecuația
  $ sqrt(x-1) + sqrt(6-x) + sqrt(4x+1) = (4x^2 - 5x + 66)/12. $
]

#proof[
  Condițiile de existență dau $x in [1, 6]$. Din inegalitatea mediilor,
  $ sqrt(x-1) = sqrt(1 dot (x-1)) <= x/2, $
  $ sqrt(6-x) = 1/2 sqrt(4(6-x)) <= (10-x)/4, $
  $ sqrt(4x+1) = 1/3 sqrt(9(4x+1)) <= (4x+10)/6. $
  Prin adunare,
  $ sqrt(x-1) + sqrt(6-x) + sqrt(4x+1) <= (6x + 30 - 3x + 8x + 20)/12 = (11x + 50)/12. $
  Dacă $x$ este soluție, atunci
  $ (4x^2 - 5x + 66)/12 <= (11x + 50)/12 <=> 4x^2 - 16x + 16 <= 0 <=> 4(x-2)^2 <= 0, $
  deci $x = 2$. Pentru $x = 2$ ambii membri sunt egali cu 6.

  Prin urmare, ecuația are soluția unică $x = 2$.
]

// ============================================================================
// PROBLEMA 26360
// ============================================================================
#problem(26360, author: $ast ast ast$)[
  Rezolvați în mulțimea numerelor reale ecuația
  $ 8 log_3^2 x - 6(x-1) dot log_3 x + x^2 = 2x - 1. $
]

#proof[
  Condiția de existență este $x > 0$. Notând $t = log_3 x$ și $y = x - 1$, ecuația devine
  $ 8t^2 - 6t y + y^2 = 0 <=> (2t - y)(4t - y) = 0, $
  deci $2 log_3 x = x - 1$ sau $4 log_3 x = x - 1$.

  Funcția $log_3$ este strict concavă, deci graficul ei are cel mult două puncte comune cu orice dreaptă. Așadar, fiecare dintre cele două ecuații are cel mult două soluții.

  Ecuația $2 log_3 x = x - 1$ are soluțiile $x = 1$ și $x = 3$.

  Ecuația $4 log_3 x = x - 1$ are soluțiile $x = 1$ și $x = 9$.

  Prin urmare, $x in {1, 3, 9}$.
]
