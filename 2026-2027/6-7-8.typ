#import "../lib/my-math.typ": *

#show: project.with(
  title: "Rezolvari gazeta matematica 6-7-8 pe 2026",
  author: "Andrei Pana",
  date: datetime.today().display()
)

// ============================================================================
// PROBLEMA 29421
// ============================================================================
#problem(29421, author: "Gheorghe Iurea")[
  Rezolvați în $RR$ ecuația $2^(x+1) + 2^(-x) = 3^(x^2+x+1)$.
]

#proof[
  Fie $f(x) = 2^(x+1) + 2^(-x)$ și $g(x) = 3^(x^2+x+1)$. Cum $f(-1-x) = 2^(-x) + 2^(x+1) = f(x)$ și $g(-1-x) = g(x)$, $x$ este soluție dacă și numai dacă $-1-x$ este soluție. Este suficient să determinăm soluțiile $x >= -1/2$.

  Pentru $x = 0$ avem $f(0) = 3 = g(0)$, deci $x = 0$ este soluție.

  Dacă $x > 0$, atunci $2^(-x) < 2^x$, deci
  $ f(x) < 3 dot 2^x < 3 dot 3^x < 3^(x^2+x+1) = g(x). $

  Dacă $-1/2 <= x < 0$, din inegalitatea mediilor,
  $ f(x) = 2^x + 2^x + 2^(-x) >= 3 root(3, 2^x) = 3 dot 2^(x/3). $
  Cum $x + 1 >= 1/2$ și $x < 0$, avem $x^2 + x = x(x+1) <= x/2$, deci $g(x) <= 3 dot 3^(x/2)$. Din $3^(1/2) > 2^(1/3)$ și $x < 0$ rezultă $3^(x/2) < 2^(x/3)$, deci $g(x) < f(x)$.

  Așadar, singura soluție $x >= -1/2$ este $x = 0$. Prin urmare, soluțiile ecuației sunt $x = 0$ și $x = -1$.
]

// ============================================================================
// PROBLEMA 29422
// ============================================================================
#problem(29422, author: "Filip Muntean")[
  Rezolvați în $RR$ ecuația $log_3 (10^x - 1) + log_5 (7^x - 2) = log_2 (5^x + 3)$.
]

#proof[
  Din condiția $7^x > 2$ rezultă $x > 0$.

  Dacă $a > b > 1$, funcția $x |-> a^x - b^x = b^x ((a/b)^x - 1)$ este strict crescătoare pe $(0, infinity)$, ca produs de funcții pozitive strict crescătoare. Pentru $x = 1$, funcțiile $10^x - 9^x$, $7^x - 5^x$ și $8^x - 5^x$ iau valorile 1, 2, respectiv 3.

  Dacă $x > 1$, atunci $10^x - 1 > 9^x$, $7^x - 2 > 5^x$ și $5^x + 3 < 8^x$, deci
  $ log_3 (10^x - 1) + log_5 (7^x - 2) > 2x + x = 3x > log_2 (5^x + 3). $

  Dacă $x < 1$ (și $x$ verifică condițiile de existență), toate inegalitățile de mai sus își schimbă sensul, deci
  $ log_3 (10^x - 1) + log_5 (7^x - 2) < 3x < log_2 (5^x + 3). $

  Pentru $x = 1$ obținem $2 + 1 = 3$, adevărat. Deci soluția unică este $x = 1$.
]

// ============================================================================
// PROBLEMA 29423
// ============================================================================
#problem(29423, author: "Florin Rotaru")[
  Arătați că în orice triunghi ascuțitunghic $A B C$ are loc relația
  $ 1/("tg" A + "ctg" A) dot 1/("tg" B + "ctg" B) dot 1/("tg" C + "ctg" C) <= p/(32R). $
]

#proof[
  Avem $"tg" A + "ctg" A = 1/(sin A cos A)$ și, din teorema sinusurilor, $p/R = sin A + sin B + sin C$. Inegalitatea devine
  $ sin A sin B sin C dot cos A cos B cos C <= (sin A + sin B + sin C)/32. quad (1) $

  Folosim identitățile
  $ sin A + sin B + sin C &= 4 cos A/2 cos B/2 cos C/2, \ sin A sin B sin C &= 8 sin A/2 sin B/2 sin C/2 dot cos A/2 cos B/2 cos C/2. $
  Împărțind (1) prin $8 cos A/2 cos B/2 cos C/2 > 0$, rămâne de arătat că
  $ sin A/2 sin B/2 sin C/2 dot cos A cos B cos C <= 1/64. $

  Cum triunghiul este ascuțitunghic, $cos A > 0$ și
  $ cos A cos B cos C = cos A dot (cos(B-C) - cos A)/2 <= (cos A (1 - cos A))/2 <= 1/8. $
  Analog,
  $ sin A/2 sin B/2 sin C/2 = sin A/2 dot (cos (B-C)/2 - sin A/2)/2 <= (sin A/2 (1 - sin A/2))/2 <= 1/8. $
  Înmulțind cele două inegalități, cu toți factorii pozitivi, obținem concluzia.
]

// ============================================================================
// PROBLEMA 29424
// ============================================================================
#problem(29424, author: "Dan Dumitrescu")[
  Fie $A, B, C$ trei mulțimi finite, două câte două disjuncte, fiecare având câte $n >= 1$ elemente. Fiecare element al mulțimii $A union B union C$ este colorat cu una dintre culorile roșu, galben și albastru. Pentru fiecare colorare $f$, notăm cu $N(f)$ numărul tripletelor $(a, b, c)$, unde $a in A$, $b in B$ și $c in C$, astfel încât elementele $a, b, c$ să aibă culori diferite două câte două. Calculați suma $sum N(f)$, unde suma se face după toate colorările mulțimii $A union B union C$.
]

#proof[
  Suma cerută este numărul perechilor $(f, (a,b,c))$, unde $f$ este o colorare, iar $(a,b,c) in A times B times C$ are elementele colorate de $f$ diferit două câte două. Numărăm aceste perechi fixând întâi tripletul.

  Tripletul $(a,b,c)$ se alege în $n^3$ moduri. Pentru un triplet fixat, elementele $a, b, c$ sunt distincte, deci pot fi colorate cu cele 3 culori, diferit două câte două, în $3! = 6$ moduri, iar celelalte $3n - 3$ elemente se colorează arbitrar, în $3^(3n-3)$ moduri.

  Prin urmare,
  $ sum N(f) = n^3 dot 6 dot 3^(3n-3) = 2 n^3 dot 3^(3n-2). $
]

// ============================================================================
// PROBLEMA 29425
// ============================================================================
#problem(29425, author: "Dario Andrei Muntean")[
  Considerăm un poligon convex $A_1 A_2 ... A_n$ cu $n >= 4$ laturi, înscris într-un cerc de centru $O$ și rază 1. Pentru fiecare vârf $A_i$ al acestuia, notăm cu $a_i$ distanța de la $A_i$ la centrul de greutate al poligonului format de celelalte $n-1$ vârfuri. Dacă $a_1 + a_2 + ... + a_n = n^2/(n-1)$, arătați că $O$ este centrul de greutate al lui $A_1 A_2 ... A_n$.
]

#proof[
  Alegem un reper cu originea în $O$. Fie $z_i$ afixul lui $A_i$, cu $abs(z_i) = 1$, și $s = z_1 + z_2 + ... + z_n$. Centrul de greutate al celorlalte $n-1$ vârfuri are afixul $(s - z_i)/(n-1)$, deci
  $ a_i = abs(z_i - (s - z_i)/(n-1)) = abs(n z_i - s)/(n-1). $
  Ipoteza devine $sum_(i=1)^n abs(n z_i - s) = n^2$.

  Avem
  $ sum_(i=1)^n abs(n z_i - s)^2 &= sum_(i=1)^n (n^2 abs(z_i)^2 - n(z_i overline(s) + overline(z_i) s) + abs(s)^2) \ &= n^3 - 2n abs(s)^2 + n abs(s)^2 = n^3 - n abs(s)^2. $
  Din inegalitatea Cauchy--Buniakowski--Schwarz,
  $ n^4 = (sum_(i=1)^n abs(n z_i - s))^2 <= n sum_(i=1)^n abs(n z_i - s)^2 = n^4 - n^2 abs(s)^2, $
  deci $abs(s)^2 <= 0$, adică $s = 0$. Centrul de greutate al poligonului $A_1 A_2 ... A_n$ are afixul $s/n = 0$, deci coincide cu $O$.
]

// ============================================================================
// PROBLEMA 29426
// ============================================================================
#problem(29426, author: "Florin Stănescu")[
  Determinați perechile de numere complexe $z_1, z_2 in CC without {1}$ cu $abs(z_1) = abs(z_2) = 1$, pentru care $abs(1/(z_1 - 1) + 1/(z_2 - 1)) = 1$.
]

#proof[
  Fie $z in CC without {1}$ cu $abs(z) = 1$ și $w = 1/(z-1)$. Cum $overline(z) = 1/z$,
  $ w + overline(w) = 1/(z-1) + 1/(1/z - 1) = 1/(z-1) - z/(z-1) = -1, $
  deci $"Re" w = -1/2$.

  Fie $w_k = 1/(z_k - 1)$, $k in {1, 2}$. Atunci $"Re"(w_1 + w_2) = -1$, deci
  $ abs(w_1 + w_2)^2 = 1 + ("Im" w_1 + "Im" w_2)^2. $
  Condiția din enunț este echivalentă cu $"Im" w_2 = -"Im" w_1$. Cum $"Re" w_1 = "Re" w_2$, aceasta este echivalentă cu $w_2 = overline(w_1)$, adică $z_2 = overline(z_1)$.

  Prin urmare, perechile căutate sunt $(z, overline(z))$, cu $abs(z) = 1$ și $z != 1$.
]

// ============================================================================
// PROBLEMA 29427
// ============================================================================
#problem(29427, author: "Emil Vasile")[
  Spunem că un triunghi $A B C$ are proprietatea $cal(P)$ dacă unghiurile sale verifică $floor("tg" A) = floor("tg" B) = floor("tg" C) - 1$. Arătați că:\
  a) există triunghiuri cu proprietatea $cal(P)$.\
  b) în orice triunghi $A B C$ cu proprietatea $cal(P)$ are loc $floor("tg" A + "tg" B + "tg" C) = 5$.
]

#proof[
  a) Fie $A = B = "arctg" 3/2$ și $C = pi - 2A$. Cum $"tg" A > 1$, avem $A in (pi/4, pi/2)$, deci $C in (0, pi/2)$ și triunghiul există. Avem
  $ "tg" C = -"tg" 2A = (2 dot 3/2)/((3/2)^2 - 1) = 12/5. $
  Deci $floor("tg" A) = floor("tg" B) = 1$ și $floor("tg" C) = 2$, adică triunghiul are proprietatea $cal(P)$.

  b) Fie $x = "tg" A$, $y = "tg" B$, $z = "tg" C$ și $k = floor(x) = floor(y) = floor(z) - 1$.

  Dacă $k <= -1$, atunci $x, y < 0$, deci $A$ și $B$ sunt ambele obtuze, fals. Dacă $k = 0$, atunci $x, y in [0, 1)$ și $z >= 1$, deci $A, B < pi/4$, de unde $C > pi/2$ și $z < 0$, fals. Dacă $k >= 2$, atunci $x, y, z >= 2 > sqrt(3)$, deci toate unghiurile sunt mai mari decât $pi/3$, fals. Așadar $k = 1$, adică
  $ x, y in [1, 2), quad z in [2, 3). $

  Fie $S = x + y + z$. Din $A + B + C = pi$ rezultă $S = x y z$.

  Din inegalitatea mediilor, $S >= 3 root(3, x y z) = 3 root(3, S)$, deci $S^2 >= 27$ și $S > 5$.

  Fie $u = x + y in [2, 4)$. Dacă $u <= 3$, atunci $S = u + z < 6$. Dacă $u > 3$, din $(x-1)(y-1) >= 0$ rezultă $x y >= u - 1$, deci
  $ u + z = x y z >= (u-1) z => z <= u/(u-2) => S <= u + u/(u-2). $
  Cum
  $ u + u/(u-2) - 6 = (u^2 - 7u + 12)/(u-2) = ((u-3)(u-4))/(u-2) < 0, $
  obținem $S < 6$.

  Prin urmare, $5 < S < 6$, deci $floor("tg" A + "tg" B + "tg" C) = 5$.
]

// ============================================================================
// PROBLEMA 29428
// ============================================================================
#problem(29428, author: "Ioan Băetu")[
  Fie $q in QQ_+$. Determinați numerele naturale $n >= 2$ pentru care există $z in CC$ astfel încât $z^n = (q - z q)^n = -1$.
]

#proof[
  Fie $n >= 2$ și $z$ cu proprietatea din enunț. Atunci $q != 0$, $abs(z) = 1$ și $q abs(1 - z) = 1$. Notăm $r = z + overline(z) = z + 1/z in RR$. Avem
  $ 1/q^2 = abs(1-z)^2 = 2 - r, quad (1) $
  deci $r in QQ$.

  Arătăm că $r in ZZ$. Fie $E_m = z^m + 1/z^m$. Din $E_0 = 2$, $E_1 = r$ și $E_(m+1) = r E_m - E_(m-1)$ rezultă prin inducție că, pentru $m >= 1$, $E_m = P_m (r)$, unde $P_m$ este un polinom monic de grad $m$ cu coeficienți întregi. Cum $z^n = -1$, avem $P_n (r) = E_n = -2$, deci $r$ este rădăcină rațională a polinomului monic cu coeficienți întregi $P_n + 2$, adică $r in ZZ$.

  Cum $abs(r) <= 2$ și $2 - r > 0$, avem $2 - r in {1, 2, 3, 4}$. Din (1), $2 - r$ este pătratul unui număr rațional, deci $2 - r in {1, 4}$.

  Dacă $2 - r = 4$, atunci $q = 1/2$ și $r = -2$, deci $z = -1$ și $(q - z q)^n = 1^n = 1 != -1$, fals.

  Dacă $2 - r = 1$, atunci $q = 1$ și $r = 1$, deci $z^2 - z + 1 = 0$, adică $z = cos pi/3 plus.minus i sin pi/3$. Atunci $1 - z = overline(z)$, deci condiția din enunț revine la $z^n = -1$ (a doua egalitate se obține prin conjugare). Aceasta este echivalentă cu
  $ (n pi)/3 = pi + 2 k pi, k in ZZ <=> n = 6k + 3, k in ZZ. $

  Prin urmare, pentru $q = 1$ numerele căutate sunt $n = 6k + 3$, $k in NN$, iar pentru $q != 1$ nu există astfel de numere.
]

// ============================================================================
// PROBLEMA 29429
// ============================================================================
#problem(29429, author: "Silviu Cristea")[
  Fie $n >= 2$ și $N$ numărul funcțiilor bijective $f : {1, 2, ..., n} -> {1, 2, ..., n}$ cu proprietatea că $p$ divide pe $f(m)$ dacă și numai dacă $p$ divide pe $m$, pentru orice număr prim $p$ și orice $m in {1, 2, ..., n}$.\
  Arătați că există $k, a_1, a_2, ..., a_k in NN^*$ astfel încât $n = a_1 + a_2 + ... + a_k$ și $N = a_1 ! dot a_2 ! dot ... dot a_k !$.
]

#proof[
  Pentru $m in {1, 2, ..., n}$, fie $D(m)$ mulțimea divizorilor primi ai lui $m$. Relația $m tilde m' <=> D(m) = D(m')$ este o relație de echivalență pe ${1, 2, ..., n}$. Fie $M_1, M_2, ..., M_k$ clasele de echivalență și $a_i = abs(M_i) in NN^*$. Cum clasele formează o partiție a mulțimii ${1, 2, ..., n}$, avem $n = a_1 + a_2 + ... + a_k$.

  O funcție bijectivă $f$ are proprietatea din enunț dacă și numai dacă $D(f(m)) = D(m)$ pentru orice $m$, adică $f(M_i) subset.eq M_i$ pentru orice $i in {1, 2, ..., k}$. Cum $f$ este injectivă și $M_i$ este finită, aceasta înseamnă că restricția lui $f$ la $M_i$ este o bijecție a lui $M_i$.

  Reciproc, orice alegere a câte unei bijecții pe fiecare mulțime $M_i$ definește o unică funcție $f$ cu proprietatea cerută. Cum pe $M_i$ există $a_i !$ bijecții, rezultă $N = a_1 ! dot a_2 ! dot ... dot a_k !$.
]

// ============================================================================
// PROBLEMA 29430
// ============================================================================
#problem(29430, author: "Mihail Bălună")[
  Determinați $n >= 3$ cu proprietatea că există o funcție bijectivă $f : {1, 2, ..., n} -> {1, 2, ..., n}$ pentru care $k$ divide $f(1) + f(2) + ... + f(k)$, pentru orice $k in {1, 2, ..., n}$.
]

#proof[
  Fie $n >= 3$ cu proprietatea din enunț și $S_k = f(1) + f(2) + ... + f(k)$. Cum $f$ este bijectivă, $S_n = (n(n+1))/2$. Din $n | S_n$ rezultă $(n+1)/2 in ZZ$, deci $n = 2m + 1$, cu $m in NN^*$, și $S_n = (2m+1)(m+1)$.

  Pentru $k = n - 1 = 2m$ avem $2m | S_n - f(n)$. Cum $S_n = 2m(m+1) + (m+1)$, rezultă $f(n) equiv m + 1 (mod 2m)$. Dar $1 <= f(n) <= 2m+1$, iar $(m+1) - 2m <= 0$ și $(m+1) + 2m > 2m + 1$, deci $f(n) = m + 1$.

  Pentru $k = n - 2 = 2m - 1$ avem $2m - 1 | S_(n-1) - f(n-1)$, unde
  $ S_(n-1) = 2m(m+1) = (2m-1)(m+1) + (m+1), $
  deci $f(n-1) equiv m + 1 (mod 2m-1)$. Cum $f(n-1) != f(n) = m+1$, rezultă
  $ f(n-1) >= m + 1 + (2m-1) = 3m " sau " f(n-1) <= m + 1 - (2m-1) = 2 - m. $
  În primul caz, $3m <= 2m + 1$, iar în al doilea, $2 - m >= 1$. În ambele cazuri $m = 1$, deci $n = 3$.

  Pentru $n = 3$, funcția $f(1) = 1$, $f(2) = 3$, $f(3) = 2$ verifică: $1 | 1$, $2 | 4$, $3 | 6$.

  Prin urmare, $n = 3$.
]

// ============================================================================
// PROBLEMA 29431
// ============================================================================
#problem(29431, author: "Vasile Pop")[
  Fie $f : RR -> RR$ o funcție oarecare. Considerăm mulțimile $A = {(x,y) in RR^2 | f(x + f(y)) = -x + y}$ și $A' = {(x,y) in RR^2 | (y,x) in A}$.\
  Dacă $A union A' = RR^2$, arătați că $A = RR^2$.
]

#proof[
  Pentru orice $x in RR$ avem $(x,x) in A union A'$, deci $(x,x) in A$, adică
  $ f(x + f(x)) = 0, quad forall x in RR. quad (1) $

  Arătăm că $f$ are un singur zerou. Din (1), $f$ are cel puțin un zerou. Fie $a, b in RR$ cu $f(a) = f(b) = 0$. Dacă $(a,b) in A$, atunci $f(a + f(b)) = b - a$, adică $0 = f(a) = b - a$. Dacă $(a,b) in A'$, atunci $(b,a) in A$ și analog $0 = f(b) = a - b$. În ambele cazuri $a = b$.

  Fie $c$ unicul zerou al lui $f$. Din (1), $x + f(x) = c$, deci $f(x) = c - x$ pentru orice $x in RR$. Atunci, pentru orice $x, y in RR$,
  $ f(x + f(y)) = c - x - (c - y) = -x + y, $
  adică $(x,y) in A$. Prin urmare, $A = RR^2$.
]

// ============================================================================
// PROBLEMA 29432
// ============================================================================
#problem(29432, author: "George Stoica")[
  a) Fie $m, n in NN, m, n >= 2$. Arătați că $n^(m+1)$ divide $(n+1)^(n^m) - 1$.\
  b) Fie șirul $(a_n)_(n>=2)$ definit prin $a_2 = 4$ și $a_(n+1) = (n+1)^(a_n\/n)$, pentru orice $n >= 2$. Arătați că $a_n (1 - 1/a_2)(1 - 1/a_3) ... (1 - 1/a_n)$ este număr natural, pentru orice $n >= 2$.
]

#proof[
  a) Fixăm $n >= 2$ și arătăm prin inducție după $m$ că $n^(m+1) | (n+1)^(n^m) - 1$ pentru orice $m in NN$. Pentru $m = 0$ avem $n | n$, adevărat.

  Presupunem relația adevărată pentru $m$ și notăm $u = (n+1)^(n^m)$. Atunci
  $ (n+1)^(n^(m+1)) - 1 = u^n - 1 = (u - 1)(u^(n-1) + u^(n-2) + ... + 1). $
  Din ipoteza de inducție, $n^(m+1) | u - 1$. În particular $u equiv 1 (mod n)$, deci al doilea factor este congruent cu $n equiv 0 (mod n)$. Rezultă $n^(m+2) | (n+1)^(n^(m+1)) - 1$.

  b) Arătăm prin inducție că $a_n = n^(e_n)$, cu $e_n in NN$, $e_n >= 2$. Pentru $n = 2$, $a_2 = 2^2$. Dacă $a_n = n^(e_n)$ cu $e_n >= 2$, atunci $a_(n+1) = (n+1)^(e_(n+1))$, unde $e_(n+1) = a_n/n = n^(e_n - 1) >= n >= 2$.

  Din a) cu $m = e_n - 1$, $n^(e_n)$ divide $(n+1)^(n^(e_n - 1)) - 1$, adică
  $ a_n | a_(n+1) - 1, quad forall n >= 2. quad (1) $

  Fie $b_n = a_n (1 - 1/a_2)(1 - 1/a_3) ... (1 - 1/a_n)$. Avem $b_2 = 3 in NN$ și
  $ b_(n+1) = b_n dot a_(n+1)/a_n dot (1 - 1/a_(n+1)) = b_n dot (a_(n+1) - 1)/a_n. $
  Din (1), prin inducție, $b_n in NN$ pentru orice $n >= 2$.
]

// ============================================================================
// PROBLEMA 29433
// ============================================================================
#problem(29433, author: "Alexandru Ciobotea")[
  Fie $n$ un număr natural nenul par. Aflați numerele $z in CC without RR$ pentru care există numerele reale nenule $a_0, a_1, ..., a_n$ și o funcție bijectivă $f : {0, 1, ..., n} -> {0, 1, ..., n}$ pentru care $a_k + a_(k+1) z + a_(k+2) z^2 + dots.c + a_(k+n) z^n = a_(f(k))$ (unde $a_(n+1+k) = a_k$), pentru orice $0 <= k <= n$.
]

#proof[
  Fie $z$ cu proprietatea din enunț. Considerăm indicii modulo $n+1$ și notăm $S_k = a_k + a_(k+1) z + ... + a_(k+n) z^n = a_(f(k)) in RR^*$. Cum $a_(k+n+1) = a_k$,
  $ S_k - z S_(k+1) = a_k - a_(k+n+1) z^(n+1) = a_k (1 - z^(n+1)), quad forall k. quad (1) $

  Egalând părțile imaginare în (1) obținem $S_(k+1) "Im" z = a_k "Im" z^(n+1)$. Cum $"Im" z != 0$, notând $lambda = ("Im" z^(n+1))/("Im" z) in RR$ avem
  $ S_(k+1) = lambda a_k, quad forall k, quad (2) $
  iar $lambda != 0$, deoarece $S_(k+1) != 0$.

  Egalând părțile reale în (1) și folosind (2), $lambda a_(k-1) - lambda a_k "Re" z = a_k (1 - "Re" z^(n+1))$, deci
  $ lambda a_(k-1) = mu a_k, quad forall k, quad "unde" mu = 1 - "Re" z^(n+1) + lambda "Re" z in RR. $
  Cum $lambda a_(k-1) != 0$, avem $mu != 0$, deci $a_k = rho a_(k-1)$ pentru orice $k$, cu $rho = lambda/mu in RR^*$. Aplicând relația de $n+1$ ori, $a_k = rho^(n+1) a_k$, deci $rho^(n+1) = 1$. Cum $n + 1$ este impar și $rho in RR$, rezultă $rho = 1$. Așadar $a_0 = a_1 = ... = a_n = a != 0$.

  Relația din enunț devine $a(1 + z + ... + z^n) = a$, adică
  $ z + z^2 + ... + z^n = 0 <=> z dot (z^n - 1)/(z - 1) = 0 <=> z^n = 1, $
  deoarece $z in.not {0, 1}$.

  Reciproc, dacă $z in CC without RR$ și $z^n = 1$, atunci $a_0 = a_1 = ... = a_n = 1$ și orice funcție bijectivă $f$ verifică relația.

  Prin urmare, numerele căutate sunt rădăcinile nereale de ordinul $n$ ale unității:
  $ z = cos (2 k pi)/n + i sin (2 k pi)/n, quad k in {1, 2, ..., n-1} without {n/2}. $
  Pentru $n = 2$ nu există astfel de numere.
]

// ============================================================================
// PROBLEMA 29434
// ============================================================================
#problem(29434, author: "Cristi Săvescu")[
  Fie $cal(D)$ o mulțime de $n >= 4$ drepte din plan, oricare două neparalele și oricare trei neconcurente, care taie planul într-o mulțime $cal(R)$ de regiuni disjuncte. Numim o astfel de regiune _cameră_ dacă este mărginită (un poligon convex) și numim o cameră _expusă_ dacă are în comun cel puțin o latură cu una dintre regiunile infinite din $cal(R)$. Pentru a proteja camerele, plasăm câte un soldat în fiecare cameră cu cel puțin patru laturi și, în plus, câte un soldat în fiecare cameră expusă (de exemplu, o cameră expusă cu trei laturi are un soldat, o cameră expusă cu cinci laturi are doi soldați, iar o cameră neexpusă cu trei laturi nu are soldați). Determinați numărul de soldați necesari pentru a proteja orice astfel de configurație.
]

#proof[
  Numărul cerut este cel mai mare număr de soldați folosiți într-o configurație de $n$ drepte. Arătăm că acesta este $((n-3)(n+4))/2$.

  *Notații.* Numim _noduri_ punctele de intersecție a dreptelor. Se știe că sunt $((n-1)(n-2))/2$ camere și $2n$ regiuni infinite. Frontiera unei regiuni infinite $R$ este formată din două semidrepte și din $m(R) >= 0$ segmente, deci are $m(R) + 1$ noduri. Dacă $m(R) = 0$, atunci $R$ este interiorul unui unghi și o numim _colț_. Fie $t$ numărul camerelor triunghiulare, $e$ numărul camerelor expuse și
  $ g(R) = cases(m(R)\, &"dacă" m(R) >= 1, -1\, &"dacă" m(R) = 0), quad F = sum_(R "infinită") g(R) - t. $
  Numărul soldaților este $s = ((n-1)(n-2))/2 - t + e$.

  *Pasul 1. Pentru $n >= 4$, $e <= sum g(R)$.* Fie $b = sum m(R)$ și $c$ numărul colțurilor, deci $sum g(R) = b - c$. Fie un colț cu vârful $V = d inter d'$. Nicio altă dreaptă nu intersectează acest unghi, deci fiecare dintre celelalte drepte taie $d$ și $d'$ pe semidreptele opuse. Rezultă că regiunea $Q$ din unghiul opus la vârf, cu vârful $V$, este mărginită, iar ambele laturi ale sale din $V$ separă $Q$ de regiuni infinite (cele care conțin pe frontieră semidreptele colțului).

  Fie $Q$ o cameră expusă care are $r$ vârfuri ce sunt vârfuri de colțuri. Laturile lui $Q$ care pleacă din aceste vârfuri o separă de regiuni infinite. Dacă $1 <= r$ și $r$ este mai mic decât numărul de vârfuri ale lui $Q$, acestea sunt cel puțin $r + 1$ laturi. Dacă toate vârfurile lui $Q$ ar fi vârfuri de colțuri, o dreaptă suport a unei laturi a lui $Q$ ar conține doar două noduri, deci $n = 3$, fals. Așadar, $Q$ are cel puțin $r + 1$ laturi comune cu regiuni infinite (evident și pentru $r = 0$). Adunând după toate camerele expuse, $b >= c + e$.

  *Pasul 2. Pentru $n >= 3$, $F <= 2n - 7$.* Demonstrăm prin inducție. Pentru $n = 3$ avem trei colțuri, trei regiuni infinite cu $m(R) = 1$ și $t = 1$, deci $F = -3 + 3 - 1 = -1$.

  Fie $n >= 4$ și $cal(D)$ o configurație de $n$ drepte. Fie $ell in cal(D)$ și $cal(D)' = cal(D) without {ell}$. Urmărim cum se modifică $F$ când adăugăm $ell$ la $cal(D)'$. Se modifică doar regiunile lui $cal(D)'$ tăiate de $ell$.
  - Un triunghi tăiat de $ell$ se împarte într-un triunghi și un patrulater, iar tăierea celorlalte camere nu micșorează $t$. Deci $F$ nu crește.
  - Fie $R$ una dintre cele două regiuni care conțin câte o semidreaptă a lui $ell$. Ea se împarte în două regiuni infinite. Dacă $ell$ intră în $R$ printr-un segment al frontierei, acestea au în total $m(R) + 1$ segmente și niciuna nu este colț, deci $F$ crește cu 1. Dacă $ell$ intră printr-o semidreaptă, una este colț, iar cealaltă are $m(R) + 1$ segmente, deci $F$ crește cu $m(R) - g(R) <= 1$.
  - Fie $R$ o regiune infinită din care $ell$ taie un segment. Ea se împarte într-o cameră, care conține $k >= 1$ dintre nodurile de pe frontiera lui $R$, și o regiune infinită cu $m(R) - (k-1) + 1 = m(R) + 2 - k >= 1$ segmente. Dacă $k >= 2$, atunci $m(R) >= 1$ și $F$ nu crește. Dacă $k = 1$, camera este un triunghi, deci $F$ crește cu $m(R) + 1 - g(R) - 1$, adică cu 0 dacă $m(R) >= 1$ și cu 1 dacă $R$ este colț.
  Notând cu $w(ell)$ numărul colțurilor lui $cal(D)'$ din care $ell$ taie un segment, obținem
  $ F(cal(D)) - F(cal(D)') <= 2 + w(ell). quad (1) $

  Numim _specială_ o regiune infinită $R$ a lui $cal(D)$ obținută astfel, adică provenită dintr-un colț din care o dreaptă $ell$ taie un segment. Atunci $m(R) = 1$, unicul segment al lui $R$ este $[X Y] subset ell$, iar de cealaltă parte a lui se află camera triunghiulară $X Y V$, unde $V$ este vârful colțului. Fiecare regiune specială determină dreapta $ell$, deci $sum_(ell in cal(D)) w(ell) = w$, unde $w$ este numărul regiunilor speciale.

  _Două regiuni infinite vecine (cu o semidreaptă comună) nu pot fi ambele speciale._ Fie $R$ specială, cu notațiile de mai sus, și $U$ vecina ei prin semidreapta cu originea $X$, inclusă în $X V$. Dacă $U$ ar fi specială, unicul ei segment ar fi $[X X'] subset ell$, cu $X$ între $X'$ și $Y$, iar de cealaltă parte a lui s-ar afla un triunghi cu o latură pe $X V$. Această latură este $[X V]$, deci a treia latură este pe cealaltă dreaptă care trece prin $V$, adică $V Y$. Rezultă $X' = V Y inter ell = Y$, fals.

  Cele $2n$ regiuni infinite sunt așezate circular, deci $w <= n$, cu egalitate doar dacă regiunile speciale alternează cu cele nespeciale.

  _Egalitatea nu are loc._ Fie $V$ un vârf al înfășurătorii convexe a mulțimii nodurilor și $d, d'$ dreptele care trec prin $V$. Pe fiecare dintre ele, celelalte noduri sunt de aceeași parte a lui $V$, deci $V$ este vârful unui colț $W$. Dacă $w = n$, cum $W$ nu este specială, ambele vecine ale lui $W$ sunt speciale. Segmentele lor sunt laturile din $V$ ale camerei $Q$ din unghiul opus la vârf, deci $Q$ este un triunghi $V Y Z$, cu $Y in d$, $Z in d'$, iar a doua semidreaptă de pe frontiera fiecărei vecine pleacă din $Y$, respectiv $Z$, și este inclusă în dreapta $Y Z$. Deci pe dreapta $Y Z$ nu există alte noduri în afară de $Y$ și $Z$, adică $n = 3$, fals.

  Așadar $w <= n - 1$. Deci există $ell in cal(D)$ cu $w(ell) = 0$, iar din (1) și din ipoteza de inducție
  $ F(cal(D)) <= F(cal(D)') + 2 <= 2(n-1) - 7 + 2 = 2n - 7. $

  *Pasul 3.* Din pașii 1 și 2, pentru orice configurație cu $n >= 4$ drepte,
  $ s = ((n-1)(n-2))/2 - t + e &<= ((n-1)(n-2))/2 + F \ &<= ((n-1)(n-2))/2 + 2n - 7 = ((n-3)(n+4))/2. $

  *Pasul 4. Valoarea se atinge.* Fie dreptele $d_i : y = 2 i x - i^2$, $i in {1, 2, ..., n}$. Avem $d_i inter d_j = {P_(i j)}$, cu $P_(i j) = ((i+j)/2, i j)$. Pe $d_i$, nodurile $P_(i j)$ sunt așezate în ordinea crescătoare a lui $j$, deci oricare trei drepte sunt neconcurente.

  Pentru $1 <= i$, $i + 2 <= j <= n$, fie $C_(i j)$ poligonul cu vârfurile $P_(i,j-1), P_(i,j), P_(i+1,j), P_(i+1,j-1)$, care pentru $j = i + 2$ este triunghiul $P_(i,i+1) P_(i,i+2) P_(i+1,i+2)$. Laturile sale sunt segmente între noduri consecutive de pe $d_i, d_j, d_(i+1), d_(j-1)$. Pentru $j >= i+3$, laturile opuse se intersectează, prin prelungire, în $P_(i,i+1)$ și $P_(j-1,j)$, exterioare laturilor, deci patrulaterul este convex. Nicio dreaptă nu intră în interiorul lui $C_(i j)$, căci ar tăia o latură într-un nod interior ei. Deci $C_(i j)$ sunt camere. Ele sunt în număr de $((n-1)(n-2))/2$, deci sunt toate camerele.

  Triunghiurile sunt camerele $C_(i,i+2)$, deci $t = n - 2$. Segmentul $[P_(i,j-1) P_(i,j)]$ de pe $d_i$, cu $j >= i + 2$, este latură doar pentru camerele $C_(i j)$ și, dacă $i >= 2$, $C_(i-1,j)$. Segmentul $[P_(i,j) P_(i+1,j)]$ de pe $d_j$, cu $j >= i+2$, este latură doar pentru $C_(i j)$ și, dacă $j <= n-1$, $C_(i,j+1)$. Segmentul $[P_(i,i+1) P_(i+1,i+2)]$ de pe $d_(i+1)$ este latură doar pentru $C_(i,i+2)$. Deci $C_(i j)$ este expusă dacă și numai dacă $i = 1$, $j = n$ sau $j = i + 2$. Fiecare condiție este îndeplinită de $n - 2$ camere, iar camerele $C_(1 n)$, $C_(1 3)$, $C_(n-2,n)$, distincte pentru $n >= 4$, îndeplinesc exact câte două. Rezultă $e = 3(n-2) - 3 = 3n - 9$ și
  $ s = ((n-1)(n-2))/2 - (n-2) + (3n-9) = ((n-3)(n+4))/2. $

  Prin urmare, numărul de soldați necesari este $((n-3)(n+4))/2$.
]
