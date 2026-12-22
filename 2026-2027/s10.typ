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
  *Ideea:* pe $[2,4]$ avem $6x - 8 >= x^2$; apoi produsul logaritmilor "în lanț" este 1.

  Pentru $x in [2,4]$: $(x-2)(x-4) <= 0 <=> 6x - 8 >= x^2$. Bazele sunt mai mari ca 1, deci (cu $x_2027 = x_1$)
  $ log_(x_k) (6x_(k+1) - 8) >= log_(x_k) x_(k+1)^2 = 2 log_(x_k) x_(k+1). $
  Numerele $log_(x_k) x_(k+1)$ sunt pozitive și au produsul
  $ log_(x_1) x_2 dot log_(x_2) x_3 dot ... dot log_(x_2026) x_1 = 1, $
  deci, din inegalitatea mediilor, suma lor este cel puțin $2026$. Așadar suma din enunț este cel puțin $2 dot 2026 = 4052$.
]

// ============================================================================
// PROBLEMA 26302
// ============================================================================
#problem(26302, author: "Cristina Drugă și Neculai Stanciu")[
  Determinați toate tripletele $(x, y, z) in RR^3$ care satisfac
  $ cases(x + y + z = 3\,, x^2 + y^2 + z^2 = 5\,, x^3 + y^3 + z^3 = 9.) $
]

#proof[
  *Ideea:* aflăm $x y + y z + z x$ și $x y z$, apoi folosim relațiile lui Viète.

  $ x y + y z + z x = ((x+y+z)^2 - (x^2+y^2+z^2))/2 = (9-5)/2 = 2. $
  Din identitatea $x^3 + y^3 + z^3 - 3x y z = (x+y+z)(x^2+y^2+z^2 - x y - y z - z x)$:
  $ 9 - 3x y z = 3(5 - 2) = 9 => x y z = 0. $
  Deci $x, y, z$ sunt rădăcinile ecuației
  $ t^3 - 3t^2 + 2t = 0 <=> t(t-1)(t-2) = 0. $

  $ #rect[$(x, y, z)$ este oricare dintre cele 6 permutări ale lui $(0, 1, 2)$] $
]

// ============================================================================
// PROBLEMA 26303
// ============================================================================
#problem(26303, author: "Cristina Drugă și Neculai Stanciu")[
  Stabiliți dacă sistemul de ecuații are soluții reale pozitive:
  $ cases(log_2 x + x = y^2 - y + 2\,, log_2 y + y = z^2 - z + 2\,, log_2 z + z = x^2 - x + 2.) $
]

#proof[
  *Ideea:* adunăm ecuațiile și arătăm că $log_2 t < t^2 - 2t + 2$ pentru orice $t > 0$.

  Adunând cele trei ecuații și grupând după variabile, obținem $g(x) + g(y) + g(z) = 0$, unde
  $ g(t) = log_2 t - (t^2 - 2t + 2) = log_2 t - 1 - (t-1)^2. $
  Arătăm că $g(t) < 0$ pentru orice $t > 0$:
  - Dacă $0 < t < 2$, atunci $log_2 t < 1 <= 1 + (t-1)^2$.
  - Dacă $t >= 2$, atunci $log_2 t < t$ (fiindcă $2^t > t$), iar $t <= t^2 - 2t + 2 <=> (t-1)(t-2) >= 0$, adevărat.
  Deci $g(x) + g(y) + g(z) < 0$, contradicție. *Sistemul nu are soluții reale pozitive.*
]

// ============================================================================
// PROBLEMA 26304
// ============================================================================
#problem(26304, author: $ast ast ast$)[
  Fie șirul $(a_n)_(n>=1)$ cu proprietatea că $a_1 = 3$ și $a_(n+1) = a_n^2 - 2$, pentru orice $n >= 1$. Arătați că $(a_m, a_n) = 1$, pentru orice $m, n >= 1, m != n$.
]

#proof[
  *Ideea:* modulo un divizor al lui $a_m$, șirul devine $0, -2, 2, 2, 2, ...$

  Toți termenii sunt impari: $a_1 = 3$, iar dacă $a_n$ este impar, atunci și $a_n^2 - 2$ este impar.

  Fie $m < n$ și $d$ un divizor comun pozitiv al lui $a_m$ și $a_n$. Modulo $d$:
  $ a_m equiv 0 => a_(m+1) equiv -2 => a_(m+2) equiv (-2)^2 - 2 = 2 => a_(m+3) equiv 2^2 - 2 = 2 => ... $
  Deci $a_n equiv plus.minus 2 (mod d)$. Dar $d | a_n$, deci $d | 2$. Cum $a_n$ este impar, $d$ este impar, așadar $d = 1$.
]

// ============================================================================
// PROBLEMA 26305
// ============================================================================
#problem(26305, author: $ast ast ast$)[
  Determinați mulțimea $M$ a numerelor reale $x$ pentru care
  $ log_((x+4)/2) (log_2 (2x-1)/(3+x)) < 0. $
]

#proof[
  *Ideea:* $log_b t < 0$ înseamnă că $b$ și $t$ sunt de o parte și de alta a lui 1.

  *Condiții de existență.* Baza: $x > -4$, $x != -2$. În plus,
  $ log_2 (2x-1)/(x+3) > 0 <=> (2x-1)/(x+3) > 1 <=> (x-4)/(x+3) > 0 <=> x < -3 " sau " x > 4. $
  Deci $x in (-4, -3) union (4, infinity)$. Vom compara $(2x-1)/(x+3)$ cu 2:
  $ (2x-1)/(x+3) - 2 = (-7)/(x+3). $

  - *Dacă $x > 4$*, baza este $(x+4)/2 > 4 > 1$, deci trebuie $log_2 (2x-1)/(x+3) < 1$, adică $(-7)/(x+3) < 0$, adevărat.
  - *Dacă $-4 < x < -3$*, baza este în $(0, 1/2)$, deci trebuie $log_2 (2x-1)/(x+3) > 1$, adică $(-7)/(x+3) > 0$, adevărat.

  $ #rect[$M = (-4, -3) union (4, infinity)$] $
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
  *Ideea:* alternăm iii) și ii): $i -> pi/2 -> -1 -> pi -> 1 -> 0$.

  Fie $k in ZZ$ oarecare.
  + $i = cos pi/2 + i sin pi/2 in M$, deci din iii) $pi/2 in M$.
  + Din ii) pentru $x = pi/2$: $cos pi + i sin pi = -1 in M$.
  + $-1 = cos (2k+1)pi + i sin (2k+1)pi$, deci din iii) $(2k+1)pi in M$. În particular $pi in M$.
  + Din ii) pentru $x = pi$: $cos 2pi + i sin 2pi = 1 in M$.
  + $1 = cos 2k pi + i sin 2k pi$, deci din iii) $2k pi in M$. Pentru $k = 0$ obținem $0 in M$.
  Pașii 3 și 5 dau toți multiplii impari și toți multiplii pari ai lui $pi$, deci ${k pi | k in ZZ} subset M$.
]

// ============================================================================
// PROBLEMA 26307
// ============================================================================
#problem(26307, author: $ast ast ast$)[
  Arătați că nu există funcții injective $f : RR -> RR$ cu proprietatea $f(2^x) + f(5^x) = 1, forall x in RR$.
]

#proof[
  *Ideea:* alegem două valori ale lui $x$ pentru care apare același termen, $f(5)$.

  Presupunem că există o astfel de funcție injectivă.
  - Pentru $x = 1$: $f(2) + f(5) = 1$.
  - Pentru $x = log_2 5$: $f(5) + f(5^(log_2 5)) = 1$.
  Scăzând, $f(2) = f(5^(log_2 5))$, iar din injectivitate $2 = 5^(log_2 5)$. Dar $log_2 5 > 1$, deci $5^(log_2 5) > 5 > 2$. Contradicție!
]

// ============================================================================
// PROBLEMA 26308
// ============================================================================
#problem(26308, author: $ast ast ast$)[
  a) Demonstrați că funcția $f : RR -> RR, f(x) = 5^x$ are proprietatea $f((a+b)/2) <= (f(a)+f(b))/2, forall a, b in RR$.\
  b) Demonstrați că funcția $f : (0, +infinity) -> RR, f(x) = log_5 x$ are proprietatea $f((a+b)/2) >= (f(a)+f(b))/2, forall a, b in (0, +infinity)$.
]

#proof[
  *Ideea:* ambele sunt inegalitatea $m_g <= m_a$.

  a) Aplicăm $m_g <= m_a$ numerelor pozitive $5^a$ și $5^b$:
  $ f((a+b)/2) = 5^((a+b)/2) = sqrt(5^a dot 5^b) <= (5^a + 5^b)/2 = (f(a)+f(b))/2. $

  b) Avem $(a+b)/2 >= sqrt(a b)$, iar $log_5$ este crescătoare:
  $ f((a+b)/2) = log_5 (a+b)/2 >= log_5 sqrt(a b) = (log_5 a + log_5 b)/2 = (f(a)+f(b))/2. $
]

// ============================================================================
// PROBLEMA 26309
// ============================================================================
#problem(26309, author: $ast ast ast$)[
  Determinați $z in CC$ pentru care $abs(z) = abs(z-1) = abs(z^2 - z + 1)$.
]

#proof[
  *Ideea:* din $abs(z) = abs(z-1)$ rezultă $1 - z = overline(z)$, deci $z^2 - z = -abs(z)^2$ este real.

  $abs(z) = abs(z-1)$ înseamnă că $z$ este pe mediatoarea segmentului $[0,1]$, deci $"Re" z = 1/2$. Atunci $z + overline(z) = 1$, adică $1 - z = overline(z)$, și
  $ z^2 - z + 1 = 1 - z(1-z) = 1 - z overline(z) = 1 - r^2, quad "unde" r = abs(z). $
  Rămâne ecuația $abs(1 - r^2) = r$, cu $r > 0$:
  - $1 - r^2 = r => r = (sqrt(5)-1)/2$, deci $r^2 = 1 - r = (3 - sqrt(5))/2$;
  - $r^2 - 1 = r => r = (sqrt(5)+1)/2$, deci $r^2 = 1 + r = (3 + sqrt(5))/2$.
  Scriem $z = 1/2 + i y$, cu $y^2 = r^2 - 1/4 = (5 minus.plus 2sqrt(5))/4 > 0$. Obținem 4 soluții:

  $ #rect[$z = 1/2 plus.minus i/2 sqrt(5 - 2sqrt(5)) quad "sau" quad z = 1/2 plus.minus i/2 sqrt(5 + 2sqrt(5))$] $
]

// ============================================================================
// PROBLEMA 26310
// ============================================================================
#problem(26310, author: $ast ast ast$)[
  Fie $z_1, z_2, z_3 in CC$ pentru care $abs(z_1) = abs(z_2) = abs(z_3) = 1$ și $z_1 + z_2 + z_3 = 1$. Arătați că unul dintre numerele $z_1, z_2, z_3$ este egal cu 1.
]

#proof[
  *Ideea:* conjugăm suma ($overline(z) = 1/z$) și calculăm $(1-z_1)(1-z_2)(1-z_3)$.

  Conjugând $z_1 + z_2 + z_3 = 1$ obținem
  $ 1/z_1 + 1/z_2 + 1/z_3 = 1 => z_1 z_2 + z_2 z_3 + z_3 z_1 = z_1 z_2 z_3. $
  Atunci
  $ (1-z_1)(1-z_2)(1-z_3) = 1 - underbrace((z_1+z_2+z_3), 1) + underbrace((z_1 z_2 + z_2 z_3 + z_3 z_1) - z_1 z_2 z_3, 0) = 0, $
  deci unul dintre factori este 0, adică unul dintre numere este egal cu 1.
]

// ============================================================================
// PROBLEMA 26311
// ============================================================================
#problem(26311, author: "Dan Dumitrescu")[
  Pentru $x >= 0$, fie $F(x) = [x]^4 - 2[x]^2 - [x^4 + 4x^2]$, unde $[a]$ reprezintă partea întreagă a numărului real $a$. Spunem că un număr întreg $m >= 0$ este _rigid_ dacă ecuația $F(x) = -m$ are soluții, iar toate soluțiile ei au aceeași parte întreagă. Determinați toate numerele rigide.
]

#proof[
  *Ideea:* pentru $[x] = n$ fixat, $-F(x)$ ia exact valorile întregi de la $6n^2$ la $4(n+1)^3$. Căutăm numerele aflate într-un singur astfel de interval.

  Fie $[x] = n$, deci $x in [n, n+1)$. Funcția $x^4 + 4x^2$ este continuă și strict crescătoare, deci $[x^4 + 4x^2]$ ia toate valorile întregi de la $n^4 + 4n^2$ până la $(n+1)^4 + 4(n+1)^2 - 1$. Cum $-F(x) = [x^4 + 4x^2] - n^4 + 2n^2$, valorile lui $-F$ sunt toți întregii de la
  $ n^4 + 4n^2 - n^4 + 2n^2 = 6n^2 $
  până la
  $ (n+1)^4 + 4(n+1)^2 - 1 - n^4 + 2n^2 = 4n^3 + 12n^2 + 12n + 4 = 4(n+1)^3. $
  Notăm $I_n = [6n^2, 4(n+1)^3]$. Numărul $m$ este rigid dacă și numai dacă aparține *exact unui* interval $I_n$. Primele sunt:
  $ I_0 = [0, 4], quad I_1 = [6, 32], quad I_2 = [24, 108], quad I_3 = [54, 256], quad I_4 = [96, 500], quad ... $

  *Pentru $m <= 53$* contează doar $I_0, I_1, I_2$ (celelalte încep de la cel puțin 54):
  - $0, ..., 4$ sunt doar în $I_0$: rigide;
  - $5$ nu este în niciun interval;
  - $6, ..., 23$ sunt doar în $I_1$: rigide;
  - $24, ..., 32$ sunt și în $I_1$, și în $I_2$;
  - $33, ..., 53$ sunt doar în $I_2$: rigide.

  *Pentru $m >= 54$* nu mai există numere rigide. Fie $n >= 3$ cu $6n^2 <= m < 6(n+1)^2$. Pentru $n >= 3$ avem $2n^2 >= (n+1)^2$ (căci $n sqrt(2) >= n + 1$), deci
  $ 4n^3 >= 12n^2 >= 6(n+1)^2 > m. $
  Așadar $m <= 4n^3$, deci $m in I_(n-1)$, și $m <= 4(n+1)^3$, deci $m in I_n$. Numărul $m$ este în două intervale.

  $ #rect[$m in {0, 1, ..., 4} union {6, 7, ..., 23} union {33, 34, ..., 53}$] $
]

// ============================================================================
// PROBLEMA 26312
// ============================================================================
#problem(26312, author: "Mihaela Berindeanu")[
  Fie $z_1, z_2, z_3 in CC$, diferite două câte două. Arătați că
  $ sum_"ciclic" 1/(abs(z_1 + z_2 - 2z_3)^2 + abs(z_1 + z_3 - 2z_2)^2) <= (abs(z_1-z_2)^2 + abs(z_2-z_3)^2 + abs(z_3-z_1)^2)/(6[abs(z_1-z_2) abs(z_2-z_3) abs(z_3-z_1)]^(4/3)). $
]

#proof[
  *Ideea:* identitatea paralelogramului transformă numitorii în $4x + y + z$, apoi inegalitatea mediilor cu 6 termeni.

  Notăm $x = abs(z_2 - z_3)^2$, $y = abs(z_3 - z_1)^2$, $z = abs(z_1 - z_2)^2$, toate pozitive.

  *Pasul 1.* Din $abs(u+v)^2 = 2abs(u)^2 + 2abs(v)^2 - abs(u-v)^2$, cu $u = z_1 - z_3$, $v = z_2 - z_3$:
  $ abs(z_1 + z_2 - 2z_3)^2 = 2y + 2x - z, quad "și analog" quad abs(z_1 + z_3 - 2z_2)^2 = 2z + 2x - y. $
  Suma lor este $4x + y + z$. Trebuie deci să arătăm că
  $ 1/(4x+y+z) + 1/(x+4y+z) + 1/(x+y+4z) <= (x+y+z)/(6 (x y z)^(2/3)). $

  *Pasul 2.* Fie $g = root(3, x y z)$. Din inegalitatea mediilor cu 6 termeni:
  $ 4x + y + z = x+x+x+x+y+z >= 6 root(6, x^4 y z) = 6 root(6, x^3 dot g^3) = 6 sqrt(x g). $
  Deci
  $ 1/(4x+y+z) <= 1/(6 sqrt(x g)) = sqrt(y z)/(6 sqrt(x y z dot g)) = sqrt(y z)/(6 g^2). $
  Adunând cu cele analoage și folosind $sqrt(x y) + sqrt(y z) + sqrt(z x) <= x + y + z$:
  $ sum_"ciclic" 1/(4x+y+z) <= (sqrt(x y) + sqrt(y z) + sqrt(z x))/(6g^2) <= (x+y+z)/(6g^2), $
  exact ce trebuia, fiindcă $g^2 = (x y z)^(2/3)$. Egalitate când $x = y = z$, adică triunghi echilateral.
]
