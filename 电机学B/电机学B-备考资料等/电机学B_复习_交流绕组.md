# Chap 4 交流电机共同问题

## 1. 基本物理量与绕组系数
* **电角度：** $\theta_e = p \times \text{机械角度}$
  * $p$ — 极对数
  * $m$ — 相数
  * 从基波看

* **分布系数：** $$k_{d1} = \frac{\sin\frac{q\alpha}{2}}{q\sin\frac{\alpha}{2}}$$
  * $q$ — 每极每相槽数 $= \frac{Z}{2pm}$ （$Z$ 为总槽数）
  * $\alpha$ — 槽电角度 $= \frac{360^\circ \times p}{Z} = \frac{180^\circ}{\tau}$（相邻槽间的电角度）

* **短距绕组：**
  * $\tau$ — 极距 $= \frac{Z}{2p}$（以槽数表示），$y_1$ — 线圈节距
  * $\beta$ — 短距电角度 $= \left(1 - \frac{y_1}{\tau}\right) \times 180^\circ$（线圈短距偏差角，$y_1$ 为线圈节距）
  * $k_{p1} = \cos\frac{\beta}{2}$ （基波短距系数）
  * $E_1 = 4.44 f N' \Phi_m \cdot k_{w1}$（相绕组电动势，$k_{w1} = k_{d1}k_{p1}$）
  * $N' = \frac{p q S}{a}$ （$S$ — 每槽导体数，$a$ — 并联支路数）

* **基波绕组因数：**
  $$k_{w1} = k_{d1} k_{p1} = \cos\frac{\beta}{2} \cdot \frac{\sin(q \cdot \frac{\alpha}{2})}{q \cdot \sin\frac{\alpha}{2}}$$
  （适用于单层、双层绕组，每个极下 $\nearrow \times 2$）

* **同步转速：**
  $$n_1 = \frac{60f}{p} \propto f$$ （与频率成正比）

---

## 2. 高次谐波分析
* $\nu$ — 谐波次数：$3, 5, 7, \cdots$
* $p_\nu = \nu p$ （$\nu$ 次谐波极对数，其中 $p$ 为基波极对数，$6k+1 \rightarrow$ 正向， $6k-1 \rightarrow$ 反向）
* $f_\nu = \nu f_1$ 
* $n_\nu \rightarrow \frac{1}{\nu} n_1$ （定子谐波磁场转速，分同向与反向，7同5反）
* $k_{w\nu} = k_{p\nu} \cdot k_{d\nu} = \cos\frac{\nu\beta}{2} \cdot \frac{\sin(q \cdot \frac{\nu\alpha}{2})}{q \cdot \sin\frac{\nu\alpha}{2}}$（$\nu$ 次谐波绕组因数）
* **各相相电动势：** 每个相绕组 $\frac{pqS}{a}$

---



## 3. 绕组电动势与磁动势
* **单相绕组 — 脉振磁波：**
  $$f_1 = F_{m1} \cdot \sin\omega t \cdot \sin x$$
  $$F_{m1} = 0.9 \times I \times \frac{N}{p} \times k_{w1}$$

* **三相绕组 — 基波圆形旋转磁场：**
  $$f_1 = F_1 \cos(\omega t - x)$$
  $$F_1 = \frac{3}{2} F_{m1} = 1.35 \times \frac{N k_{w1} I}{p} \quad \text{（其中 } I \text{ 为有效值）}$$