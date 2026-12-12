#import "../lib.typ": example, proof

= 差分

我们把 $f(x) - f(x - 1)$ 叫做函数 $f(x)$ 的差分。记做
$
  Delta f(x) = f(x) - f(x - 1) .
$<diff-def>

例如，$f(n) = C_n^r$，它的差分就是
$
  Delta f(n) & = f(n) - f(n - 1) \
             & = C_n^r - C_(n - 1)^r \
             & = C_(n - 1)^(r - 1) .
$
（应用第八节里的@comb-recurrence[公式]。）

前面我们所讲的求和问题
$
  a_1 + a_2 + dots.c + a_n = S_n, med [= f(n)]
$
可以看做给了差分 $a_n = g(n)$，求原函数 $f(n)$，使
$
  f(n) - f(n - 1) = g(n)
$<diff-eq-first-order>
的问题。@diff-eq-first-order[方程]叫做差分方程。

用数学归纳法的眼光来看，@diff-eq-first-order\不过说出了归纳法的第二句话：「如果知道了 $f(n - 1)$，那么可以定出 $f(n)[f(n) = f(n - 1) + g(n)]$ 来，所以只有@diff-eq-first-order\还不能完全定义 $f(n)$，还必须添上一句：『$f(0)$ 如何』。加上了这句话，归纳法的程序完成了，因而对于所有的自然数 $n$，函数 $f(n)$ 都定义了。」

函数 $f(x)$ 的差分 $Delta f(x) = f(x) - f(x - 1)$，还是 $x$ 的函数。我们可以再求它的差分，这就引出了二阶差分的概念。就是
$
  Delta(Delta f(x)) = Delta(f(x) - f(x - 1)) .
$
我们用 $Delta^2 f(x)$ 来表示。

一般的，如果对函数 $f(x)$ 的 $r - 1$ 阶差分再求差分，就得到了 $f(x)$ 的 $r$ 阶差分。就是
$
  Delta^r f(x) = Delta(Delta^(r - 1) f(x)) .
$<diff-order-r>

现在我们用数学归纳法来证明下面的恒等式：
$
  Delta^n f(x) = sum_(j = 0)^n (-1)^j C_n^j f(x - j) .#box[#footnote[
    $
      scripts(sum)_(j = 0)^n (-1)^j C_n^j f(x - j) &= f(x) - C_n^1 f(x - 1) + C_n^2 f(x - 2) \
      & quad - dots.c + (-1)^n C_n^n f(x - n) .
    $
  ]]
$<diff-nth-formula>

#proof[
  当 $n = 1$ 的时候，@diff-nth-formula\就表示
  $
    Delta f(x) = f(x) - f(x - 1),
  $
  命题显然正确。

  假设当 $n = k$ 的时候，@diff-nth-formula\是成立的，那么当 $n = k + 1$ 的时候，
  $
    & Delta^(k + 1) f(x) = Delta(Delta^k f(x)) = Delta(sum_(j = 0)^k (-1)^j C_k^j f(x - j)) \
    & quad = sum_(j = 0)^k (-1)^j C_k^j Delta f(x - j) \
    & quad = sum_(j = 0)^k (-1)^j C_k^j [f(x - j) - f(x - j - 1)] \
    & quad = sum_(j = 0)^k (-1)^j C_k^j f(x - j) - sum_(j = 0)^k (-1)^j C_k^j f(x - j - 1) \
    & quad = [f(x) + sum_(j = 1)^k (-1)^j C_k^j f(x - j)] \
    & quad med + [sum_(j = 1)^k (-1)^j C_k^(j - 1) f(x - j) + (-1)^(k + 1) f(x - k - 1)] \
    & quad = f(x) + (-1)^(k + 1) f(x - k - 1) + sum_(j = 1)^k (-1)^j (C_k^j + C_k^(j - 1)) f(x - j) \
    & quad = f(x) + (-1)^(k + 1) f(x - k - 1) + sum_(j = 1)^k (-1)^j C_(k + 1)^j f(x - j) \
    & quad = sum_(j = 0)^(k + 1) (-1)^j C_(k + 1)^j f(x - j) .#box[#footnote[
      $
        & scripts(sum)_(j = 0)^k (-1)^j C_k^j f(x - j) \
        & quad = C_k^0 f(x) - C_k^1 f(x - 1) + C_k^2 f(x - 2) - dots.c + (-1)^k C_k^k f(x - k) \
        & quad = f(x) + scripts(sum)_(j = 1)^k (-1)^j C_k^j f(x - j) ; \
        & - scripts(sum)_(j = 0)^k (-1)^j C_k^j f(x - j - 1) = scripts(sum)_(j = 0)^k (-1)^(j + 1) C_k^j f(x - j - 1) \
        & quad = - C_k^0 f(x - 1) + C_k^1 f(x - 2) - dots.c + (-1)^k C_k^(k - 1) f(x - k) \
        & quad med + (-1)^(k + 1) C_k^k f(x - k - 1) \
        & quad = scripts(sum)_(j = 1)^k (-1)^j C_k^(j - 1) f(x - j) + (-1)^(k + 1) f(x - k - 1) .
      $
    ]#h(0.15em)#footnote[
      $
        & f(x) + (-1)^(k + 1) f(x - k - 1) + scripts(sum)_(j = 1)^k (-1)^j C_(k + 1)^j f(x - j) \
        & quad = f(x) + (-1) C_(k + 1)^1 f(x - 1) + (-1)^2 C_(k + 1)^2 f(x - 2) + dots.c \
        & quad med + (-1)^k C_(k + 1)^k f(x - k) + (-1)^(k + 1) f(x - k - 1) \
        & quad = scripts(sum)_(j = 0)^(k + 1) (-1)^j C_(k + 1)^j f(x - j) .
      $
    ]]
  $

  于是定理得证。
]

如果 $f(x)$ 是 $x$ 的多项式，那么经过一次差分，多项式的次数就降低 1 次，因此对于任何一个次数低于 $k$ 次的多项式，经过 $k$ 次差分，一定等于 0。也就是说，如果 $f(x)$ 是次数低于 $k$ 次的多项式，那么
$
  sum_(j = 0)^k (-1)^j C_k^j f(x - j) = 0 .
$<diff-poly-vanish>

特别的，当 $x = k$ 的时候，取 $k - j = l$，那么
$
  sum_(l = 0)^k (-1)^(k - l) C_k^l f(l) = 0 .
$<diff-poly-vanish-at-k>

一阶差分方程
$
  f(x) - f(x - 1) = g(x)
$
的解是
$
  f(n) - f(0) & = sum_(k = 1)^n [f(k) - f(k - 1)] \
              & = sum_(k = 1)^n g(k) .
$

更一般的一阶差分方程
$
  a f(x) - b f(x - 1) = g(x),
$
不妨假定 $a = 1$，于是
$
  f(n) & = g(n) + b f(n - 1) \
       & = g(n) + b [g(n - 1) + b f(n - 2)] \
       & = g(n) + b g(n - 1) + b^2 f(n - 2) \
       & dots.c dots.c dots.c dots.c dots.c dots.c dots.c dots.c dots.c dots.c dots.c dots.c \
       & = g(n) + b g(n - 1) + b^2 g(n - 2) + dots.c dots.c \
       & quad + b^(n - 1) g(1) + b^n f(0) .
$
（可以用数学归纳法来证明）

二阶差分方程
$
  f(x) + alpha f(x - 1) + beta f(x - 2) = g(x),
$<diff-eq-second-order>
可以变成两次一阶差分方程来解。因为
$
  & [f(x) + lambda f(x - 1)] + mu [f(x - 1) + lambda f(x - 2)] \
  & = f(x) + (lambda + mu) f(x - 1) + lambda mu f(x - 2),
$
从 $lambda + mu = alpha$，$lambda mu = beta$ 里解出 $lambda$ 和 $mu$ 来。再设
$
  h(x) = f(x) + lambda f(x - 1),
$
那么@diff-eq-second-order[方程]就变成先求
$
  h(x) + mu h(x - 1) = g(x),
$
再求
$
  f(x) + lambda f(x - 1) = h(x)
$
的解了。

#example(numbered: false)[
  求差分方程
  $
    f(x) - 3 f(x - 1) + 2 f(x - 2) = 1, \
    f(0) = 0, quad f(1) = 1
  $
  的解。
]

解 设 $h(x) = f(x) - f(x - 1)$，得
$
  h(x) - 2 h(x - 1) = 1, quad h(1) = 1 .
$
解得
$
  h(n) = 2^n - 1 .
$

再从
$
  f(x) - f(x - 1) = 2^x - 1, med f(0) = 0,
$
解得
$
  f(n) = 2^(n + 1) - n - 2 .
$
