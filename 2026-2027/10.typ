#import "@local/my-math:0.1.0": *

#show: project.with(
  title: "Rezolvari gazeta matematica 10 pe 2026",
  author: "Andrei Pana",
  date: datetime.today().display()
)

// ============================================================================
// PROBLEMA 29486
// ============================================================================
#problem(29486, author: "Mihaela Berindeanu")[
  Determinați $x, y in RR$ pentru care $3^(3x) + 3^(3y) + 1/3^(x+y) = 5/root(5, 27)$.
]

#proof[
  Notăm $a = 3^x > 0$ și $b = 3^y > 0$. Din inegalitatea mediilor,
  $ a^3 + b^3 + 1/(a b) = a^3 + b^3 + 1/(3a b) + 1/(3a b) + 1/(3a b) >= 5 root(5, a^3 b^3 dot 1/(27 a^3 b^3)) = 5/root(5, 27). $
  Ecuația din enunț impune egalitatea, deci $a^3 = b^3 = 1/(3a b)$. Rezultă $a = b$ și $a^5 = 1/3$, adică $3^x = 3^y = 3^(-1/5)$.

  Prin urmare, $x = y = -1/5$, valori care verifică ecuația.
]

// ============================================================================
// PROBLEMA 29487
// ============================================================================
#problem(29487, author: "Sorin Dumitrică")[
  Determinați $z in CC$, cu $abs(z) = 1$, pentru care $abs(z^2 + z + i) <= 1/sqrt(2)$.
]

#proof[
  Fie $z = cos t + i sin t$ și $s = cos t + sin t$. Cum $abs(z) = 1$, avem $1/z = overline(z)$, deci
  $ abs(z^2 + z + i) = abs(z) dot abs(z + 1 + i overline(z)) = abs(1 + z + i overline(z)). $
  Dar
  $ z + i overline(z) = (cos t + sin t) + i(sin t + cos t) = s + i s, $
  așadar
  $ abs(z^2 + z + i)^2 = (1+s)^2 + s^2 = 2(s + 1/2)^2 + 1/2 >= 1/2. $
  Condiția din enunț este deci echivalentă cu $s = -1/2$.

  Din $cos t + sin t = -1/2$ obținem $cos t sin t = (s^2 - 1)/2 = -3/8$, deci $cos t$ și $sin t$ sunt rădăcinile ecuației $u^2 + 1/2 u - 3/8 = 0$, adică $u_(1,2) = (-1 plus.minus sqrt(7))/4$.

  Prin urmare,
  $ z in {(-1 + sqrt(7))/4 - i (1 + sqrt(7))/4, quad -(1 + sqrt(7))/4 + i (-1 + sqrt(7))/4}. $
]

// ============================================================================
// PROBLEMA 29488
// ============================================================================
#problem(29488, author: "Dan Dumitrescu")[
  Determinați funcțiile $f : NN^* -> NN^*$ care au proprietatea că $f(x+y)^2 = f(x^2) + 4^y (f(x) - 1)$, pentru orice $x, y in NN^*$.
]

#proof[
  Funcția constantă $f = 1$ verifică relația. Arătăm că este singura soluție.

  Presupunem că există $x in NN^*$ cu $f(x) >= 2$. Fixăm acest $x$ și notăm $A = f(x^2) in NN^*$, $b_y = f(x+y)$. Atunci, pentru orice $y in NN^*$,
  $ b_y^2 = A + 4^y (f(x) - 1), quad b_(y+1)^2 = A + 4 dot 4^y (f(x) - 1), $
  de unde
  $ 4b_y^2 - b_(y+1)^2 = 3A <=> (2b_y - b_(y+1))(2b_y + b_(y+1)) = 3A. $
  Cum $3A > 0$ și $2b_y + b_(y+1) > 0$, numărul întreg $2b_y - b_(y+1)$ este pozitiv, deci cel puțin egal cu 1. Rezultă
  $ 2b_y + b_(y+1) <= 3A, quad forall y in NN^*. $
  Pe de altă parte, $b_y^2 > 4^y (f(x) - 1) >= 4^y$, deci $b_y > 2^y$ pentru orice $y in NN^*$, adică șirul $(b_y)$ este nemărginit, contradicție.

  Prin urmare, unica soluție este $f(x) = 1, forall x in NN^*$.
]

// ============================================================================
// PROBLEMA 29489
// ============================================================================
#problem(29489, author: "Mihai Teodor")[
  Fie $a, b, c > 0$. Arătați că
  $ b^3/(a+b)^3 + c^3/(b+c)^3 + (3a^4)/(2(c+a)^4) >= 11/32. $
]

#proof[
  Notăm $u = b/(a+b)$, $v = c/(b+c)$, $w = a/(c+a)$. Din inegalitatea mediilor,
  $ u^3 + u^3 + 1/8 >= 3 root(3, u^6/8) = 3/2 u^2 => u^3 >= 3/4 u^2 - 1/16, $
  și analog $v^3 >= 3/4 v^2 - 1/16$. De asemenea,
  $ w^4 + 1/16 >= 1/2 w^2 => 3/2 w^4 >= 3/4 w^2 - 3/32. $
  Prin adunare,
  $ u^3 + v^3 + 3/2 w^4 >= 3/4 (u^2 + v^2 + w^2) - 7/32. quad (1) $

  Arătăm că $u^2 + v^2 + w^2 >= 3/4$. Fie $x = a/b$, $y = b/c$, $z = c/a$. Atunci $x y z = 1$ și $u = 1/(1+x)$, $v = 1/(1+y)$, $w = 1/(1+z)$. Din inegalitatea Cauchy--Buniakowski--Schwarz,
  $ (1 + x y)(1 + x/y) >= (1+x)^2 => 1/(1+x)^2 >= y/((1+x y)(x+y)), $
  și analog $1/(1+y)^2 >= x/((1+x y)(x+y))$. Prin adunare,
  $ u^2 + v^2 >= 1/(1+x y) = z/(z+1). $
  Deci
  $ u^2 + v^2 + w^2 >= z/(z+1) + 1/(z+1)^2 = (z^2+z+1)/(z+1)^2 >= 3/4, $
  ultima inegalitate fiind echivalentă cu $(z-1)^2 >= 0$.

  Din (1) obținem $u^3 + v^3 + 3/2 w^4 >= 9/16 - 7/32 = 11/32$, cu egalitate pentru $a = b = c$.
]

// ============================================================================
// PROBLEMA 29490
// ============================================================================
#problem(29490, author: "Traian Preda")[
  Fie $p$ un număr natural prim. Câte perechi de numere complexe $(z_1, z_2)$ cu proprietatea că $abs(z_1) = abs(z_2) = 1$ îndeplinesc condiția: numerele $z_1^p + z_2$ și $z_2^p + z_1$ sunt reale și nenule?
]

#proof[
  Fie $u, v in CC$ cu $abs(u) = abs(v) = 1$. Dacă $u + v in RR$, atunci $"Im" u = -"Im" v$, deci $"Re" u = plus.minus "Re" v$, adică $u = overline(v)$ sau $u = -v$. Prin urmare, $u + v in RR^*$ dacă și numai dacă $u = overline(v) = 1/v$ și $"Re" v != 0$, adică $v != plus.minus i$.

  Condiția din enunț este deci echivalentă cu
  $ z_2 = z_1^(-p), quad z_1 = z_2^(-p), quad z_1, z_2 in.not {i, -i}. $
  Primele două relații sunt echivalente cu $z_2 = z_1^(-p)$ și $z_1^(p^2-1) = 1$. Ecuația $z_1^(p^2-1) = 1$ are $p^2 - 1$ soluții, iar $z_2$ este unic determinat de $z_1$.

  Dacă $p = 2$, atunci $z_1^3 = 1$ și $z_2 = z_1^(-2) = z_1$, deci $z_1, z_2 in.not {i, -i}$. Obținem 3 perechi.

  Dacă $p >= 3$, atunci $p$ este impar și $4 | p^2 - 1$, deci $i$ și $-i$ sunt soluții ale ecuației $z_1^(p^2-1) = 1$. Cum $(plus.minus i)^(-p) in {i, -i}$, avem $z_1 in {i, -i} <=> z_2 in {i, -i}$, deci se elimină exact 2 perechi. Obținem $p^2 - 3$ perechi.

  În concluzie, sunt $3$ perechi pentru $p = 2$ și $p^2 - 3$ perechi pentru $p >= 3$.
]

// ============================================================================
// PROBLEMA 29491
// ============================================================================
#problem(29491, author: "Vasile Pop")[
  Fie $n >= 4$ un număr natural. Determinați numărul maxim de elemente pe care îl poate avea o mulțime $A subset.eq {1, 2, ..., n}$ cu cel puțin două elemente, și cu proprietatea că pentru orice $a, b in A, a > b$, numărul $a - b$ nu divide pe $a + b$.
]

#proof[
  Fie $a, b in A$, $a > b$. Dacă $a - b = 1$, atunci $a - b | a + b$, fals. Dacă $a - b = 2$, atunci $a + b = 2b + 2$ este par, deci $a - b | a + b$, fals. Așadar, oricare două elemente distincte ale lui $A$ diferă prin cel puțin 3.

  Dacă $abs(A) = k$, atunci cel mai mare element al lui $A$ este cel puțin $1 + 3(k-1)$, deci
  $ 1 + 3(k-1) <= n => k <= floor((n+2)/3). $

  Fie acum $A = {m in {1, 2, ..., n} | m equiv 1 (mod 3)}$. Atunci $abs(A) = floor((n+2)/3) >= 2$, iar pentru orice $a, b in A$, $a > b$, avem $3 | a - b$ și $a + b equiv 2 (mod 3)$, deci $a - b$ nu divide pe $a + b$.

  Prin urmare, numărul maxim de elemente este $floor((n+2)/3)$.
]

// ============================================================================
// PROBLEMA 29492
// ============================================================================
#problem(29492, author: "Redacția GMB")[
  a) Considerăm o familie de 6 numere complexe de modul cel mult 1 și cu suma nulă. Arătați că există o ordonare $z_1, z_2, ..., z_6$ a acestora astfel încât $abs(z_1 + z_2 + ... + z_k) <= 1$, oricare ar fi $k in overline(1\,6)$.\
  b) Rămâne rezultatul precedent valabil pentru o familie de 7 numere complexe?
]

#proof[
  *Lemă.* Fie $w_1, ..., w_n in CC$ de modul cel mult 1, cu suma nulă, și $1 <= k <= n-1$. Atunci există $k$ dintre ele a căror sumă are modulul cel mult 1.

  _Demonstrație._ Considerăm sistemele $lambda_1, ..., lambda_n in [0,1]$ cu
  $ sum_(j=1)^n lambda_j = k, quad sum_(j=1)^n lambda_j w_j = 0. quad (1) $
  Există astfel de sisteme, de exemplu $lambda_j = k/n$. Alegem unul cu număr minim de componente în $(0,1)$ și arătăm că acest număr este cel mult 3. În caz contrar, sistemul $sum t_j = 0$, $sum t_j w_j = 0$, cu $t_j in RR$ și $t_j = 0$ dacă $lambda_j in {0,1}$, are 3 ecuații reale și cel puțin 4 necunoscute, deci admite o soluție nenulă. Înlocuind $lambda_j$ cu $lambda_j + s t_j$, unde $s > 0$ este cel mai mic pentru care o componentă din $(0,1)$ devine 0 sau 1, relațiile (1) se păstrează, iar numărul componentelor din $(0,1)$ scade, contradicție.

  Cum $k in ZZ$, suma componentelor din $(0,1)$ este un număr întreg, deci 0, 1 sau 2.

  Dacă suma este 0, toate componentele sunt 0 sau 1, iar cele $k$ numere cu $lambda_j = 1$ au suma 0.

  Dacă suma este 1, fie $U$ suma celor $k-1$ numere $w_j$ cu $lambda_j = 1$, $J = {j | lambda_j in (0,1)}$ și $m = sum_(j in J) lambda_j w_j$. Din (1), $U = -m$. Cum $sum_(j in J) lambda_j = 1$,
  $ sum_(j in J) lambda_j abs(w_j - m)^2 = sum_(j in J) lambda_j abs(w_j)^2 - abs(m)^2 <= 1, $
  deci există $j in J$ cu $abs(U + w_j) = abs(w_j - m) <= 1$.

  Dacă suma este 2, atunci sunt exact 3 componente în $(0,1)$. Numerele $1 - lambda_j$ verifică (1) cu $n-k$ în locul lui $k$, iar cele din $(0,1)$ au suma 1. Din cazul precedent există $n-k$ numere cu suma de modul cel mult 1, iar celelalte $k$ au suma opusă. Lema este demonstrată.

  a) Din lemă pentru $n = 6$ și $k = 3$, numerele se împart în două grupe de câte 3, $T$ și $T'$, cu sumele $S$, respectiv $-S$, unde $abs(S) <= 1$.

  Aplicăm lema pentru cele 3 numere din $T$ și numărul $-S$, cu $k = 2$. Obținem două numere cu suma de modul cel mult 1, iar celelalte două au suma opusă. Una dintre aceste perechi nu îl conține pe $-S$, deci putem nota elementele lui $T$ cu $z_1, z_2, z_3$ astfel încât $abs(z_1 + z_2) <= 1$. Analog, notăm elementele lui $T'$ cu $z_4, z_5, z_6$ astfel încât $abs(z_5 + z_6) <= 1$.

  Sumele $z_1 + ... + z_k$, $k in overline(1\,6)$, sunt, în ordine,
  $ z_1, quad z_1 + z_2, quad S, quad -(z_5 + z_6), quad -z_6, quad 0, $
  toate de modul cel mult 1.

  b) Răspunsul este negativ. Fie $a = (sqrt(35) - i)/6$ și $c = (-sqrt(35) - i)/6$. Considerăm familia $i, a, a, a, c, c, c$. Numerele au modulul 1, iar suma lor este $i + 3(a + c) = i - i = 0$.

  Suma oricăror 3 numere dintre $a, a, a, c, c, c$ are partea imaginară $-1/2$ și partea reală $d sqrt(35)/6$, cu $d in {plus.minus 1, plus.minus 3}$, deci
  $ abs("suma")^2 >= 35/36 + 1/4 > 1. quad (2) $

  Presupunem că există o ordonare cu proprietatea cerută. Dacă înaintea lui $i$ s-ar afla cel puțin 3 numere, suma primelor 3 ar contrazice (2). Dacă după $i$ s-ar afla cel puțin 3 numere, suma primelor 4 ar fi opusa sumei ultimelor 3, contradicție cu (2). Deci familia ar avea cel mult $2 + 1 + 2 = 5$ numere, fals.
]
