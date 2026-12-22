#import "../lib/my-math.typ": *

#show: project.with(
  title: "Rezolvari suplimentul gazetei matematice 9 pe 2026",
  author: "Andrei Pana",
  date: datetime.today().display()
)

// ============================================================================
// PROBLEMA 26253
// ============================================================================
#problem(26253, author: "Rareș Ciobanu")[
  Fie $a, b, c$ trei numere reale pozitive, astfel încât $a b c = 1$. Demonstrați inegalitatea:
  $ ln(1+a) + ln(1+b) + ln(1+c) >= ln(5 + a + b + c + 1/3 dot sum_"cic" (sqrt(a b) - sqrt(b c))^2). $
]

#proof[
  Funcția $ln$ este strict crescătoare, deci inegalitatea este echivalentă cu
  $ (1+a)(1+b)(1+c) >= 5 + a + b + c + 1/3 sum_"cic" (sqrt(a b) - sqrt(b c))^2. $
  Cum $a b c = 1$, membrul stâng este $2 + a + b + c + a b + b c + c a$. De asemenea, $sqrt(a b) dot sqrt(b c) = sqrt(b dot a b c) = sqrt(b)$, deci
  $ sum_"cic" (sqrt(a b) - sqrt(b c))^2 = 2(a b + b c + c a) - 2(sqrt(a) + sqrt(b) + sqrt(c)). $
  Inegalitatea devine
  $ 3(a b + b c + c a) - 9 >= 2(a b + b c + c a) - 2(sqrt(a) + sqrt(b) + sqrt(c)), $
  adică
  $ a b + b c + c a + 2(sqrt(a) + sqrt(b) + sqrt(c)) >= 9. $
  Aceasta este adevărată, deoarece din inegalitatea mediilor
  $ a b + b c + c a >= 3 root(3, (a b c)^2) = 3 quad "și" quad sqrt(a) + sqrt(b) + sqrt(c) >= 3 root(6, a b c) = 3. $
  Egalitatea are loc pentru $a = b = c = 1$.
]

// ============================================================================
// PROBLEMA 26254
// ============================================================================
#problem(26254, author: "Traian Tămâian")[
  Demonstrați că ecuația $(x-1)(y-1) = root(3, z)(x + y - root(3, z))$ are o infinitate de soluții în mulțimea numerelor naturale nenule.
]

#proof[
  Căutăm soluții cu $z = t^3$, $t in NN^*$. Ecuația devine
  $ x y - (t+1)(x+y) + t^2 + 1 = 0 <=> (x - t - 1)(y - t - 1) = (t+1)^2 - t^2 - 1 = 2t. $
  Alegând $x - t - 1 = 1$ și $y - t - 1 = 2t$, obținem $x = t + 2$ și $y = 3t + 1$.

  Prin urmare, pentru orice $t in NN^*$, tripletul $(x, y, z) = (t+2, 3t+1, t^3)$ este soluție în numere naturale nenule. Aceste triplete sunt distincte, deci ecuația are o infinitate de soluții.
]

// ============================================================================
// PROBLEMA 26255
// ============================================================================
#problem(26255, author: "Patrick-Costin Mitroi")[
  Fie $a, b, c, x in (1, infinity)$. Arătați că
  $ sum_"cic" (log_x a dot log_x (b c) + log_x b dot log_x c)/(log_x a b dot log_x a c) <= 9/4. $
]

#proof[
  Notăm $u = log_x a$, $v = log_x b$, $w = log_x c$. Cum $a, b, c, x > 1$, avem $u, v, w > 0$. Fie $s = u + v + w$, $q = u v + v w + w u$ și $r = u v w$.

  Fiecare numărător este egal cu $q$, de exemplu $u(v+w) + v w = q$. Suma din enunț este deci
  $ q (1/((u+v)(u+w)) + 1/((v+w)(v+u)) + 1/((w+u)(w+v))) = (2 s q)/((u+v)(v+w)(w+u)). $
  Cum $(u+v)(v+w)(w+u) = s q - r$, inegalitatea devine
  $ (2 s q)/(s q - r) <= 9/4 <=> 8 s q <= 9 s q - 9r <=> s q >= 9r. $
  Aceasta este adevărată, deoarece din inegalitatea mediilor
  $ s q >= 3 root(3, u v w) dot 3 root(3, (u v w)^2) = 9 u v w = 9r. $
  Egalitatea are loc pentru $a = b = c$.
]

// ============================================================================
// PROBLEMA 26256
// ============================================================================
#problem(26256, author: $ast ast ast$)[
  Determinați partea întreagă a numărului $A = 28 dot log_5 3$.
]

#proof[
  Avem $A = log_5 3^28$. Arătăm că $5^19 < 3^28 < 5^20$.

  Din $3^7 = 2187 < 3125 = 5^5$ rezultă, prin ridicare la puterea a patra, $3^28 < 5^20$.

  Din inegalitatea lui Bernoulli,
  $ 3^28/5^19 = 3/5 dot (3^3/5^2)^9 = 3/5 (1 + 2/25)^9 >= 3/5 (1 + 18/25) = 129/125 > 1, $
  deci $3^28 > 5^19$.

  Așadar $19 < A < 20$, deci $floor(A) = 19$.
]

// ============================================================================
// PROBLEMA 26257
// ============================================================================
#problem(26257, author: $ast ast ast$)[
  Determinați mulțimea numerelor reale $m$ pentru care funcția $f : RR -> RR$, $f(x) = 1/2026 sqrt((m+2)x^2 - 2m x + m + 1)$ este corect definită.
]

#proof[
  Funcția este corect definită dacă și numai dacă
  $ (m+2)x^2 - 2m x + m + 1 >= 0, quad forall x in RR. quad (1) $

  Dacă $m = -2$, relația (1) devine $4x - 1 >= 0$ pentru orice $x in RR$, fals (de exemplu, pentru $x = 0$).

  Dacă $m != -2$, relația (1) are loc dacă și numai dacă $m + 2 > 0$ și $Delta <= 0$. Avem
  $ Delta = 4m^2 - 4(m+2)(m+1) = -4(3m + 2) <= 0 <=> m >= -2/3. $
  Pentru $m >= -2/3$ condiția $m + 2 > 0$ este îndeplinită.

  Prin urmare, $m in [-2/3, infinity)$.
]

// ============================================================================
// PROBLEMA 26258
// ============================================================================
#problem(26258, author: $ast ast ast$)[
  Demonstrați că:\
  a) $log_a b + log_b c + log_c a >= 3$, unde $a, b, c in (0,1)$;\
  b) $log_(a b) c + log_(b c) a + log_(c a) b >= 3/2$, dacă $a, b, c in (0,1)$.
]

#proof[
  Notăm $x = -lg a$, $y = -lg b$, $z = -lg c$. Cum $a, b, c in (0,1)$, avem $x, y, z > 0$.

  a) Din inegalitatea mediilor,
  $ log_a b + log_b c + log_c a = y/x + z/y + x/z >= 3 root(3, y/x dot z/y dot x/z) = 3. $

  b) Avem $log_(a b) c = (lg c)/(lg a + lg b) = z/(x+y)$ și analoagele. Notând $s = x + y + z$,
  $ z/(x+y) + x/(y+z) + y/(z+x) = s (1/(x+y) + 1/(y+z) + 1/(z+x)) - 3. $
  Din inegalitatea dintre media aritmetică și media armonică,
  $ 1/(x+y) + 1/(y+z) + 1/(z+x) >= 9/(2s), $
  deci suma este cel puțin $9/2 - 3 = 3/2$.
]

// ============================================================================
// PROBLEMA 26259
// ============================================================================
#problem(26259, author: $ast ast ast$)[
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
// PROBLEMA 26260
// ============================================================================
#problem(26260, author: $ast ast ast$)[
  Fie $f : RR -> RR$ o funcție cu proprietatea $f(f(x)) = x^2 - x + 1, forall x in RR$. Arătați că:\
  a) $f(1) = 1$;\
  b) funcțiile $f, g : RR -> RR$, $g(x) = x^2 - x f(x) + 1$ nu sunt injective.
]

#proof[
  a) Pentru $x = 1$ obținem $f(f(1)) = 1$. Aplicând $f$, $f(f(f(1))) = f(1)$. Pe de altă parte, din relația dată pentru $x = f(1)$,
  $ f(f(f(1))) = f(1)^2 - f(1) + 1. $
  Deci $f(1)^2 - 2f(1) + 1 = 0$, adică $(f(1) - 1)^2 = 0$, de unde $f(1) = 1$.

  b) Avem $f(f(0)) = 1 = f(f(1))$. Dacă $f$ ar fi injectivă, atunci $f compose f$ ar fi injectivă, deci $0 = 1$, fals. Așadar $f$ nu este injectivă.

  Din a), $g(1) = 1 - f(1) + 1 = 1$. Cum $g(0) = 1$, avem $g(0) = g(1)$, deci $g$ nu este injectivă.
]

// ============================================================================
// PROBLEMA 26261
// ============================================================================
#problem(26261, author: "Mihaela Berindeanu")[
  Fie $z_1, z_2$ soluțiile complexe ale ecuației
  $ a z^2 + (2 + 2i)z + 1 + i sqrt(7) = 0, $
  unde $a in CC^*$. Demonstrați că cel puțin unul dintre numerele $z_1, z_2$ are modulul mai mic sau egal cu 2.
]

#proof[
  Din relațiile lui Viète, $z_1 + z_2 = -(2+2i)/a$ și $z_1 z_2 = (1 + i sqrt(7))/a != 0$. Deci $z_1, z_2 != 0$ și
  $ abs(1/z_1 + 1/z_2) = abs((z_1 + z_2)/(z_1 z_2)) = abs(2 + 2i)/abs(1 + i sqrt(7)) = (2sqrt(2))/sqrt(8) = 1. $
  Dacă $abs(z_1) > 2$ și $abs(z_2) > 2$, atunci
  $ 1 = abs(1/z_1 + 1/z_2) <= 1/abs(z_1) + 1/abs(z_2) < 1/2 + 1/2 = 1, $
  contradicție. Prin urmare, cel puțin unul dintre numerele $z_1, z_2$ are modulul cel mult 2.
]

// ============================================================================
// PROBLEMA 26262
// ============================================================================
#problem(26262, author: "Cristian Rusișoru")[
  Rezolvați ecuația ${4^(x-3) + log_4 (2x)} = 2^(x-2) + log_4 x/2$, unde ${x}$ reprezintă partea fracționară a numărului real $x$.
]

#proof[
  Condiția de existență este $x > 0$. Presupunem că $x$ este soluție.

  Funcția $h : (0, infinity) -> RR$, $h(x) = 2^(x-2) + log_4 x/2$ este strict crescătoare și $h(2) = 1$. Cum partea fracționară este mai mică decât 1, avem $h(x) < 1 = h(2)$, deci $x < 2$. Notând $u = 2^(x-2)$, rezultă $u in (0, 1)$.

  Diferența dintre un număr și partea sa fracționară este un număr întreg, deci
  $ 4^(x-3) + log_4 (2x) - 2^(x-2) - log_4 x/2 in ZZ. $
  Cum $4^(x-3) = u^2/4$ și $log_4 (2x) - log_4 x/2 = log_4 4 = 1$, aceasta înseamnă
  $ u^2/4 - u + 1 = (1 - u/2)^2 in ZZ. $
  Dar $u in (0,1)$, deci $(1 - u/2)^2 in (1/4, 1)$, contradicție.

  Prin urmare, ecuația nu are soluții.
]

// ============================================================================
// PROBLEMA 26263
// ============================================================================
#problem(26263, author: "Cristian Rusișoru")[
  Fie numerele complexe $x$ și $y$ cu $abs(x) > abs(y)$, respectiv $z = abs(y)/abs(x) dot x$. Arătați că:\
  a) $abs(x - y) > abs(y - z)$;\
  b) $abs(y - z) + abs(x) >= abs(x - y) + abs(y)$.
]

#proof[
  Notăm $r = abs(x)$ și $s = abs(y)$, cu $r > s >= 0$. Atunci $z = s/r x$ și $abs(z) = s$.

  a) Fie $c = "Re"(x overline(y)) <= abs(x overline(y)) = r s$. Avem
  $ abs(x-y)^2 = r^2 + s^2 - 2c, quad abs(y-z)^2 = s^2 + s^2 - 2 s/r c, $
  deci
  $ abs(x-y)^2 - abs(y-z)^2 = r^2 - s^2 - 2c (r-s)/r >= r^2 - s^2 - 2s(r-s) = (r-s)^2 > 0. $
  Rezultă $abs(x-y) > abs(y-z)$.

  b) Avem $abs(x - z) = abs(x) (1 - s/r) = r - s = abs(x) - abs(y)$. Din inegalitatea triunghiului,
  $ abs(x-y) <= abs(x-z) + abs(z-y) = abs(x) - abs(y) + abs(y-z), $
  adică $abs(y-z) + abs(x) >= abs(x-y) + abs(y)$.
]

// ============================================================================
// PROBLEMA 26264
// ============================================================================
#problem(26264, author: "Ion Ciudin")[
  Determinați $a, b, c in (1, infinity)$, cu $a b c = 10$, știind că
  $ (1/sqrt(lg a) + 1/sqrt(lg b) + 1/sqrt(lg c))^2 dot (lg^2 a + lg^2 b + lg^2 c)^3 = 1. $
]

#proof[
  Notăm $x = lg a$, $y = lg b$, $z = lg c$. Atunci $x, y, z > 0$ și $x + y + z = lg(a b c) = 1$.

  Din inegalitatea mediilor, $1 = x + y + z >= 3 root(3, x y z)$, deci $x y z <= 1/27$ și
  $ (1/sqrt(x) + 1/sqrt(y) + 1/sqrt(z))^2 >= (3/root(6, x y z))^2 = 9/root(3, x y z) >= 27. $
  Din inegalitatea Cauchy--Buniakowski--Schwarz,
  $ x^2 + y^2 + z^2 >= (x+y+z)^2/3 = 1/3 => (x^2 + y^2 + z^2)^3 >= 1/27. $
  Înmulțind, membrul stâng al relației din enunț este cel puțin $27 dot 1/27 = 1$. Relația impune deci egalitatea în toate inegalitățile, adică $x = y = z = 1/3$, valori care o verifică.

  Prin urmare, $a = b = c = root(3, 10)$.
]
