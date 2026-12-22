#import "../lib/my-math.typ": *

#show: project.with(
  title: "Rezolvari gazeta matematica 9 pe 2026",
  author: "Andrei Pana",
  date: datetime.today().display()
)

// ============================================================================
// PROBLEMA 29462
// ============================================================================
#problem(29462, author: "Traian Tămâian")[
  Determinați șirul de numere reale $(a_n)_(n>=1)$ pentru care $a_1 = 10$ și $sqrt(n) dot lg(a_(n+1)) = sqrt(n+1) dot lg(a_n) + sqrt(n^2 + n)$, pentru orice $n >= 1$.
]

#proof[
  Împărțind relația din enunț prin $sqrt(n(n+1)) > 0$, obținem
  $ (lg a_(n+1))/sqrt(n+1) = (lg a_n)/sqrt(n) + 1, quad forall n >= 1. $
  Deci șirul $b_n = (lg a_n)/sqrt(n)$ este o progresie aritmetică cu rația 1 și $b_1 = lg 10 = 1$. Rezultă $b_n = n$, adică $lg a_n = n sqrt(n)$.

  Prin urmare, $a_n = 10^(n sqrt(n))$ pentru orice $n >= 1$, șir care verifică relația din enunț.
]

// ============================================================================
// PROBLEMA 29463
// ============================================================================
#problem(29463, author: "Marin Ionescu")[
  Fie numerele $z_1, z_2, z_3, z_4 in CC$ de modul 1 și $z in CC$ astfel încât $z_1 z_2 z_3 + z_1 z_2 z_4 + z_1 z_3 z_4 + z_2 z_3 z_4 + z(z_1 + z_2 + z_3 + z_4) = 0$. Dacă $abs(z) != 1$, arătați că $z_1 + z_2 + z_3 + z_4 = 0$. Reciproca este adevărată?
]

#proof[
  Notăm $s = z_1 + z_2 + z_3 + z_4$ și $p = z_1 z_2 z_3 z_4$, cu $abs(p) = 1$. Cum $1/z_k = overline(z_k)$, avem
  $ z_1 z_2 z_3 + z_1 z_2 z_4 + z_1 z_3 z_4 + z_2 z_3 z_4 = p (1/z_4 + 1/z_3 + 1/z_2 + 1/z_1) = p overline(s). $
  Relația din enunț devine $p overline(s) = -z s$. Trecând la module, $abs(s) = abs(z) abs(s)$, deci $abs(s)(1 - abs(z)) = 0$. Cum $abs(z) != 1$, rezultă $s = 0$.

  Reciproca nu este adevărată. Fie $z_1 = 1$, $z_2 = -1$, $z_3 = i$, $z_4 = -i$ și $z = 1$. Atunci $s = 0$, deci $p overline(s) + z s = 0$ și relația din enunț este verificată, dar $abs(z) = 1$.
]

// ============================================================================
// PROBLEMA 29464
// ============================================================================
#problem(29464, author: "Dan Dumitrescu")[
  Determinați numerele reale $x$ pentru care
  $ log_(x^3+7x) (2^(3x) + 2^(x+1) - 2^(2x)) = x. $
]

#proof[
  Din condiția $x^3 + 7x = x(x^2+7) > 0$ rezultă $x > 0$. Dacă $x$ este soluție, atunci
  $ (x^3 + 7x)^x = 8^x + 2^x (2 - 2^x). quad (1) $

  Dacă $x > 1$, atunci $x^3 + 7x > 8$, deci $(x^3+7x)^x > 8^x$. Pe de altă parte, $2^x > 2$, deci $8^x + 2^x (2 - 2^x) < 8^x$, contradicție cu (1).

  Dacă $0 < x < 1$, atunci $0 < x^3 + 7x < 8$, deci $(x^3+7x)^x < 8^x$. Pe de altă parte, $2^x < 2$, deci $8^x + 2^x (2 - 2^x) > 8^x$, contradicție cu (1).

  Pentru $x = 1$ obținem $log_8 (8 + 4 - 4) = 1$, adevărat. Prin urmare, soluția unică este $x = 1$.
]

// ============================================================================
// PROBLEMA 29465
// ============================================================================
#problem(29465, author: "George Stoica")[
  Fie $p >= 1$ și $q >= 2$ numere naturale astfel încât $(p, 2q) = 1$. Arătați că
  $ {abs(cos (n p pi)/(2q)) mid(|) 1 <= n <= q-1} = {cos (n pi)/(2q) mid(|) 1 <= n <= q-1}. $
]

#proof[
  Fie $M = {1, 2, ..., q-1}$. Pentru $n in M$, fie $r$ restul împărțirii lui $n p$ la $2q$. Cum $(p, 2q) = 1$ și $0 < n < q$, numărul $n p$ nu este divizibil cu $q$, deci $r != 0$ și $r != q$. Definim
  $ g : M -> M, quad g(n) = cases(r\, &"dacă" r < q, 2q - r\, &"dacă" r > q). $

  Din $n p = 2q c + r$, cu $c in NN$, rezultă $(n p pi)/(2q) = c pi + (r pi)/(2q)$, deci
  $ abs(cos (n p pi)/(2q)) = abs(cos (r pi)/(2q)) = cos (g(n) pi)/(2q), quad (1) $
  deoarece $cos ((2q - r) pi)/(2q) = -cos (r pi)/(2q)$ și $cos (m pi)/(2q) > 0$ pentru $m in M$.

  Arătăm că $g$ este injectivă. Fie $n, n' in M$ cu $g(n) = g(n')$. Atunci $n p equiv n' p (mod 2q)$ sau $n p equiv -n' p (mod 2q)$. Cum $(p, 2q) = 1$, rezultă $2q | n - n'$ sau $2q | n + n'$. Dar $abs(n - n') < 2q$ și $0 < n + n' < 2q$, deci $n = n'$.

  Cum $M$ este finită, $g$ este bijectivă, iar din (1) rezultă egalitatea celor două mulțimi.
]

// ============================================================================
// PROBLEMA 29466
// ============================================================================
#problem(29466, author: "Emil Vasile")[
  Fie $a > 0$ și $cal(L) = {f : RR -> (0, a) | f "este surjectivă"}$.\
  a) Arătați că pentru orice $f_0 in cal(L)$ există un șir $(f_n)_(n>=0)$ de funcții din $cal(L)$ astfel încât $f_(n+1)(x) > f_n (x)$ pentru orice $n >= 0$ și orice $x in RR$.\
  b) Fie $f in cal(L)$ și $b in (0, a)$. Arătați că există $g in cal(L)$ astfel încât, pentru orice $x in RR$, $f(x) <= g(x)$, iar $f(x) = g(x)$ are loc dacă și numai dacă $f(x) = b$.
]

#proof[
  a) Fie $h : (0,a) -> (0,a)$, $h(t) = sqrt(a t)$. Funcția este bine definită și, pentru $t in (0,a)$, $h(t) > sqrt(t dot t) = t$. Ea este surjectivă, deoarece pentru $y in (0,a)$ avem $y^2/a in (0,a)$ și $h(y^2/a) = y$.

  Definim $f_(n+1) = h compose f_n$, $n >= 0$. Prin inducție, $f_n in cal(L)$, deoarece compunerea a două funcții surjective este surjectivă, iar $f_(n+1)(x) = h(f_n (x)) > f_n (x)$ pentru orice $x in RR$.

  b) Fie $h : (0,a) -> (0,a)$,
  $ h(t) = cases(sqrt(b t)\, &"dacă" t in (0, b], b + sqrt((a-b)(t-b))\, &"dacă" t in (b, a)). $

  Pentru $t in (0,b]$ avem $t <= sqrt(b t) <= b$, cu $h(t) = t$ dacă și numai dacă $t = b$. Pentru $y in (0,b]$ avem $y^2/b in (0,b]$ și $h(y^2/b) = y$, deci $h((0,b]) = (0,b]$.

  Pentru $t in (b,a)$ avem $0 < t - b < a - b$, deci $t - b < sqrt((a-b)(t-b)) < a - b$, adică $t < h(t) < a$. Pentru $y in (b,a)$, numărul $t = b + (y-b)^2/(a-b) in (b,a)$ verifică $h(t) = y$, deci $h((b,a)) = (b,a)$.

  Așadar $h$ este surjectivă și $h(t) >= t$ pentru orice $t in (0,a)$, cu egalitate dacă și numai dacă $t = b$. Funcția $g = h compose f in cal(L)$ are proprietatea cerută.
]

// ============================================================================
// PROBLEMA 29467
// ============================================================================
#problem(29467, author: "Cristian Moanță")[
  Fie $z_1, z_2, z_3, z_4 in CC$ cu proprietatea că $abs(z_i - z_j) in [1, sqrt(2)]$, pentru orice $i, j in {1,2,3,4}, i != j$. Arătați că $abs(z_i - z_j) in {1, sqrt(2)}$, pentru orice $i, j in {1,2,3,4}, i != j$.
]

#proof[
  Fie $M_1, M_2, M_3, M_4$ punctele de afixe $z_1, z_2, z_3, z_4$. Ele sunt distincte. Dacă $X, Y, Z$ sunt trei dintre ele și $m(angle.spheric X Y Z) >= 90 degree$, din teorema cosinusului
  $ X Z^2 = X Y^2 + Y Z^2 - 2 X Y dot Y Z cos(angle.spheric X Y Z) >= X Y^2 + Y Z^2 >= 2. $
  Cum $X Z^2 <= 2$, peste tot avem egalitate, deci
  $ m(angle.spheric X Y Z) = 90 degree, quad X Y = Y Z = 1, quad X Z = sqrt(2). quad (1) $
  În particular, niciun unghi format de trei dintre puncte nu are măsura mai mare decât $90 degree$, deci oricare trei puncte sunt necoliniare.

  Dacă unul dintre puncte ar fi în interiorul triunghiului format de celelalte trei, cele trei unghiuri cu vârful în acel punct ar avea suma $360 degree$, deci unul ar avea cel puțin $120 degree$, fals.

  Prin urmare, cele patru puncte sunt vârfurile unui patrulater convex. Unghiurile sale au suma $360 degree$ și niciunul nu depășește $90 degree$, deci toate sunt drepte. Din (1), toate laturile au lungimea 1, iar diagonalele au lungimea $sqrt(2)$. Rezultă $abs(z_i - z_j) in {1, sqrt(2)}$ pentru orice $i != j$.
]

// ============================================================================
// PROBLEMA 29468
// ============================================================================
#problem(29468, author: "Cristi Săvescu")[
  Un tablou $2k times 2k$ este completat cu numerele $1, 2, ..., 4k^2$, unde $k >= 2$. Numim _variație_ a tabloului cea mai mare diferență dintre două numere aflate pe aceeași linie sau pe aceeași coloană din tablou. Determinați cea mai mică valoare pe care o poate lua variația unui astfel de tablou.
]

#proof[
  Arătăm că valoarea minimă este $2k^2 + k - 1$.

  *Minorarea.* Fie $d$ variația unui tablou și $m = k^2 - k + 1$. Presupunem că numerele $1, 2, ..., m$ se află pe exact $r$ linii și $c$ coloane. Atunci $r c >= m > k(k-1)$. Dacă $r + c <= 2k - 1$, atunci $r c <= k(k-1)$, fals. Deci $r + c >= 2k$.

  Orice număr aflat pe una dintre aceste $r$ linii sau $c$ coloane este cel mult $m + d$, fiindcă se află pe aceeași linie sau coloană cu un număr cel mult egal cu $m$. Numărul acestor celule este
  $ 4k^2 - (2k-r)(2k-c) >= 4k^2 - ((4k-r-c)/2)^2 >= 4k^2 - k^2 = 3k^2. $
  Rezultă $m + d >= 3k^2$, deci $d >= 3k^2 - (k^2 - k + 1) = 2k^2 + k - 1$.

  *Exemplul.* Notăm cu $(i,j)$ celula de pe linia $i$ și coloana $j$ și numim _opusă_ ei celula $(2k+1-i, 2k+1-j)$. Pentru $s in {0, 1, ..., k-1}$ completăm astfel:
  - $(s+1, j)$ cu $s^2 + j$, pentru $1 <= j <= s$;
  - $(i, s+1)$ cu $s^2 + s + i$, pentru $1 <= i <= s+1$;
  - $(s+1, 2k-w)$ cu $2k^2 + s^2 + w + 1$, pentru $0 <= w <= s-1$;
  - $(2k-u, s+1)$ cu $2k^2 + s^2 + s + u + 1$, pentru $0 <= u <= s$.
  Dacă o celulă a fost completată cu $x$, completăm celula opusă cu $4k^2 + 1 - x$.

  Primele două reguli completează pătratul $k times k$ din stânga sus cu numerele $1, ..., k^2$. Ultimele două folosesc numerele $2k^2 + 1, ..., 3k^2$. Ele completează, pentru fiecare pereche $(u,w)$ cu $0 <= u, w <= k-1$, exact una dintre celulele opuse $(u+1, 2k-w)$ și $(2k-u, w+1)$: pe prima dacă $u > w$ și pe a doua dacă $u <= w$. Prin urmare, fiecare celulă este completată o singură dată, iar numerele folosite sunt $1, 2, ..., 4k^2$. Pătratele din dreapta sus și stânga jos conțin numerele $k^2 + 1, ..., 3k^2$.

  Trecerea la celulele opuse păstrează diferențele, deci este suficient să verificăm liniile și coloanele cu indicele $s + 1 <= k$. Două numere din același pătrat $k times k$ diferă prin cel mult $2k^2 - 1$. Rămân diferențele dintre un număr din pătratul din stânga sus și unul din pătratul vecin.
  - Pe linia $s+1$, cel mai mic număr este cel puțin $s^2 + 1$, iar cel mai mare este cel mult $2k^2 + s^2 + s$ dacă $s >= 1$ și cel mult $2k^2$ dacă $s = 0$. Diferența este cel mult $2k^2 + s - 1$ dacă $s >= 1$, respectiv $2k^2 - 1$ dacă $s = 0$.
  - Pe coloana $s+1$, cel mai mic număr este $s^2 + s + 1$, iar cel mai mare este cel mult $2k^2 + s^2 + 2s + 1$. Diferența este cel mult $2k^2 + s <= 2k^2 + k - 1$.
  Deci variația acestui tablou este cel mult $2k^2 + k - 1$ și, din minorare, este egală cu această valoare.

  Prin urmare, cea mai mică valoare a variației este $2k^2 + k - 1$.
]
