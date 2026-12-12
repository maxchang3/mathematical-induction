#import "../lib.typ": example, proof

= 不等式方面的例题

数学归纳法在证明不等式方面，也很有用，下面我们举几个例子。

#example[
  求证 $n$ 个非负数的几何平均数不大于它们的算术平均数。

  $n$ 个非负数 $a_1, a_2, ... ..., a_n$ 的几何平均数是
  $
    (a_1 a_2 dots.c a_n)^(1/n) ;
  $
  算术平均数是
  $
    (a_1 + a_2 + dots.c + a_n)/n
  $
  所以本题就是要求证明：
  $
    (a_1 a_2 dots.c a_n)^(1/n) <= (a_1 + a_2 + dots.c + a_n)/n
  $<am-gm>
]<ex-am-gm>

#proof[
  当 $n = 1$ 的时候，@am-gm\不证自明。如果 $a_1, a_2, ..., a_n$ 里有一个等于 0，@am-gm\也不证自明。

  现在假设
  $
    0 < a_1 <= a_2 <= dots.c <= a_n
  $

  如果 $a_1 = a_n$，那么所有的 $a_j (j = 1, 2, dots.c, n)$ 都相等，@am-gm\也就不证自明。所以我们进一步假设 $a_1 < a_n$，并且假设
  $
    (a_1 a_2 dots.c a_(n - 1))^(1/(n - 1)) <= (a_1 + a_2 + dots.c + a_(n - 1))/(n - 1)
  $<am-gm-hyp>
  成立。显然@am-gm-hyp\的右边 $(a_1 + a_2 + dots.c + a_(n - 1))/(n - 1) < a_n$。因为
  $
    (a_1 + a_2 + dots.c + a_n)/n &= ((n - 1) (a_1 + a_2 + dots.c + a_(n - 1))/(n - 1) + a_n)/n \
    &= (a_1 + a_2 + dots.c + a_(n - 1))/(n - 1) + (a_n - (a_1 + a_2 + dots.c + a_(n - 1))/(n - 1))/n ,
  $
  把等式两边都乘方 $n (n > 1)$ 次，并且由
  $
    (a + b)^n > a^n + n a^(n - 1) b , med (a > 0, b > 0)
  $
  可知
  $
    & ((a_1 + a_2 + dots.c + a_n)/n)^n \
    & > ((a_1 + a_2 + dots.c + a_(n - 1))/(n - 1))^n \
    & + n ((a_1 + a_2 + dots.c + a_(n - 1))/(n - 1))^(n - 1) ((a_n - (a_1 + a_2 + dots.c + a_(n - 1))/(n - 1))/n) \
    & = a_n ((a_1 + a_2 + dots.c + a_(n - 1))/(n - 1))^(n - 1) \
    & >= a_n (a_1 a_2 dots.c a_(n - 1)) \
    & = a_1 a_2 dots.c a_n ,
  $
  所以
  $
    (a_1 a_2 dots.c a_n)^(1/n) <= (a_1 + a_2 + dots.c + a_n)/n
  $
  也成立。于是定理得证。

  上面的证明中还说明了，当各数都相等的时候，@am-gm\才会出现等号。
]

下面是另一个证法，它提出了数学归纳法的另一变着「反向归纳法」。

#proof(title: "别证")[
  当 $n = 2$ 的时候，@am-gm\是
  $
    (a_1 a_2)^(1/2) <= (a_1 + a_2)/2 .
  $

  这可以由 $(a_1^(1/2) - a_2^(1/2))^2 >= 0$ 直接推出。

  现在我们来证明，当 $n = 2^p$，$p$ 是任意自然数的时候，定理都是成立的。（用数学归纳法）

  假设当 $n = 2^k$ 的时候，@am-gm\是成立的，那么
  $
    & (a_1 a_2 dots.c a_(2^(k + 1)))^(1/(2^(k + 1))) \
    & = [(a_1 a_2 dots.c a_(2^k))^(1/(2^k)) (a_(2^k + 1) a_(2^k + 2) dots.c a_(2^(k + 1)))^(1/(2^k))]^(1/2) \
    & <= 1/2 [(a_1 a_2 dots.c a_(2^k))^(1/(2^k)) + (a_(2^k + 1) a_(2^k + 2) dots.c a_(2^(k + 1)))^(1/(2^k))] \
    & <= 1/2 lr(\[ (a_1 + a_2 + dots.c + a_(2^k))/(2^k)) \
    & wide + lr((a_(2^k + 1) + a_(2^k + 2) + dots.c + a_(2^(k + 1)))/(2^k) \]) \
    & = (a_1 + a_2 + dots.c + a_(2^(k + 1)))/(2^(k + 1)) .
  $

  所以当 $n = 2^(k + 1)$ 的时候，@am-gm\也是成立的。因此，当 $n = 2^p$，$p$ 是任何自然数的时候，@am-gm\都是成立的。

  进一步再推到一般的 $n$。我们在假设当 $n = k$ 的时候，@am-gm\成立的前提下来证明，当 $n = k - 1$ 的时候，它也成立。

  取 $a_k = (a_1 + a_2 + dots.c + a_(k - 1))/(k - 1)$。因为当 $n = k$ 的时候，@am-gm\是成立的，所以
  $
    (a_1 + a_2 + dots.c + a_(k - 1))/(k - 1) &= (a_1 + a_2 + dots.c + a_(k - 1) + a_k)/k \
    & >= (a_1 a_2 dots.c a_(k - 1) a_k)^(1/k) \
    & = (a_1 a_2 dots.c a_(k - 1) dot.op (a_1 + a_2 + dots.c + a_(k - 1))/(k - 1))^(1/k) .
  $

  两边同除以 $((a_1 + a_2 + dots.c + a_(k - 1))/(k - 1))^(1/k)$，得
  $
    ((a_1 + a_2 + dots.c + a_(k - 1))/(k - 1))^((k - 1)/k) >= (a_1 a_2 dots.c a_(k - 1))^(1/k) .
  $

  由此得
  $
    (a_1 + a_2 + dots.c + a_(k - 1))/(k - 1) >= (a_1 a_2 dots.c a_(k - 1))^(1/(k - 1)) .
  $

  即得所证。

  至此定理就完全得到了证明。
]

#example(title: "加权平均")[
  设 $p_1, p_2, ..., p_n$ 是 $n$ 个正数，它们的和是 1。那么，当 $a_v >= 0$（$v = 1, 2, ..., n$）的时候，
  $
    a_1^(p_1) a_2^(p_2) dots.c a_n^(p_n) <= p_1 a_1 + p_2 a_2 + dots.c + p_n a_n
  $<weighted-am-gm>
]<ex-weighted-am-gm>

@ex-am-gm\显然是@ex-weighted-am-gm\在 $p_1 = p_2 = dots.c = p_n = 1/n$ 时的特例。但@ex-weighted-am-gm\也并未走得很远。事实上，如果 $p_1, p_2, dots.c, p_n$ 是正有理数，它们的公分母是 $l$，那么可以记做 $p_v = (m_v)/l$，而 $m_1 + m_2 + dots.c + m_n = l$。我们想要证明的就变成是
$
  (a_1^(m_1) a_2^(m_2) dots.c a_n^(m_n))^(1/l) <= (m_1 a_1 + m_2 a_2 + dots.c + m_n a_n)/l
$
这就是@ex-am-gm\里取 $m_1$ 个等于 $a_1$，$m_2$ 个等于 $a_2$，……，$m_n$ 个等于 $a_n$ 的特例而已。也就是，@weighted-am-gm\对适合于 $p_1 + p_2 + dots.c dots.c + p_n = 1$ 的任意 $n$ 个正有理数 $p_1, p_2, ... ..., p_n$ 都成立。

读者如果学过极限的概念，就不难推出@weighted-am-gm\对所有适合于 $p_1 + p_2 + dots.c + p_n = 1$ 的正实数 $p_1, p_2, dots.c, p_n$ 都成立。

#example[
  设 $a_1, a_2, ..., a_n$ 是正数，并且
  $
    & (x + a_1)(x + a_2) dots.c dots.c (x + a_n) \
    & = x^n + c_1 x^(n - 1) + c_2 x^(n - 2) + dots.c dots.c + c_n
  $
  这里 $c_r$ 是从 $a_1, a_2, ..., a_n$ 里每次任意取 $r$ 个乘起来的总和，它一定含有 $C_n^r$ 项。而 $C_n^r$ 就是从 $n$ 个元素里每次取 $r$ 个的组合数，也就是
  $
    C_n^r = (n(n - 1) dots.c dots.c (n - r + 1))/(1 dot.op 2 dots.c dots.c dots.c r)
  $

  现在定义 $P_r$ 是从 $a_1, a_2, ... ..., a_n$ 里每次取 $r$ 个的乘积的平均数，就是
  $
    P_r = (c_r)/(C_n^r) .
  $

  不难看到，$P_1$ 就是 $a_1$，$a_2$，……，$a_n$ 的算术平均数，而 $P_n$ 就是 $a_1$，$a_2$，……，$a_n$ 的几何平均数的 $n$ 次方。

  比@ex-am-gm\更广泛些有以下的结果：
  $
    P_1 >= P_2^(1/2) >= P_3^(1/3) med dots.c >= P_n^(1/n)
  $<maclaurin-chain>
]<ex-newton>

为了方便，我们再定义 $c_0 = 1$，$P_0 = 1$。于是这个结果可以由以下的结果推导出：
$
  P_(r - 1) P_(r + 1) <= (P_r)^2 , med (1 <= r <= n)
$<newton-inequality>

我们先用归纳法证明@newton-inequality。当 $n = 2$ 的时候，它就是
$
  a_1 a_2 <= ((a_1 + a_2)/2)^2 ,
$
所以@newton-inequality\一定成立。

假设对于 $(n - 1)$ 个数 $a_1, a_2, ..., a_(n - 1)$，@newton-inequality\是成立的。

而用 $c'_r$、$P'_r$ 分别表示由这 $(n - 1)$ 个数所做成的 $c_r$、$P_r$。又设 $c'_0 = P'_0 = 1$，$c'_n = P'_n = 0$，那么
$
  c_r = c'_r + a_n c'_(r - 1) med (1 <= r <= n)
$
和
$
  P_r = (n - r)/n P'_r + r/n a_n P'_(r - 1) . med (1 <= r <= n)
$

（这里用到了 $(C_(n - 1)^r)/(C_n^r) = (n - r)/n$，$(C_(n - 1)^(r - 1))/(C_n^r) = r/n$。）

因此
$
  n^2 (P_(r - 1) P_(r + 1) - P_r^2) = A + B a_n + C a_n^2 . med (1 <= r <= n - 1)
$

这里
$
  A = [(n - r)^2 - 1] P'_(r - 1) P'_(r + 1) - (n - r)^2 P'_r^2 ,
$
$
  B = & (n - r + 1)(r + 1) P'_(r - 1) P'_r \
      & + (n - r - 1)(r - 1) P'_(r - 2) P'_(r + 1) \
      & - 2 r(n - r) P'_(r - 1) P'_r ,
$
$
  C = (r^2 - 1) P'_(r - 2) P'_r - r^2 P'_(r - 1)^2
$

由归纳法的假定与 $c'_0 = P'_0 = 1$，易见
$
  P'_(r - 1) P'_(r + 1) <= P'_r^2 , med (1 <= r <= n - 2)
$
$
  P'_(r - 2) P'_r <= P'_(r - 1)^2 , med (2 <= r <= n - 1)
$

由此推得
$
  P'_(r - 2) P'_(r + 1) <= P'_(r - 1) P'_r . med (2 <= r <= n - 1)
$

因此，当 $1 <= r <= n - 1$ 的时候，
$
  A <= {[(n - r)^2 - 1] - (n - r)^2} P'_r^2 = - P'_r^2 ,
$
$
  B <= & [(n - r + 1)(r + 1) + (n - r - 1)(r - 1) \
       & - 2 r(n - r)] P'_(r - 1) P'_r = 2 P'_(r - 1) P'_r ,
$
$
  C <= [(r^2 - 1) - r^2] P'_(r - 1)^2 = - P'_(r - 1)^2
$

所以
$
  n^2 (P_(r - 1) P_(r + 1) - P_r^2) & <= - P'_r^2 + 2 P'_(r - 1) P'_r - P'_(r - 1)^2 \
                                    & = -(P'_r - P'_(r - 1))^2 <= 0 .
$

因此
$
  P_(r - 1) P_(r + 1) <= P_r^2 .
$

即得所证。

再由@newton-inequality[]推出@maclaurin-chain[]来，由@newton-inequality[]可知
$
  (P_0 P_2)(P_1 P_3)^2 (P_2 P_4)^3 dots.c dots.c (P_(r - 1) P_(r + 1))^r \
  <= P_1^2 P_2^4 P_3^6 dots.c dots.c P_r^(2 r) ,
$
得
$
  P_(r + 1)^r <= P_r^(r + 1) ,
$
就是
$
  P_r^(1/r) >= P_(r + 1)^(1/(r + 1)) .
$

这就是@maclaurin-chain。

从这个问题就可以推出：
$
  c_(r - 1) c_(r + 1) < c_r^2 .
$<c-square-inequality>

因为由
$
  P_(r - 1) P_(r + 1) <= P_r^2
$
得出
$
  c_(r - 1) c_(r + 1) < ((r + 1)(n - r + 1))/(r(n - r)) c_(r - 1) c_(r + 1) <= c_r^2
$
所以这是较弱的结论。

由@c-square-inequality[]推出，当 $r < s$ 的时候，（要不要用归纳法？）
$
  c_(r - 1) c_s < c_r c_(s - 1)
$<c-cross-inequality>

由此也证明了，如果方程
$
  x^n + c_1 x^(n - 1) + dots.c + c_n = 0
$
只有负根，那么它的系数一定适合于@c-square-inequality[]与@c-cross-inequality[]。
