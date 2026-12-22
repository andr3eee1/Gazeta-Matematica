#import "@local/my-math:0.1.0": *

#show: project.with(
  title: "Rezolvari suplimentul gazetei matematice 10 pe 2026",
  author: "Andrei Pana",
  date: datetime.today().display()
)

// ============================================================================
// PROBLEMA 26301
// ============================================================================
#problem(26301, author: "Simona Vladimirescu")[
  Fie $x_1, x_2, x_3, ..., x_2026 in [2, 4]$. Demonstrați că
  $ log_(x_1) (6x_2 - 8) + log_(x_2) (6x_3 - 8) + log_(x_3) (6x_4 - 8) + dots.c + log_(x_2026) (6x_1 - 8) >= 4052. $
]

#proof[
  Pentru orice $x in [2,4]$ avem $(x-2)(x-4) <= 0$, adică $6x - 8 >= x^2$. Notăm $x_2027 = x_1$. Cum $x_k > 1$, funcția $log_(x_k)$ este crescătoare, deci
  $ log_(x_k) (6x_(k+1) - 8) >= log_(x_k) x_(k+1)^2 = 2 log_(x_k) x_(k+1), quad forall k in overline(1\,2026). $
  Numerele $log_(x_k) x_(k+1)$ sunt pozitive și
  $ log_(x_1) x_2 dot log_(x_2) x_3 dot ... dot log_(x_2026) x_1 = 1. $
  Din inegalitatea mediilor,
  $ sum_(k=1)^2026 log_(x_k) (6x_(k+1) - 8) >= 2 sum_(k=1)^2026 log_(x_k) x_(k+1) >= 2 dot 2026 = 4052. $
]

// ============================================================================
// PROBLEMA 26302
// ============================================================================
#problem(26302, author: "Cristina Drugă și Neculai Stanciu")[
  Determinați toate tripletele $(x, y, z) in RR^3$ care satisfac
  $ cases(x + y + z = 3\,, x^2 + y^2 + z^2 = 5\,, x^3 + y^3 + z^3 = 9.) $
]

#proof[
  Din primele două ecuații,
  $ x y + y z + z x = ((x+y+z)^2 - (x^2+y^2+z^2))/2 = (9-5)/2 = 2. $
  Din identitatea
  $ x^3 + y^3 + z^3 - 3x y z = (x+y+z)(x^2+y^2+z^2 - x y - y z - z x) $
  obținem $9 - 3x y z = 3(5 - 2)$, deci $x y z = 0$.

  Din relațiile lui Viète, $x, y, z$ sunt rădăcinile ecuației
  $ t^3 - 3t^2 + 2t = 0 <=> t(t-1)(t-2) = 0. $
  Prin urmare, soluțiile sunt $(0,1,2)$ și permutările sale, care verifică sistemul.
]

// ============================================================================
// PROBLEMA 26303
// ============================================================================
#problem(26303, author: "Cristina Drugă și Neculai Stanciu")[
  Stabiliți dacă sistemul de ecuații are soluții reale pozitive:
  $ cases(log_2 x + x = y^2 - y + 2\,, log_2 y + y = z^2 - z + 2\,, log_2 z + z = x^2 - x + 2.) $
]

#proof[
  Presupunem că există o soluție cu $x, y, z > 0$. Adunând ecuațiile obținem $g(x) + g(y) + g(z) = 0$, unde
  $ g : (0, infinity) -> RR, quad g(t) = log_2 t - t^2 + 2t - 2. $
  Arătăm că $g(t) < 0$ pentru orice $t > 0$.

  Dacă $0 < t < 2$, atunci $log_2 t < 1 <= 1 + (t-1)^2 = t^2 - 2t + 2$, deci $g(t) < 0$.

  Dacă $t >= 2$, atunci $log_2 t < t$, deoarece $2^t > t$, iar $t <= t^2 - 2t + 2$, deoarece $(t-1)(t-2) >= 0$. Deci $g(t) < 0$.

  Rezultă $g(x) + g(y) + g(z) < 0$, contradicție. Prin urmare, sistemul nu are soluții reale pozitive.
]

// ============================================================================
// PROBLEMA 26304
// ============================================================================
#problem(26304, author: $ast ast ast$)[
  Fie șirul $(a_n)_(n>=1)$ cu proprietatea că $a_1 = 3$ și $a_(n+1) = a_n^2 - 2$, pentru orice $n >= 1$. Arătați că $(a_m, a_n) = 1$, pentru orice $m, n >= 1, m != n$.
]

#proof[
  Cum $a_1 = 3$ este impar și $a_(n+1) = a_n^2 - 2$, prin inducție toți termenii șirului sunt impari.

  Fie $m < n$ și $d = (a_m, a_n)$. Din $a_m equiv 0 (mod d)$ rezultă
  $ a_(m+1) equiv -2 (mod d), quad a_(m+2) equiv (-2)^2 - 2 = 2 (mod d), $
  iar dacă $a_j equiv 2 (mod d)$, atunci $a_(j+1) equiv 2^2 - 2 = 2 (mod d)$. Prin inducție, $a_j equiv 2 (mod d)$ pentru orice $j >= m+2$.

  Așadar $a_n equiv plus.minus 2 (mod d)$. Cum $d | a_n$, rezultă $d | 2$. Dar $d$ divide numărul impar $a_n$, deci $d = 1$.
]

// ============================================================================
// PROBLEMA 26305
// ============================================================================
#problem(26305, author: $ast ast ast$)[
  Determinați mulțimea $M$ a numerelor reale $x$ pentru care
  $ log_((x+4)/2) (log_2 (2x-1)/(3+x)) < 0. $
]

#proof[
  Condițiile de existență sunt $x > -4$, $x != -2$, $x != -3$, $(2x-1)/(x+3) > 0$ și $log_2 (2x-1)/(x+3) > 0$. Ultima este echivalentă cu
  $ (2x-1)/(x+3) > 1 <=> (x-4)/(x+3) > 0 <=> x in (-infinity, -3) union (4, infinity). $
  Deci $x in (-4, -3) union (4, infinity)$. Avem
  $ (2x-1)/(x+3) - 2 = (-7)/(x+3). quad (1) $

  Dacă $x in (4, infinity)$, atunci $(x+4)/2 > 1$, deci inecuația este echivalentă cu $log_2 (2x-1)/(x+3) < 1$, adică $(2x-1)/(x+3) < 2$, adevărat din (1), deoarece $x + 3 > 0$.

  Dacă $x in (-4, -3)$, atunci $(x+4)/2 in (0, 1/2)$, deci inecuația este echivalentă cu $log_2 (2x-1)/(x+3) > 1$, adică $(2x-1)/(x+3) > 2$, adevărat din (1), deoarece $x + 3 < 0$.

  Prin urmare, $M = (-4, -3) union (4, infinity)$.
]

// ============================================================================
// PROBLEMA 26306
// ============================================================================
#problem(26306, author: $ast ast ast$)[
  Se consideră o mulțime $M$ de numere complexe care satisface proprietățile:\
  i) $i in M$;\
  ii) $x in M inter RR => (cos 2x + i sin 2x) in M$;\
  iii) $x in RR$ și $(cos x + i sin x) in M => x in M$.\
  Arătați că $0 in M$ și ${k pi | k in ZZ} subset M$.
]

#proof[
  Din i), $cos pi/2 + i sin pi/2 = i in M$, deci din iii) rezultă $pi/2 in M$. Din ii) pentru $x = pi/2$ obținem $cos pi + i sin pi = -1 in M$.

  Pentru orice $k in ZZ$ avem $cos (2k+1)pi + i sin (2k+1)pi = -1 in M$, deci din iii)
  $ (2k+1)pi in M, quad forall k in ZZ. quad (1) $
  În particular, $pi in M$, iar din ii) pentru $x = pi$ obținem $cos 2pi + i sin 2pi = 1 in M$.

  Pentru orice $k in ZZ$ avem $cos 2k pi + i sin 2k pi = 1 in M$, deci din iii)
  $ 2k pi in M, quad forall k in ZZ. quad (2) $
  Pentru $k = 0$ în (2) rezultă $0 in M$, iar din (1) și (2) rezultă ${k pi | k in ZZ} subset M$.
]

// ============================================================================
// PROBLEMA 26307
// ============================================================================
#problem(26307, author: $ast ast ast$)[
  Arătați că nu există funcții injective $f : RR -> RR$ cu proprietatea $f(2^x) + f(5^x) = 1, forall x in RR$.
]

#proof[
  Presupunem că există o funcție injectivă $f$ cu proprietatea din enunț. Pentru $x = 1$ și $x = log_2 5$ obținem
  $ f(2) + f(5) = 1, quad f(5) + f(5^(log_2 5)) = 1, $
  de unde $f(2) = f(5^(log_2 5))$. Din injectivitate, $2 = 5^(log_2 5)$. Dar $log_2 5 > 1$, deci $5^(log_2 5) > 5 > 2$, contradicție.

  Prin urmare, nu există astfel de funcții.
]

// ============================================================================
// PROBLEMA 26308
// ============================================================================
#problem(26308, author: $ast ast ast$)[
  a) Demonstrați că funcția $f : RR -> RR, f(x) = 5^x$ are proprietatea $f((a+b)/2) <= (f(a)+f(b))/2, forall a, b in RR$.\
  b) Demonstrați că funcția $f : (0, +infinity) -> RR, f(x) = log_5 x$ are proprietatea $f((a+b)/2) >= (f(a)+f(b))/2, forall a, b in (0, +infinity)$.
]

#proof[
  a) Aplicând inegalitatea mediilor numerelor pozitive $5^a$ și $5^b$, obținem
  $ f((a+b)/2) = 5^((a+b)/2) = sqrt(5^a dot 5^b) <= (5^a + 5^b)/2 = (f(a)+f(b))/2, quad forall a, b in RR. $

  b) Pentru $a, b > 0$ avem $(a+b)/2 >= sqrt(a b)$. Cum funcția $log_5$ este crescătoare,
  $ f((a+b)/2) = log_5 (a+b)/2 >= log_5 sqrt(a b) = (log_5 a + log_5 b)/2 = (f(a)+f(b))/2. $
]

// ============================================================================
// PROBLEMA 26309
// ============================================================================
#problem(26309, author: $ast ast ast$)[
  Determinați $z in CC$ pentru care $abs(z) = abs(z-1) = abs(z^2 - z + 1)$.
]

#proof[
  Fie $z = a + i b$, cu $a, b in RR$. Din $abs(z)^2 = abs(z-1)^2$ rezultă $a^2 = (a-1)^2$, deci $a = 1/2$. Atunci $z + overline(z) = 1$, adică $1 - z = overline(z)$. Notând $r = abs(z) > 0$,
  $ z^2 - z + 1 = 1 - z(1-z) = 1 - z overline(z) = 1 - r^2. $
  Ecuația $abs(z) = abs(z^2 - z + 1)$ devine $r = abs(1 - r^2)$.

  Dacă $1 - r^2 = r$, atunci $r = (sqrt(5)-1)/2$ și $b^2 = r^2 - 1/4 = (3 - sqrt(5))/2 - 1/4 = (5 - 2sqrt(5))/4$.

  Dacă $r^2 - 1 = r$, atunci $r = (sqrt(5)+1)/2$ și $b^2 = r^2 - 1/4 = (3 + sqrt(5))/2 - 1/4 = (5 + 2sqrt(5))/4$.

  Prin urmare,
  $ z in {1/2 plus.minus i/2 sqrt(5 - 2sqrt(5)), quad 1/2 plus.minus i/2 sqrt(5 + 2sqrt(5))}. $
]

// ============================================================================
// PROBLEMA 26310
// ============================================================================
#problem(26310, author: $ast ast ast$)[
  Fie $z_1, z_2, z_3 in CC$ pentru care $abs(z_1) = abs(z_2) = abs(z_3) = 1$ și $z_1 + z_2 + z_3 = 1$. Arătați că unul dintre numerele $z_1, z_2, z_3$ este egal cu 1.
]

#proof[
  Cum $abs(z_k) = 1$, avem $overline(z_k) = 1/z_k$, $k in overline(1\,3)$. Conjugând relația $z_1 + z_2 + z_3 = 1$ obținem
  $ 1/z_1 + 1/z_2 + 1/z_3 = 1 => z_1 z_2 + z_2 z_3 + z_3 z_1 = z_1 z_2 z_3. $
  Atunci
  $ (1-z_1)(1-z_2)(1-z_3) &= 1 - (z_1+z_2+z_3) + (z_1 z_2 + z_2 z_3 + z_3 z_1) - z_1 z_2 z_3 \
    &= 1 - 1 + 0 = 0, $
  deci unul dintre numerele $z_1, z_2, z_3$ este egal cu 1.
]

// ============================================================================
// PROBLEMA 26311
// ============================================================================
#problem(26311, author: "Dan Dumitrescu")[
  Pentru $x >= 0$, fie $F(x) = [x]^4 - 2[x]^2 - [x^4 + 4x^2]$, unde $[a]$ reprezintă partea întreagă a numărului real $a$. Spunem că un număr întreg $m >= 0$ este _rigid_ dacă ecuația $F(x) = -m$ are soluții, iar toate soluțiile ei au aceeași parte întreagă. Determinați toate numerele rigide.
]

#proof[
  Fie $n in NN$ și $x in [n, n+1)$, deci $[x] = n$. Funcția $x |-> x^4 + 4x^2$ este continuă și strict crescătoare pe $[0, infinity)$, deci, când $x$ parcurge $[n, n+1)$, $[x^4 + 4x^2]$ ia exact valorile întregi de la $n^4 + 4n^2$ la $(n+1)^4 + 4(n+1)^2 - 1$. Cum $-F(x) = [x^4 + 4x^2] - n^4 + 2n^2$, iar
  $ (n+1)^4 + 4(n+1)^2 - 1 - n^4 + 2n^2 = 4n^3 + 12n^2 + 12n + 4 = 4(n+1)^3, $
  rezultă că $-F(x)$ ia exact valorile întregi din intervalul $I_n = [6n^2, 4(n+1)^3]$.

  Prin urmare, $m$ este rigid dacă și numai dacă aparține exact unuia dintre intervalele $I_n$, $n in NN$. Avem
  $ I_0 = [0, 4], quad I_1 = [6, 32], quad I_2 = [24, 108], quad 6n^2 >= 54 "pentru" n >= 3. $

  Fie $m <= 53$. Atunci $m$ poate aparține doar intervalelor $I_0, I_1, I_2$. Numerele $0, ..., 4$ aparțin doar lui $I_0$, numărul 5 nu aparține niciunui interval, $6, ..., 23$ aparțin doar lui $I_1$, $24, ..., 32$ aparțin lui $I_1$ și $I_2$, iar $33, ..., 53$ aparțin doar lui $I_2$.

  Fie $m >= 54$. Există $n >= 3$ cu $6n^2 <= m < 6(n+1)^2$. Cum $2n^2 - (n+1)^2 = (n-1)^2 - 2 > 0$, avem
  $ m < 6(n+1)^2 < 12n^2 <= 4n^3 < 4(n+1)^3. $
  Cum și $m >= 6n^2 > 6(n-1)^2$, rezultă $m in I_(n-1) inter I_n$, deci $m$ nu este rigid.

  În concluzie, numerele rigide sunt cele din mulțimea ${0, 1, ..., 4} union {6, 7, ..., 23} union {33, 34, ..., 53}$.
]

// ============================================================================
// PROBLEMA 26312
// ============================================================================
#problem(26312, author: "Mihaela Berindeanu")[
  Fie $z_1, z_2, z_3 in CC$, diferite două câte două. Arătați că
  $ sum_"ciclic" 1/(abs(z_1 + z_2 - 2z_3)^2 + abs(z_1 + z_3 - 2z_2)^2) <= (abs(z_1-z_2)^2 + abs(z_2-z_3)^2 + abs(z_3-z_1)^2)/(6[abs(z_1-z_2) abs(z_2-z_3) abs(z_3-z_1)]^(4/3)). $
]

#proof[
  Notăm $x = abs(z_2 - z_3)^2$, $y = abs(z_3 - z_1)^2$, $z = abs(z_1 - z_2)^2$, cu $x, y, z > 0$. Din identitatea paralelogramului, $abs(u+v)^2 = 2abs(u)^2 + 2abs(v)^2 - abs(u-v)^2$, pentru $u = z_1 - z_3$ și $v = z_2 - z_3$ obținem
  $ abs(z_1 + z_2 - 2z_3)^2 = 2x + 2y - z, $
  și analog $abs(z_1 + z_3 - 2z_2)^2 = 2x + 2z - y$. Suma lor este $4x + y + z$, deci inegalitatea din enunț este echivalentă cu
  $ 1/(4x+y+z) + 1/(x+4y+z) + 1/(x+y+4z) <= (x+y+z)/(6 (x y z)^(2/3)). $

  Fie $g = root(3, x y z)$. Din inegalitatea mediilor,
  $ 4x + y + z = x+x+x+x+y+z >= 6 root(6, x^4 y z) = 6 root(6, x^3 g^3) = 6 sqrt(x g), $
  deci
  $ 1/(4x+y+z) <= 1/(6 sqrt(x g)) = sqrt(y z)/(6 sqrt(x y z dot g)) = sqrt(y z)/(6 g^2). $
  Adunând cu relațiile analoage și folosind $sqrt(x y) + sqrt(y z) + sqrt(z x) <= x + y + z$, obținem
  $ 1/(4x+y+z) + 1/(x+4y+z) + 1/(x+y+4z) <= (sqrt(x y) + sqrt(y z) + sqrt(z x))/(6g^2) <= (x+y+z)/(6g^2), $
  adică inegalitatea cerută, deoarece $g^2 = (x y z)^(2/3)$. Egalitatea are loc pentru $x = y = z$.
]
