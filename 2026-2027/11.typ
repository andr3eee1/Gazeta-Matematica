#import "../lib/my-math.typ": *

#show: project.with(
  title: "Rezolvari gazeta matematica 11 pe 2026",
  author: "Andrei Pana",
  date: datetime.today().display()
)

// ============================================================================
// PROBLEMA 29510
// ============================================================================
#problem(29510, author: "Silviu Cristea")[
  Fie $n >= 3$, mulțimile finite $A_1, A_2, ..., A_n$ și numerele naturale $a_1 > a_2 > ... > a_n > 0$ astfel încât, pentru orice $k in {1, 2, ..., n}$ și orice mulțime $I subset.eq {1, 2, ..., n}$ de $k$ indici, avem $abs(inter.big_(i in I) A_i) = a_k$. Determinați, în funcție de $n$, cea mai mică valoare pe care o poate lua suma $a_1 + a_2 + ... + a_n$.
]

#proof[
  Cum $a_1 > a_2 > ... > a_n >= 1$ sunt numere naturale, avem $a_k >= a_(k+1) + 1$ pentru orice $k in {1, ..., n-1}$, de unde
  $ a_k >= a_n + (n-k) >= n - k + 1, quad forall k in {1, 2, ..., n}. $
  Prin adunare,
  $ a_1 + a_2 + ... + a_n >= n + (n-1) + ... + 1 = (n(n+1))/2. $

  Arătăm că valoarea se atinge. Fie $A_i = {0, 1, 2, ..., n} without {i}$, $i in {1, 2, ..., n}$. Pentru orice mulțime $I subset.eq {1, 2, ..., n}$ cu $k$ elemente,
  $ inter.big_(i in I) A_i = {0, 1, ..., n} without I, $
  care are $n + 1 - k$ elemente. Condițiile din enunț sunt verificate cu $a_k = n - k + 1$, iar suma este $(n(n+1))/2$.

  Prin urmare, valoarea minimă este $(n(n+1))/2$.
]

// ============================================================================
// PROBLEMA 29511
// ============================================================================
#problem(29511, author: "Dan Dumitrescu")[
  Fie numerele reale $a, b, c > 1$ cu $a b c = 8$. Demonstrați că
  $ log_a ((b^x + c^x)(b^(2-x) + c^(2-x))) &+ log_b ((c^x + a^x)(c^(2-x) + a^(2-x))) + \ &+ log_c ((a^x + b^x)(a^(2-x) + b^(2-x))) >= 12, $
  pentru orice $x in RR$ și stabiliți când are loc egalitatea.
]

#proof[
  Din inegalitatea Cauchy--Buniakowski--Schwarz și din inegalitatea mediilor,
  $ (b^x + c^x)(b^(2-x) + c^(2-x)) >= (b + c)^2 >= 4 b c = 32/a. $
  Cum $a > 1$, funcția $log_a$ este crescătoare, deci
  $ log_a ((b^x + c^x)(b^(2-x) + c^(2-x))) >= log_a 32/a = 5 log_a 2 - 1. $
  Adunând cu relațiile analoage, membrul stâng $S$ al inegalității din enunț verifică
  $ S >= 5(log_a 2 + log_b 2 + log_c 2) - 3. $
  Notăm $u = log_2 a$, $v = log_2 b$, $w = log_2 c$. Atunci $u, v, w > 0$ și $u + v + w = log_2 (a b c) = 3$, deci
  $ log_a 2 + log_b 2 + log_c 2 = 1/u + 1/v + 1/w >= 9/(u+v+w) = 3. $
  Rezultă $S >= 5 dot 3 - 3 = 12$.

  Dacă are loc egalitatea, atunci $u = v = w = 1$, deci $a = b = c = 2$. Reciproc, pentru $a = b = c = 2$, fiecare logaritm este egal cu $log_2 (2 dot 2^x dot 2 dot 2^(2-x)) = 4$, deci $S = 12$ pentru orice $x in RR$.

  Prin urmare, egalitatea are loc dacă și numai dacă $a = b = c = 2$, cu $x in RR$ arbitrar.
]

// ============================================================================
// PROBLEMA 29512
// ============================================================================
#problem(29512, author: "David-Andrei Zăbrăuțanu")[
  Determinați $x in RR$ pentru care $9^(2x) + 2^(x+3) + 3^x = 10^(x+1)$.
]

#proof[
  Împărțind prin $10^x > 0$, ecuația este echivalentă cu $f(x) = 10$, unde
  $ f : RR -> RR, quad f(x) = (81/10)^x + 8 dot (1/5)^x + (3/10)^x. $
  Funcțiile exponențiale cu baza diferită de 1 sunt strict convexe, deci $f$ este strict convexă, ca sumă de funcții strict convexe. Prin urmare, ecuația $f(x) = 10$ are cel mult două soluții.

  Cum $f(0) = 1 + 8 + 1 = 10$ și $f(1) = 81/10 + 16/10 + 3/10 = 10$, soluțiile sunt $x = 0$ și $x = 1$.
]

// ============================================================================
// PROBLEMA 29513
// ============================================================================
#problem(29513, author: "Andrei Marinca")[
  Se consideră șirul de numere complexe $(z_n)_(n>=0)$ dat de $z_0 = 1$, $z_1 in CC^*$ fixat și $z_(n+2) = z_(n+1) dot z_n$, pentru orice $n in NN$. Definim $P_n = z_1 z_2 dots.c z_n$, pentru orice $n >= 1$. Arătați că dacă există un $n$ pentru care $P_n$ este real, atunci există o infinitate de $n$ pentru care $P_n$ este real.
]

#proof[
  Fie $(F_n)$ șirul lui Fibonacci, $F_0 = 0$, $F_1 = 1$, $F_(n+2) = F_(n+1) + F_n$. Prin inducție, $z_n = z_1^(F_n)$ pentru orice $n in NN$. Cum $F_1 + F_2 + ... + F_n = F_(n+2) - 1$, rezultă
  $ P_n = z_1^(F_(n+2) - 1), quad forall n >= 1. $

  Fie $n_0 >= 1$ cu $P_(n_0) in RR$ și $N = F_(n_0+2) - 1 >= 1$. Deci $z_1^N in RR$.

  Arătăm că șirul $(F_n)$ este periodic modulo $N$. Perechile de resturi ale numerelor $(F_n, F_(n+1))$ modulo $N$ iau cel mult $N^2$ valori, deci există $i < j$ cu $F_i equiv F_j$ și $F_(i+1) equiv F_(j+1) (mod N)$. Alegem $i$ minim cu această proprietate. Dacă $i >= 1$, din $F_(i-1) = F_(i+1) - F_i$ și $F_(j-1) = F_(j+1) - F_j$ rezultă $F_(i-1) equiv F_(j-1) (mod N)$, ceea ce contrazice minimalitatea lui $i$. Deci $i = 0$ și, cu $T = j >= 1$, din relația de recurență obținem $F_(m+T) equiv F_m (mod N)$ pentru orice $m in NN$.

  În particular, $F_(k T+1) equiv F_1 = 1 (mod N)$ pentru orice $k in NN$. Pentru $k >= 2$, fie $n = k T - 1 >= 1$. Atunci $F_(n+2) - 1 = F_(k T+1) - 1 = N q$, cu $q in NN$, deci
  $ P_n = z_1^(N q) = (z_1^N)^q in RR. $
  Prin urmare, $P_(k T-1) in RR$ pentru orice $k >= 2$, adică există o infinitate de $n$ pentru care $P_n$ este real.
]

// ============================================================================
// PROBLEMA 29514
// ============================================================================
#problem(29514, author: "Cristi Săvescu")[
  Fie $A B C$ un triunghi ascuțitunghic și $O$ centrul cercului său circumscris. Notăm cu $D in (B C)$, $E in (C A)$ și $F in (A B)$ picioarele înălțimilor acestui triunghi. Arătați că, dacă $O$ este centrul de greutate al triunghiului $D E F$, atunci triunghiul $A B C$ este echilateral.
]

#proof[
  Alegem un reper cu originea în $O$ și raza cercului circumscris egală cu 1. Notăm cu litere mici afixele punctelor. Atunci $abs(a) = abs(b) = abs(c) = 1$, iar afixul piciorului înălțimii din $A$ este
  $ d = 1/2 (a + b + c - (b c)/a), $
  și analoagele. Notăm $s = a + b + c$ și $p = a b c$, cu $abs(p) = 1$.

  Din ipoteză, $d + e + f = 0$, adică
  $ 3s = (b c)/a + (c a)/b + (a b)/c = p (1/a^2 + 1/b^2 + 1/c^2) = p dot overline(a^2 + b^2 + c^2). quad (1) $
  Cum $a b + b c + c a = p (1/a + 1/b + 1/c) = p overline(s)$, avem
  $ a^2 + b^2 + c^2 = s^2 - 2p overline(s) => overline(a^2 + b^2 + c^2) = overline(s)^2 - 2 overline(p) s. $
  Înlocuind în (1) și folosind $p overline(p) = 1$, obținem $3s = p overline(s)^2 - 2s$, deci
  $ 5s = p overline(s)^2 => 5abs(s) = abs(s)^2. $
  Așadar $abs(s) = 0$ sau $abs(s) = 5$. Dar $abs(s) <= abs(a) + abs(b) + abs(c) = 3$, deci $s = 0$.

  Rezultă că centrul de greutate al triunghiului $A B C$, de afix $s/3 = 0$, coincide cu centrul cercului circumscris, deci triunghiul $A B C$ este echilateral.
]

// ============================================================================
// PROBLEMA 29515
// ============================================================================
#problem(29515, author: "Dan Dumitrescu")[
  Fie $n >= 2$ un număr natural și $t in [0, 2n]$ un număr real. Considerăm $z_1, z_2, ..., z_(2n) in CC$ care satisfac $abs(z_1) = abs(z_2) = dots.c = abs(z_(2n)) = 1$ și $abs(sum_(k=1)^(2n) z_k) = t$. Determinați, în funcție de $n$ și $t$, valoarea maximă a expresiei
  $ E = abs((sum_(k=1)^(2n) z_k)(sum_(k=1)^(2n) z_k^3) - (sum_(k=1)^(2n) z_k^2)^2). $
]

#proof[
  Dezvoltând și grupând termenii după perechile $i < j$, obținem
  $ (sum_(k=1)^(2n) z_k)(sum_(k=1)^(2n) z_k^3) - (sum_(k=1)^(2n) z_k^2)^2 &= sum_(i<j) (z_i z_j^3 + z_i^3 z_j - 2z_i^2 z_j^2) \ &= sum_(i<j) z_i z_j (z_i - z_j)^2. $
  Cum $abs(z_i z_j) = 1$, rezultă
  $ E <= sum_(i<j) abs(z_i - z_j)^2. $
  Dar $abs(z_i - z_j)^2 = 2 - (z_i overline(z_j) + overline(z_i) z_j)$ și
  $ t^2 = (sum_(k=1)^(2n) z_k)(sum_(k=1)^(2n) overline(z_k)) = 2n + sum_(i<j) (z_i overline(z_j) + overline(z_i) z_j), $
  deci
  $ sum_(i<j) abs(z_i - z_j)^2 = 2 dot (2n(2n-1))/2 - (t^2 - 2n) = 4n^2 - t^2. $
  Așadar $E <= 4n^2 - t^2$. Arătăm că valoarea se atinge. Cum $t/(2n) in [0,1]$, există $theta in [0, pi/2]$ cu $cos theta = t/(2n)$. Fie $z = cos theta + i sin theta$, $z_1 = ... = z_n = z$ și $z_(n+1) = ... = z_(2n) = overline(z)$. Atunci $abs(sum_(k=1)^(2n) z_k) = 2n cos theta = t$. În suma $sum_(i<j) z_i z_j (z_i - z_j)^2$ rămân doar cei $n^2$ termeni cu $z_i = z$ și $z_j = overline(z)$, fiecare egal cu $(z - overline(z))^2 = -4 sin^2 theta$, deci
  $ E = 4n^2 sin^2 theta = 4n^2 - 4n^2 cos^2 theta = 4n^2 - t^2. $

  Prin urmare, valoarea maximă a expresiei $E$ este $4n^2 - t^2$.
]

// ============================================================================
// PROBLEMA 29516
// ============================================================================
#problem(29516, author: "Vasile Pop")[
  Determinați funcțiile $f : (0, infinity) -> (0, infinity)$ cu proprietatea:
  $ min{x, f(y)} <= (f(x) + y)/2 <= max{x, f(y)}, "pentru orice" x, y in (0, infinity). $
]

#proof[
  Pentru $c >= 0$, funcția $f(x) = x + c$ verifică relația, deoarece $(f(x)+y)/2 = (x + c + y)/2 = (x + f(y))/2$. Arătăm că acestea sunt singurele soluții.

  Fie $f$ o soluție și $d(x) = f(x) - x$. Pentru $x = f(y)$, minimul și maximul sunt egale cu $f(y)$, deci $f(f(y)) + y = 2f(y)$, adică
  $ d(f(y)) = d(y), quad forall y > 0. $
  Prin inducție, șirul $y_0 = y$, $y_(k+1) = f(y_k)$ verifică
  $ y_k = y + k d(y), quad d(y_k) = d(y), quad forall k in NN. quad (1) $
  Cum $y_k > 0$ pentru orice $k in NN$, rezultă $d(y) >= 0$ pentru orice $y > 0$.

  Fie $x, y > 0$ cu $d(x) = a > b = d(y)$. Dacă $y - x > -a$, atunci $(f(x)+y)/2 = x + (y-x+a)/2 > x$, deci din ipoteză $(f(x)+y)/2 <= f(y)$, adică $x + a + y <= 2y + 2b$. Așadar
  $ y - x > -a => y - x >= a - 2b. quad (2) $

  *Pasul 1.* Arătăm că, în condițiile de mai sus, $y - x <= -a$ și $b = 0$.

  Presupunem că $y - x > -a$. Din (1), relația (2) se aplică și pentru $x_k = x + k a$ și $y_k = y + k b$. Fie
  $ u_k = y_k - x_k = (y - x) - k(a - b). $
  Cum $a - b > 0$, există un cel mai mic $k$ cu $u_k < a - 2b$. Din (2), $u_0 >= a - 2b$, deci $k >= 1$ și $u_(k-1) >= a - 2b$. Atunci
  $ u_k = u_(k-1) - (a - b) >= -b > -a, $
  iar din (2) rezultă $u_k >= a - 2b$, contradicție. Deci $y - x <= -a$.

  Dacă $b > 0$, atunci există $m in NN$ cu $y_m - x = y + m b - x > -a$. Cum $d(y_m) = b$, contrazicem cele demonstrate pentru perechea $(x, y_m)$. Deci $b = 0$.

  *Pasul 2.* Din Pasul 1, dacă $d(x) > d(y)$, atunci $d(y) = 0$, deci toate valorile nenule ale lui $d$ sunt egale cu un același număr $c > 0$. Presupunem că $d$ ia atât valoarea 0, cât și valoarea $c$. Fie $y, x > 0$ cu $d(y) = 0$ și $d(x) = c$. Din Pasul 1,
  $ y <= x - c. quad (3) $
  Împărțim intervalul $[y, x]$ prin punctele $y = t_0 < t_1 < ... < t_r = x$, cu $t_(j+1) - t_j < c$. Cum $d(t_0) = 0$ și $d(t_r) = c$, există $j$ cu $d(t_j) = 0$ și $d(t_(j+1)) = c$. Din (3), $t_(j+1) - t_j >= c$, contradicție.

  Deci $d$ este constantă. Prin urmare, soluțiile sunt $f(x) = x + c$, cu $c >= 0$.
]
