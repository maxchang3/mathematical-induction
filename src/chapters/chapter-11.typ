= 李善兰恒等式

这里，我附带地介绍两个有趣的恒等式。

清末数学家李善兰（1810—1882）曾提出了恒等式
$
  sum_(j = 0)^k (C_k^j)^2 C_(n + 2 k - j)^(2 k) = (C_(n + k)^k)^2
$<li-shanlan-identity>

这个恒等式流传于海外。我们现在借讲过差分性质之便，来证明这个恒等式。

因为
$
  C_(n + k)^n = ((n + k)(n + k - 1) dots.c (n + 1))/(k!) ,
$
所以李善兰@li-shanlan-identity[恒等式]是下面这个更一般的恒等式
$
  & sum_(j = 0)^k (C_k^j)^2 ((x + 2 k - j)(x + 2 k - j - 1) dots.c dots.c (x - j + 1))/((2 k)!) \
  &= [((x + k)(x + k - 1) dots.c dots.c (x + 1))/(k!)]^2 ,
$<li-shanlan-general>
在 $x = n$ 时的特殊情形。

现在我们来证明@li-shanlan-general[恒等式]的成立。

@li-shanlan-general\的左右两边都是 $x$ 的 $2 k$ 次多项式，并且右边的多项式有二重根 $x = - l$（$1 <= l <= k$），如果我们能够证明：

#enum(numbering: "（i）")[
  左右两边 $x^(2 k)$ 的系数相等，就是
  $
    sum_(j = 0)^k (C_k^j)^2 = ((2 k)!)/(k! k!) ;
  $<binomial-square-sum>
][
  左边也有 $x = - l$（$1 <= l <= k$）是它的重根，那么问题就解决了。
]

先证明（i）。根据二项式定理，得
$
  (1 + x)^k = sum_(j = 0)^k C_k^j x^j .
$

因此，$(1 + x)^k dot.op (1 + x)^k$ 里 $x^k$ 的系数等于
$
  sum_(j + l = k) C_k^j C_k^l = sum_(j = 0)^k C_k^j C_k^(k - j) = sum_(j = 0)^k (C_k^j)^2 .
$

另一方面，从
$
  (1 + x)^k dot.op (1 + x)^k = (1 + x)^(2 k)
$
的展开式里，可知 $x^k$ 的系数是
$
  C_(2 k)^k = ((2 k)!)/(k! k!) .
$

所以@binomial-square-sum\成立。

现在再来证（ii）。@li-shanlan-general\里左边每一项里都含有因式 $x + l$，所以它有根 $x = - l$ 是显然的。问题只在于证明它有二重根 $x = - l$。

因为@li-shanlan-general\左边各项都有因式 $x + l$，所以
$
  & 1/(x + l) sum_(j = 0)^k (C_k^j)^2 ((x + 2 k - j)(x + 2 k - j - 1) dots.c (x - j + 1))/((2 k)!) \
  &= sum_(j = 0)^k ((C_k^j)^2)/((2 k)!) (x + 2 k - j)(x + 2 k - j - 1) dots.c (x + l + 1) \
  & quad dot.op (x + l - 1) dots.c (x - j + 1) .
$

我们证明，当 $x = - l$ 时，这个式子的值是 0。

事实上，当 $x = - l$ 时，上式的值等于
$
  & sum_(j = 0)^k (C_k^j)^2 ([(2 k - j - l)(2 k - j - l - 1) dots.c 1] [(- 1) dots.c (- l - j + 1)])/((2 k)!) \
  &= sum_(j = 0)^k C_k^j (k!)/((k - j)! j!) dot.op ((2 k - j - l)!(l + j - 1)!)/((2 k)!) (- 1)^(l + j - 1) \
  &= (- 1)^(l - 1) (k!)/((2 k)!) sum_(j = 0)^k (- 1)^j C_k^j ((2 k - j - l)!(l + j - 1)!)/((k - j)! j!) \
  &= (- 1)^(l - 1) (k!)/((2 k)!) sum_(j = 0)^k (- 1)^j C_k^j (2 k - j - l) dots.c dots.c \
  & quad (k - j + 1)(l + j - 1) dots.c dots.c (j + 1) .
$<eval-at-neg-l>

这里
$
  (2 k - j - l) dots.c dots.c (k - j + 1)(l + j - 1) dots.c dots.c (j + 1)
$
是多项式
$
  f(x) = (2 k - x - l) dots.c dots.c (k - x + 1)(l + x - 1) dots.c dots.c (x + 1)
$
当 $x = j$ 时的值，而 $f(x)$ 是 $x$ 的
$
  (k - l) + (l - 1) = k - 1
$
次多项式。因此根据上节里的@diff-poly-vanish[公式]，可知@eval-at-neg-l\等于0。

由此，我们就证明了@li-shanlan-general\确是一个恒等式。

施惠同把李善兰恒等式进一步推广为：

设 $l >= k >= 0$，$l$、$k$ 是整数，那么
$
  binom(x + k, k) binom(x + l, l) = sum_(j = 0)^k C_k^j C_l^j binom(x + k + l - j, k + l)
$
这里，$x$ 是实数；符号 $binom(x + k, k)$ 表示多项式 $1/(k!) (x + k)(x + k - 1) dots.c (x + 1)$。

这个恒等式是怎样想出来的呢？
