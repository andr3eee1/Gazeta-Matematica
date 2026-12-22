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
  *Ideea:* inegalitatea mediilor cu 5 termeni; spargem $1/(a b)$ în 3 bucăți egale, ca produsul să fie constant.

  Notăm $a = 3^x > 0$, $b = 3^y > 0$. Atunci
  $ a^3 + b^3 + 1/(a b) = a^3 + b^3 + 1/(3a b) + 1/(3a b) + 1/(3a b) >= 5 root(5, a^3 b^3 dot 1/(27 a^3 b^3)) = 5/root(5, 27). $
  Ecuația cere exact cazul de egalitate, adică $a^3 = b^3 = 1/(3a b)$. Deci $a = b$ și $a^5 = 1/3$, de unde $a = b = 3^(-1/5)$.

  $ #rect[$x = y = -1/5$] $
]

// ============================================================================
// PROBLEMA 29487
// ============================================================================
#problem(29487, author: "Sorin Dumitrică")[
  Determinați $z in CC$, cu $abs(z) = 1$, pentru care $abs(z^2 + z + i) <= 1/sqrt(2)$.
]

#proof[
  *Ideea:* împărțim prin $z$ (are modulul 1) și totul depinde doar de $s = cos t + sin t$.

  Fie $z = cos t + i sin t$. Cum $1/z = overline(z)$, avem
  $ abs(z^2 + z + i) = abs(z + 1 + i overline(z)). $
  Dar $z + i overline(z) = (cos t + sin t) + i(sin t + cos t) = s + i s$, unde $s = cos t + sin t$. Deci
  $ abs(z^2 + z + i)^2 = (1+s)^2 + s^2 = 2s^2 + 2s + 1 = 2(s + 1/2)^2 + 1/2 >= 1/2. $
  Condiția din enunț cere deci egalitate, adică $s = -1/2$.

  Din $cos t + sin t = -1/2$, prin ridicare la pătrat, $cos t sin t = (1/4 - 1)/2 = -3/8$. Așadar $cos t$ și $sin t$ sunt rădăcinile ecuației $u^2 + u/2 - 3/8 = 0$, adică $u = (-1 plus.minus sqrt(7))/4$.

  $ #rect[$z in {(-1 + sqrt(7))/4 - i (1 + sqrt(7))/4, quad -(1 + sqrt(7))/4 + i (-1 + sqrt(7))/4}$] $
]

// ============================================================================
// PROBLEMA 29488
// ============================================================================
#problem(29488, author: "Dan Dumitrescu")[
  Determinați funcțiile $f : NN^* -> NN^*$ care au proprietatea că $f(x+y)^2 = f(x^2) + 4^y (f(x) - 1)$, pentru orice $x, y in NN^*$.
]

#proof[
  *Ideea:* fixăm $x$ și comparăm $y$ cu $y+1$: apare o diferență de pătrate egală cu o constantă, deși factorii cresc oricât.

  Funcția constantă $f = 1$ verifică ($1 = 1 + 0$). Arătăm că este singura.

  Presupunem că există $x$ cu $f(x) >= 2$ și îl fixăm. Notăm $A = f(x^2) >= 1$ și $b_y = f(x+y)$. Atunci
  $ b_y^2 = A + 4^y (f(x) - 1), quad b_(y+1)^2 = A + 4 dot 4^y (f(x) - 1). $
  Eliminăm puterea lui 4:
  $ 4b_y^2 - b_(y+1)^2 = 3A <=> (2b_y - b_(y+1))(2b_y + b_(y+1)) = 3A. $
  Cum $3A > 0$ și al doilea factor este pozitiv, primul factor este un întreg pozitiv, deci cel puțin 1. Rezultă
  $ 2b_y + b_(y+1) <= 3A, quad forall y in NN^*. $
  Dar $b_y^2 >= 4^y$, deci $b_y >= 2^y$ depășește orice constantă. Contradicție!

  $ #rect[$f(x) = 1, quad forall x in NN^*$] $
]

// ============================================================================
// PROBLEMA 29489
// ============================================================================
#problem(29489, author: "Mihai Teodor")[
  Fie $a, b, c > 0$. Arătați că
  $ b^3/(a+b)^3 + c^3/(b+c)^3 + (3a^4)/(2(c+a)^4) >= 11/32. $
]

#proof[
  *Ideea:* coborâm toate puterile la pătrate cu inegalitatea mediilor (egalitate la $1/2$), apoi folosim $sum 1/(1+x)^2 >= 3/4$ pentru $x y z = 1$.

  Notăm $u = b/(a+b)$, $v = c/(b+c)$, $w = a/(c+a)$.

  *Pasul 1 (coborâm la pătrate).* Din inegalitatea mediilor:
  $ u^3 + u^3 + 1/8 >= 3 root(3, u^6/8) = 3/2 u^2 => u^3 >= 3/4 u^2 - 1/16, " la fel pentru " v, $
  $ w^4 + 1/16 >= 1/2 w^2 => 3/2 w^4 >= 3/4 w^2 - 3/32. $
  Adunând:
  $ u^3 + v^3 + 3/2 w^4 >= 3/4 (u^2 + v^2 + w^2) - 7/32. $
  Este suficient să arătăm că $u^2 + v^2 + w^2 >= 3/4$, fiindcă $3/4 dot 3/4 - 7/32 = 11/32$.

  *Pasul 2.* Fie $x = a/b$, $y = b/c$, $z = c/a$. Atunci $x y z = 1$ și $u = 1/(1+x)$, $v = 1/(1+y)$, $w = 1/(1+z)$.\
  Din Cauchy--Buniakowski--Schwarz, $(1 + x y)(1 + x/y) >= (1+x)^2$, deci
  $ 1/(1+x)^2 >= y/((1+x y)(x+y)), quad "și analog" quad 1/(1+y)^2 >= x/((1+x y)(x+y)). $
  Adunându-le:
  $ 1/(1+x)^2 + 1/(1+y)^2 >= 1/(1+x y) = z/(z+1). $
  Prin urmare
  $ u^2 + v^2 + w^2 >= z/(z+1) + 1/(z+1)^2 = (z^2+z+1)/(z+1)^2 >= 3/4, $
  ultima fiind echivalentă cu $4z^2 + 4z + 4 >= 3z^2 + 6z + 3 <=> (z-1)^2 >= 0$. Egalitate pentru $a = b = c$.
]

// ============================================================================
// PROBLEMA 29490
// ============================================================================
#problem(29490, author: "Traian Preda")[
  Fie $p$ un număr natural prim. Câte perechi de numere complexe $(z_1, z_2)$ cu proprietatea că $abs(z_1) = abs(z_2) = 1$ îndeplinesc condiția: numerele $z_1^p + z_2$ și $z_2^p + z_1$ sunt reale și nenule?
]

#proof[
  *Ideea:* două numere de modul 1 au suma reală și nenulă doar dacă sunt conjugate. Apoi numărăm rădăcini ale unității.

  *Observație.* Fie $abs(u) = abs(v) = 1$ cu $u + v in RR$. Atunci $"Im" u = -"Im" v$, deci $"Re" u = plus.minus "Re" v$, adică $v = overline(u)$ sau $v = -u$. Cum suma trebuie să fie nenulă, rămâne $v = overline(u) = 1/u$, cu $u + v = 2"Re" v != 0$, adică $v != plus.minus i$.

  Condiția din enunț este deci echivalentă cu
  $ z_2 = z_1^(-p), quad z_1 = z_2^(-p), quad z_1, z_2 in.not {i, -i}. $
  Înlocuind prima relație în a doua: $z_1 = z_1^(p^2)$, adică $z_1^(p^2-1) = 1$. Ecuația are $p^2 - 1$ soluții, iar fiecare $z_1$ determină unic pe $z_2$. Mai scădem cazurile interzise:

  - Dacă $p = 2$: $z_1^3 = 1$ dă 3 soluții, iar $z_1$ și $z_2 = z_1^(-2) = z_1$ nu sunt niciodată $plus.minus i$. Rămân $3$ perechi.
  - Dacă $p$ este impar: $4 | p^2 - 1$, deci $i$ și $-i$ sunt printre soluții. Cum $(plus.minus i)^(-p) in {i, -i}$, avem $z_1 = plus.minus i <=> z_2 = plus.minus i$, deci eliminăm exact 2 perechi. Rămân $p^2 - 3$.

  $ #rect[$3$ perechi pentru $p = 2$, respectiv $p^2 - 3$ perechi pentru $p >= 3$] $
]

// ============================================================================
// PROBLEMA 29491
// ============================================================================
#problem(29491, author: "Vasile Pop")[
  Fie $n >= 4$ un număr natural. Determinați numărul maxim de elemente pe care îl poate avea o mulțime $A subset.eq {1, 2, ..., n}$ cu cel puțin două elemente, și cu proprietatea că pentru orice $a, b in A, a > b$, numărul $a - b$ nu divide pe $a + b$.
]

#proof[
  *Ideea:* diferențele 1 și 2 sunt interzise, deci mergem din 3 în 3.

  *Majorarea.* Fie $a > b$ din $A$.
  - Dacă $a - b = 1$, atunci $1 | a + b$, fals.
  - Dacă $a - b = 2$, atunci $a + b = 2b + 2$ este par, deci $2 | a + b$, fals.
  Așadar oricare două elemente diferă prin cel puțin 3. Dacă $A$ are $k$ elemente, cel mai mare este cel puțin $1 + 3(k-1)$, deci
  $ 1 + 3(k-1) <= n => k <= (n+2)/3 => k <= floor((n+2)/3). $

  *Exemplul.* Luăm $A = {1, 4, 7, 10, ...}$, numerele de forma $3t+1$ din ${1, ..., n}$; sunt exact $floor((n+2)/3) >= 2$. Pentru $a > b$ din $A$, $a - b$ este multiplu de 3, dar $a + b$ dă restul 2 la împărțirea cu 3. Deci $a - b$ nu divide pe $a + b$.

  $ #rect[$max abs(A) = floor((n+2)/3)$] $
]

// ============================================================================
// PROBLEMA 29492
// ============================================================================
#problem(29492, author: "Redacția GMB")[
  a) Considerăm o familie de 6 numere complexe de modul cel mult 1 și cu suma nulă. Arătați că există o ordonare $z_1, z_2, ..., z_6$ a acestora astfel încât $abs(z_1 + z_2 + ... + z_k) <= 1$, oricare ar fi $k in overline(1\,6)$.\
  b) Rămâne rezultatul precedent valabil pentru o familie de 7 numere complexe?
]

#proof[
  *Ideea:* a) găsim 3 numere cu suma de modul cel mult 1, apoi în fiecare grup de 3 găsim 2 cu aceeași proprietate. b) Nu: luăm $i$, trei vectori aproape de $1$ și trei aproape de $-1$, toți puțin înclinați în jos.

  *Lemă.* Fie $w_1, ..., w_n$ de modul cel mult 1, cu suma 0, și $1 <= k <= n-1$. Atunci există $k$ dintre ele cu suma de modul cel mult 1.

  _Demonstrație._ Căutăm ponderi $lambda_j in [0,1]$ cu
  $ sum lambda_j = k, quad sum lambda_j w_j = 0. quad (1) $
  Există: $lambda_j = k/n$. Alegem ponderile astfel încât cât mai puține să fie în $(0,1)$ și arătăm că sunt cel mult 3. Dacă ar fi cel puțin 4, sistemul $sum t_j = 0$, $sum t_j w_j = 0$, cu $t_j = 0$ în afara acestor poziții, are 3 ecuații reale (a doua înseamnă două: partea reală și cea imaginară) și cel puțin 4 necunoscute, deci are o soluție nenulă. Înlocuim $lambda_j$ cu $lambda_j + s t_j$ și creștem $s$ de la 0 până când prima pondere ajunge la 0 sau 1. Relațiile (1) se păstrează, dar avem mai puține ponderi în $(0,1)$, contradicție.

  Cum $sum lambda_j = k$ este întreg, ponderile din $(0,1)$ au suma întreagă: 0 (nu există niciuna), 1 sau 2.
  - Suma 0: cele $k$ numere cu pondere 1 au suma chiar 0.
  - Suma 1: fie $U$ suma celor $k-1$ numere cu pondere 1, $c_j$ numerele cu ponderi $x_j in (0,1)$, $sum x_j = 1$, și $m = sum x_j c_j$. Din (1), $U = -m$. Avem
  $ sum x_j abs(c_j - m)^2 = sum x_j abs(c_j)^2 - abs(m)^2 <= 1, $
  deci există $j$ cu $abs(c_j - m) <= 1$. Atunci $abs(U + c_j) = abs(c_j - m) <= 1$ și am găsit cele $k$ numere.
  - Suma 2 (deci sunt 3 ponderi în $(0,1)$): înlocuim $lambda_j$ cu $1 - lambda_j$ și $k$ cu $n-k$; noile ponderi din $(0,1)$ au suma $3 - 2 = 1$. Din cazul anterior găsim $n-k$ numere cu suma de modul cel mult 1, iar celelalte $k$ au suma opusă. $square.filled.tiny$

  *a)* Din lemă cu $n = 6$, $k = 3$, împărțim numerele în două grupe $T$ și $T'$ de câte 3, cu sumele $S$ și $-S$, $abs(S) <= 1$.\
  Aplicăm lema celor 3 numere din $T$ împreună cu $-S$ ($n = 4$, $k = 2$): o pereche are suma de modul cel mult 1, iar perechea rămasă are suma opusă. Una dintre cele două perechi nu îl conține pe $-S$, deci este formată din numere din $T$. Notăm $T = {z_1, z_2, z_3}$ cu $abs(z_1 + z_2) <= 1$.\
  La fel, $T' = {z_4, z_5, z_6}$ cu $abs(z_5 + z_6) <= 1$. Ordinea $z_1, ..., z_6$ este bună; sumele parțiale sunt
  $ z_1, quad z_1 + z_2, quad S, quad -(z_5 + z_6), quad -z_6, quad 0, $
  toate de modul cel mult 1.

  *b)* *Nu.* Luăm numerele
  $ i, quad a, a, a, quad c, c, c, quad "unde" a = (sqrt(35) - i)/6, quad c = (-sqrt(35) - i)/6. $
  Au modulul 1, iar suma lor este $i + 3 dot (-(2i)/6) = 0$.

  Fie $m$ numere alese doar dintre $a$ și $c$. Suma lor are partea imaginară $-m/6$ și partea reală $d sqrt(35)/6$, unde $d$ are paritatea lui $m$. Pentru $m = 3$, $abs(d) >= 1$, deci
  $ abs("suma")^2 >= 35/36 + 9/36 > 1. quad (2) $
  Presupunem că ar exista o ordonare bună.
  - Înaintea lui $i$ sunt cel mult 2 numere: altfel primele 3 ar contrazice (2).
  - După $i$ sunt tot cel mult 2 numere: altfel ultimele 3 au suma de modul mai mare ca 1, iar suma parțială de dinaintea lor este opusa ei, deci are același modul.
  Am avea cel mult $2 + 1 + 2 = 5$ numere, nu 7. Contradicție!
]
