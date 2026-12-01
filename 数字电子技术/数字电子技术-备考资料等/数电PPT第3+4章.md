逻辑门电路
1、逻辑门电路简介
2、基本CMOS逻辑门电路
3、CMOS逻辑门电路的不同输出结构及参数
4、类NMOS和BiCMOS逻辑门电路
5、TTL逻辑门电路
*6、ECL逻辑门电路
7、逻辑描述中的几个问题
8、逻辑门电路使用中的几个实际问题
9、用VerilogHDL描述CMOS逻辑门电路

## 逻辑门电路

## 教学基本要求：

1. 了解半导体器件的开关特性。

2. 熟练掌握基本逻辑门（与、或、与非、或非、异或门）、三态门、OD门（OC门）和传输门的逻辑功能。

3. 学会门电路逻辑功能分析方法。

4. 掌握逻辑门的主要参数及在应用中的接口问题。

## 1、逻辑门电路简介

1.1 各种逻辑门电路系列简介

1.2 开关电路

## 1.1 各种逻辑门电路系列简介

1. 逻辑门:实现基本逻辑运算和常用逻辑运算的单元电路。

2. 逻辑门电路的分类

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/bb308d8117f6630397f9712a4b67a90a7b6428d8ca5def08209cff35e6bb4892.jpg)


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/3f9c84edbc34f7ec4f6e5173637f5b4991ed4f2f0cbbfd2876dd18bc086e3793.jpg)


## 1.1 数字集成电路简介

1.CMOS 集成电路: 广泛应用于超大规模、甚大规模集成电路

速度慢与TTL不兼容抗干扰功耗低

速度加快与TTL兼容负载能力强抗干扰功耗低

速度两倍于74HC与TTL兼容负载能力强抗干扰功耗低

低(超低)电压速度更加快负载能力强抗干扰功耗低

2.TTL集成电路: 广泛应用于中大规模集成电路

## 1.2 开关电路

逻辑变量取值0或1，对应电路中电子器件的“闭合”与“断开”。

MOS管或BJT管可以作为开关。

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/b46fa69d2067bfcd75d6dea264162609dbdbd69e88fa27fcdebd657c720b5e66.jpg)



(a) 输出逻辑1


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/adbdcc675b697e4e803e1da051c8a07593e1289683cceb57eceda4d8f758c093.jpg)



(b) 输出逻辑0


逻辑门电路
1、逻辑门电路简介
2、基本CMOS逻辑门电路
3、CMOS逻辑门电路的不同输出结构及参数
4、类NMOS和BiCMOS逻辑门电路
5、TTL逻辑门电路
*6、ECL逻辑门电路
7、逻辑描述中的几个问题
8、逻辑门电路使用中的几个实际问题
9、用VerilogHDL描述CMOS逻辑门电路

## 逻辑门电路

## 教学基本要求：

1. 了解半导体器件的开关特性。

2. 熟练掌握基本逻辑门（与、或、与非、或非、异或门）、三态门、OD门（OC门）和传输门的逻辑功能。

3. 学会门电路逻辑功能分析方法。

4. 掌握逻辑门的主要参数及在应用中的接口问题。

## 1、逻辑门电路简介

1.1 各种逻辑门电路系列简介

1.2 开关电路

## 1.1 各种逻辑门电路系列简介

1. 逻辑门:实现基本逻辑运算和常用逻辑运算的单元电路。

2. 逻辑门电路的分类

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/282d3f9c4d8586bc02b74ef062f7d1b42489a8bc19806effc94feb30b297c99c.jpg)


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/d221eab0a0c7cf3e868a3a5fae199b5ee6e4c8d79cca7b9e54ba9dc122450771.jpg)


## 1.1 数字集成电路简介

1.CMOS 集成电路: 广泛应用于超大规模、甚大规模集成电路

速度慢与TTL不兼容抗干扰功耗低

速度加快与TTL兼容负载能力强抗干扰功耗低

速度两倍于74HC与TTL兼容负载能力强抗干扰功耗低

低(超低)电压速度更加快负载能力强抗干扰功耗低

2.TTL集成电路: 广泛应用于中大规模集成电路

## 1.2 开关电路

逻辑变量取值0或1，对应电路中电子器件的“闭合”与“断开”。

MOS管或BJT管可以作为开关。

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/96221e64bc1a6c79698a6fe4a78d264e4d7487e3c6eef69ed3cf05d68411afe1.jpg)



(a) 输出逻辑1


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/1bafc2a82110f6ff198cbc77339ab989d1d62fd74111854d9611b14d913df749.jpg)



(b) 输出逻辑0


## 1.2 开关电路

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/376799a982aeb011ae77a16ce0d6b64d4b3cd71568d0ad42335772383683e9c7.jpg)


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/30d0165dc60c37f0a872b963d63a146c2c46bd14e8f20701289b35b80fab5da8.jpg)


NMOS 

以P型硅为衬底

NMOS: V<sub>T</sub>>0 

$\risingdotseq$ $\mathbf { V } _ { \mathbf { T } } \mathbf { : } \mathbf { M O S }$ 管截止

$\div 1 \nu _ { \mathrm { G S } } > \mathrm { V } _ { \mathrm { T } } :$ MOS管导通

## 1.2 开关电路

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/0565af8fa0d8dd3fafcb7b77a750daa2262f70763d3847540db5de638f1a72cd.jpg)


PMOS 

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/98b20b50ef7f72fc55a644d6adc324c72d6d6352a8ea64a8f00d9915d88200c8.jpg)


N型衬底

PMOS: V<sub>T</sub><0 

当v<sub>GS</sub> > V<sub>T</sub>: MOS管截止

当v<sub>GS</sub>≤ V<sub>T</sub>：MOS管导通

## 1.2 开关电路

当υ<sub>I</sub> < V<sub>T</sub>

MOS管截止，输出高电平

当υ<sub>I</sub> > V<sub>T</sub>

MOS管工作在可变电阻区，输出低电平

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/c1dfa156510b981f6685fa8f455584d6bb5a25f6c9cc4e0ef12379b38ad8d49c.jpg)


## 1.2 开关电路

当 ${ \pmb { v } } _ { I }$ 为低电平时：

MOS管截止，相当于开关“断开”，输出为高电平。

当 $\mathbf { \delta } \mathbf { \cdot } \mathbf { \delta }$ 为高电平时：

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/ce6762978819f55edb5c76b7480bfac850982c1302173cd279334a2aafef6826.jpg)



(a)


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/a3a5f0db4711398db7c1e718430341b01efea5c8f94623f790a2830c110c8020.jpg)



(b)


MOS管工作在可变电阻区，相当于开关“闭合”，输出为低电平。

MOS管相当于一个由 $\nu _ { \mathrm { G S } } ^ { \mathrm { } } ,$ 控制的无触点开关。

## 1.2 开关电路

$\scriptstyle \pmb { \nu _ { \mathrm { I } } } = \mathbf { 0 } \mathbf { V }$ 时:

$$
i _ {\mathrm{B}} \approx 0, i _ {\mathrm{C}} \approx 0, v _ {\mathrm{O}} = V _ {\mathrm{CE}} \approx V _ {\mathrm{CC}},
$$

c、e极之间近似于开路。

$\nu _ { \mathrm { { I } } } { = } 5 \mathrm { { V } }$ 时:

$$
i _ {\mathrm{B}} \approx i _ {\mathrm{BS}}, v _ {\mathrm{O}} = V _ {\mathrm{CE}} \approx 0. 2 \mathrm{V}, \mathrm{c} 、 \mathrm{e}
$$

极之间近似于短路。

BJT相当于受v 控制的电子开关。

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/d7ebc4b81175e44c790c7b4fc8ea57450a3d96cbedebd2ef555269c44596ac54.jpg)


2、基本CMOS逻辑门电路
2.1 MOS管及其开关特性
2.2 CMOS反相器
2.3 其他基本CMOS逻辑门电路
2.4 CMOS传输门

## 2.2 CMOS 反相器

1、工作原理 $V _ { \mathrm { { I N } } } = 2 \mathrm { { V } } = V _ { \mathrm { { I P } } } = - 2 \mathrm { { V } } = V _ { \mathrm { { I N } } } \geq ( V _ { \mathrm { { I N } } } + V _ { \mathrm { { I P } } } )$ 

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/a2bff995981d01936b4a23cdc198aad20a3f40c903c11ec85c387ea5d21d5ec9.jpg)


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/3cee54b98ba14dcc398b9a916abae28c173643b15b83882ac1630ec03aedfa46.jpg)



逻辑真值表


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/23935163f156c0e4f11405f3eb4d0bd4b8e58e07b75041127814ea63401b69a2.jpg)



逻辑图



逻辑表达式


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/583791c202a0c8d95c52c40ad15781bbcb377cb703577eea26981f531dea8d41.jpg)


## CMOS反相器的重要特点：

 v 是高电平还是低电平， $T _ { N }$ 和 $T _ { P }$ 中总是一个导通而另个截止。CMOS反相器的静态功耗几乎为零。

 MOS管导通电阻低，截止电阻高。使充、放电时间常数小，开关速度更快，具有更强的带负载能力。

 MOS管的， ${ \cal I } _ { \mathrm { G } } { \approx } \mathbf { 0 } ,$ 输入电阻高。理论上可以带任意同类门，但负载门输入杂散电容会影响开关速度。

## 2、电压传输特性和电流传输特性

电压传输特性 $\nu _ { 0 } = f ( \nu _ { \mathrm { { I } } } )$ 电流传输特性 $i _ { \mathrm { { D } } } = f ( \nu _ { \mathrm { { I } } } )$ 

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/d83ec5fb8e2de580a01ed70890c4cee4b2d36dc08d78d8e5820c95f5d2a06c68.jpg)


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/298f81e2db64d8ecd9f0df3a62e4df5a434b6230a879faac3905315528935850.jpg)


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/10b50d2c51430ffc7917941afd189e96063d4def11b7c9956763bfbe3bc951a0.jpg)


## 3、输入逻辑电平和输出逻辑电平

## 4、CMOS反相器的工作速度

## 带电容负载

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/e76fc150ab93b57efc0370d0eba6489f1101a84cb51de51d9f5a9be9411c106c.jpg)


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/bce79a8126b0b182a709a6ec147b30d6f5cbda450e31c494c01ad3c26f41ab8d.jpg)


在由于电路具有互补对称的性质，它的开通时间与关闭时间是相等的。平均延迟时间小于 $1 0 n s _ { \circ }$ 

与非门

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/ab9a17f013f266cffee7185e93fd4c35cde8b3846aef8eeae5efd0f02fe36bac.jpg)


## 2.3 其他基本CMOS 逻辑门电路

## 1、 CMOS 与非门

$$
V _ {\mathrm{TN}} = 2 \mathrm{V} \quad V _ {\mathrm{TP}} = - 2 \mathrm{V}
$$


(a) 电路结构



(b) 工作原理


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/3f3444f20680d388cc0d31fc9b72f3f8d0247ec285fa09cbe55585833490d58d.jpg)



N输入的与非门的电路?


输入端增加有什么问题?

## 2、CMOS 或非门

$$
V _ {\mathrm{TN}} = 2 \mathrm{V} \quad V _ {\mathrm{TP}} = - 2 \mathrm{V}
$$

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/4dd00c43eb5c635c4a3519962e604e6835f4d8a3b394c7b91031dbebf4f0db68.jpg)


截止 导通 截止 导通

导通 导通截止 截止 0

导通 导通截止 截止 0

导通 截止 截止导通 0


N输入的或非门的电路的结构?



输入端增加有什么问题?



或非门


$$
L = A + B
$$

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/2adaeab5b96db8a93d4f8d2440eebff6ea134eecb23ba768e5bcb4a121aa707a.jpg)


## CMOS门一般结构

P管阵列与N管阵列对偶：串联—并联，若一阵列是串联，则另一阵列必定是并联。

与：N阵列串，对应P阵列并或：N阵列并，对应P阵列串

inputs 

N型阵列和P型阵列接同一个输入信号。

NMOS阵列是原量控制(高电平导通)，PMOS阵列是非量控制(低电平导通)；

电路中PMOS管的数目与NMOS管的数目相同。

如果输入变量共有k个，则总共需要2k个晶体管，形成一种全互补电路。

pullup network 

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/cb18c2d1c06f2ad8ce977917f181de9d0316b3b803c554304ed606821869b444.jpg)


pulldown network 

例：分析CMOS电路，说明其逻辑功能。

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/e70751044f76637be4687cfeca6983828fd97a20006b82960d9ca6a168315a23.jpg)


$$
\begin{array}{r l} & L = A \cdot B + X \\ & = \overline {{A \cdot B + \overline {{A + B}}}} \\ & = \overline {{A \cdot B + \overline {{A}} \cdot \overline {{B}}}} \\ & = A \oplus B \end{array}
$$

异或门电路

## 2.4 CMOS传输门(双向模拟开关)

## 1、传输门的结构及工作原理

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/3b446c65ac082966817ec7a70577f73e11b1ac5f3ce5eeafbf1f328efc451f22.jpg)


## 1、传输门的结构及工作原理

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/4af6701c0cb66ac6b2979bf48824d7f3b56620ee7b4fecc919409e20a2b7eadf.jpg)


设 $V _ { \cdot \mathrm { { P } ^ { \circ } } } ( V _ { \cdot \mathrm { { P } } } | = 2 V , \frac { \gamma } { V } , V _ { \cdot \mathrm { { N } } } = 2 V ,$ ，

$\upsilon _ { \mathrm { I } }$ 的变化范围为0到+5V。

$$
C = 0 = 0 \mathrm{V}, \quad C = 1 = + 5 \mathrm{V}
$$

$$
1) \text {   当   } C = 0, \quad \overline {{C}} = 1 \text {   时   }
$$

$$
v _ {\mathrm{GSN}} = 0 \mathrm{V} - (0 \mathrm{V} \text {到} + 5 \mathrm{V}) = (0 \text {到} - 5) \mathrm{V}
$$

$\upsilon _ { \mathrm { G S N } } { < } \mathrm { V } _ { \mathrm { T N } } , \mathrm { T } _ { \mathrm { N } }$ 截止

$$
v _ {\mathrm{GSP}} = + 5 \mathrm{V} - (0 \mathrm{V} \text {到} + 5 \mathrm{V}) = (5 \text {到} 0) \mathrm{V}
$$

$v _ { \mathrm { G S P } } { > } 0 , \mathrm { T } _ { \mathrm { P } }$ 截止

开关断开，不能转送信号

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/b284274e22483d2008c9e51f761bce261f696851fecf10a8292355437a26b3e0.jpg)


## 2) 当C=1， C = 0 时

$$
a 、 v _ {\mathrm{I}} = 0 \mathrm{V} \sim 3 \mathrm{V}
$$

$$
\upsilon_ {\mathrm{GSN}} = 5 \mathrm{V} - (0 \mathrm{V} \sim + 3 \mathrm{V}) = (5 \sim 2) \mathrm{V}
$$

$\mathrm { \Delta \ v _ { G S N } > V _ { T N } , \Delta T _ { N } }$ 导通

$$
b 、 v _ {\mathrm{I}} = 2 \mathrm{V} \sim 5 \mathrm{V}
$$

$$
\upsilon_ {\mathrm{GSP}} = 0 \mathrm{V} - (2 \mathrm{V} \sim + 5 \mathrm{V}) = - 2 \mathrm{V} \sim - 5 \mathrm{V}
$$

$\mathbf { \sigma } _ { \mathbf { U S P } } \mathbf { > | V _ { T } | , } \mathbf { T _ { P } }$ 导通

$$
C 、 v _ {\mathrm{I}} = 2 \mathrm{V} \sim 3 \mathrm{V}
$$

T<sub>N</sub>导通，T<sub>P</sub>导通

$$
\nu_ {o} = \nu_ {\mathrm{I}}
$$

## 2.4 CMOS传输门(双向模拟开关)

## 1、传输门的结构及工作原理

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/9c35add3b8ef5d5e0aa089574a19c24b1bbb1fcc2817e2604e13a4077e5352bc.jpg)


## 2、传输门的应用

1) 传输门组成的异或门

$$
B = 0
$$

TG1断开, TG2导通

$$
L = A
$$

$$
B = 1
$$

TG1导通, TG2断开

$$
L = \overline {{A}}
$$

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/553903e54579427b210fcba0e3bab3731bca048d211613396df0943e957f5091.jpg)


## 2、传输门的应用

2) 传输门组成的数据选择器

TG1导通, TG2断开

$$
L = X
$$

TG2导通, TG1断开

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/d5d434502401df4ba412089d7d770c75fea0662c644f6060445a72a0fbc7b8d2.jpg)


2、基本CMOS逻辑门电路
2.1 MOS管及其开关特性
2.2 CMOS反相器
2.3 其他基本CMOS逻辑门电路
2.4 CMOS传输门

# 2.1 MOS管及其开关特性

CMOS门电路是以MOS管为开关器件。

## MOS管的分类：

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/0ea6898e817534e01705ca1ee0db91b48b59c83b8aa0435ce1cc049d74ed8bf6.jpg)


## 1、绝缘栅型场效应管（MOS管）

##  N沟道增强型MOS管结构与符号

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/46cd3af95c8eab77924c95ee0f729802b266c0c1e325e2aaa617275a18243748.jpg)


因为栅极和漏极、源极之间是绝缘的，称绝缘栅型场效应管。

## 1、绝缘栅型场效应管（MOS管）

## N沟道增强型MOS管结构与符号

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/23bca84129c38e539edb2f18154909d3844d037c50c8de829f815f55e77a8a33.jpg)



P


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/eda79ed06e60d5ee1152d81f4a45a8a17e58ce14d08d40ab6169a8246af2076f.jpg)


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/a8ed857979c8f7d52256f9ca54c043155831155fe78ac9c6a53cc1d51ca86fb6.jpg)


 衬底的箭头方向表明了场效应管是N沟道还是P沟道：箭头向里是N沟道，箭头向外是P沟道。

##  N沟道增强型MOS管结构与符号

## MOFSET结构

N沟道增强型MOS场效应管是在一块P型硅衬底上

## 2、N沟道增强型MOS管工作原理

1)、当栅源极间电压 $\mathbf { \partial } _ { \mathbf { F S } } = \mathbf { 0 }$ 时

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/54d49b87c94cd2a4e9147bff8e01e6ad684818026bea743942b08b33827fcc90.jpg)


漏极和源极之间相当于两个背靠背的PN结。

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/4b8277581f384b66b7f072c6d489f19b851f91de9975f002e25f624377bd5e0b.jpg)


此时无论 $\nu _ { \mathbf { D S } }$ 是否为0，也无论其极性如何，总有个PN结处于反偏状态，因此MOS管不导通， $i _ { \mathrm { D } } { = } 0 .$ 。

## 2、N沟道增强型MOS管工作原理

2)、 $\div 9 \mathrm { \textmu { } } = \mathbf { 0 }$ 且 ${ \bf \nabla } _ { \bf { U S } } { > } { \bf { 0 } }$ 时

由于 $\mathrm { S i O } _ { 2 }$ 绝缘层的存在，电流不能通过栅极。但金属栅极被充电，因此聚集大量正电荷。

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/19134514a1f6fa84aaf11baf099a326d98cff3f133e3c385e89a65bf3a1f3499.jpg)


## 2、N沟道增强型MOS管工作原理

## 导电沟道形成时，对应的栅-源电压 $\pmb { \nu _ { \mathbf { G S } } }$ 称为开启电压

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/80618701cfd6b6318493de2ff2e5d5f4e6a856718afbc31e22b6100628e1f600.jpg)


$\nu _ { \mathbf { G } \mathbf { S } }$ 越大，反型层越厚，导电沟道电阻越小。

必须依靠栅极外加电压才能产生反型层(导电沟道)的MOSFET称为增强型器件

## 2、N沟道增强型MOS管工作原理

3)、当v<sub>GS</sub>>V<sub>TN</sub>时， $\nu _ { \mathrm { D S } }$ 加正向电压

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/cf4aecae1a01d91005535b48b15df6de56ece569ac978ccd6761667f9819434f.jpg)


外加较小的 $\nu _ { \mathbf { D S } }$ 时，

$i _ { \mathbf { D } }$ 随着 $\bf { \Delta } \psi _ { D S }$ 的增大而线性增大。

## 2、N沟道增强型MOS管工作原理

3)、当 $| \pmb { \nu } _ { \mathbf { G S } } 2 \pmb { V } _ { \mathbf { T N } }$ 时， $\nu _ { \mathrm { D S } }$ 加正向电压

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/a122365598169da90e05e8472bef472e58d065ee2ad593e053cffc317819c2f5.jpg)


以P型硅为衬底

增大 $\bf { \Delta } \psi _ { D S }$ 导电沟道出现梯度。

直到 $\nu _ { \mathrm { G D } } { = } V _ { \mathrm { T N } }$ 

即 $\nu _ { \mathrm { D S } } { = } \nu _ { \mathrm { G S } } { - } V _ { \mathrm { T N } }$ 时，沟道在漏极一侧出现加断点，称为预夹断。

## 2、 N沟道增强型MOS管工作原理

## 3)、当v<sub>GS</sub>>V<sub>TN</sub>时， $\nu _ { \mathrm { D S } }$ 加正向电压

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/a02d0109fd67adb7946b5b78a28e55e260caedb8a8c87d4e587600bc00df603c.jpg)


在v<sub>DS</sub>>v<sub>GS</sub>－V<sub>TN</sub>时，沟道夹断区延长，i<sub>D</sub>达到最大且恒定，管子进入饱和区。

饱和区又称恒流区、放大区。


N沟道增强型MOS管工作过程的动画演示：


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/0aa033d800b2239753a313992a0a43333dab52d3203f36b640d7ae0904f03d66.jpg)


## 以上分析可知

沟道中只有一种类型的载流子参与导电，所以场效应管也称为单极型三极管。

 MOSFET的栅极是绝缘的，所以 $\mathbf { \boldsymbol { i } } _ { \mathbf { \mathrm { { G } } } } { \approx } \mathbf { \boldsymbol { 0 } } ,$ 输入电阻很高。

 MOSFET是电压控制电流器件（VCCS）， $i _ { \mathbf { D } }$ 受 $\pmb { \nu } _ { \mathbf { G S } } ^ { \phantom { \dagger } }$ 控制。

 只有当 $\nu _ { \mathrm { G S } } { > } V _ { \mathrm { T N } }$ 时，增强型MOSFET的d、s间才能导通。

 预夹断前 $\mathbf { i _ { D } }$ 与 $\bf { \dot { \nu } _ { p s } }$ 呈近似线性关系；预夹断后， $i _ { \mathbf { D } }$ 趋于饱和。

## 3、MOS管的I-V 特性曲线及大信号特性方程

## （1）输出特性及大信号特性方程

$$
i _ {\mathrm{D}} = f (v _ {\mathrm{DS}}) \bigg | _ {v _ {\mathrm{GS}} = \mathrm{const.}}
$$

 截止区

当 $\nu _ { \mathrm { G S } } < V _ { \mathrm { T N } }$ 时，导电沟道尚未形成， $i _ { \mathrm { { D } } } = 0 ,$ 为截止工作状态。


预夹断临界点轨迹


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/4538e56ab52d1033aed9183897c7022050c5121624cc3530345d0af31c03fdc6.jpg)


## 3、MOS管的I-V 特性曲线及大信号特性方程

## （1）输出特性及大信号特性方程

$$
i _ {\mathrm{D}} = f (v _ {\mathrm{DS}}) \bigg | _ {v _ {\mathrm{GS}} = \mathrm{const.}}
$$

可变电阻区

$$
v _ {\mathrm{DS}} <   \left(v _ {\mathrm{GS}} - V _ {\mathrm{TN}}\right)
$$

$$
\boldsymbol {i} _ {\mathrm{D}} = \boldsymbol {K} _ {\mathrm{n}} [ 2 (v _ {\mathrm{GS}} - V _ {\mathrm{TN}}) v _ {\mathrm{DS}} - v _ {\mathrm{DS}} ^ {2} ]
$$

由于 $\bf { \Delta } \psi _ { D S }$ 较小，可近似为

$$
i _ {\mathrm{D}} \approx 2 K _ {\mathrm{n}} (v _ {\mathrm{GS}} - V _ {\mathrm{TN}}) v _ {\mathrm{DS}}
$$

$$
r _ {\mathrm{dso}} = \frac {d v _ {\mathrm{DS}}}{d i _ {\mathrm{D}}} \Bigg | _ {v _ {\mathrm{GS}} = \text {常数}} = \frac {1}{2 K _ {\mathrm{n}} (v _ {\mathrm{GS}} - V _ {\mathrm{TN}})}
$$


预夹断临界点轨迹


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/003cf2fb630a45fb16bfe7702be7d5a7083dee8b64c806d3dc311cc82c87ac8f.jpg)


$$
\nu_ {\mathrm{GS}}
$$

## 3、MOS管的I-V 特性曲线及大信号特性方程

（1）输出特性及大信号特性方程

饱和区（恒流区又称放大区）

$$
v _ {\mathrm{GS}} > V _ {\mathrm{TN}}, \text {且} v _ {\mathrm{DS}} \geq \left(v _ {\mathrm{GS}} - V _ {\mathrm{TN}}\right)
$$

I-V 特性：

$$
\boldsymbol {i} _ {\mathrm{D}} = K _ {\mathrm{n}} (\boldsymbol {v} _ {\mathrm{GS}} - \boldsymbol {V} _ {\mathrm{TN}}) ^ {2}
$$

$$
= K _ {\mathrm{n}} V _ {\mathrm{TN}} ^ {2} \left(\frac {v _ {\mathrm{GS}}}{V _ {\mathrm{TN}}} - 1\right) ^ {2}
$$

$$
= I _ {\mathrm{DO}} (\frac {v _ {\mathrm{GS}}}{V _ {\mathrm{TN}}} - 1) ^ {2}
$$

$I _ { \mathrm { D } 0 } = K _ { \mathrm { n } } V _ { \mathrm { T N } } ^ { 2 }$ $\sharp \nu _ { \mathrm { G S } } = 2 V _ { \mathrm { T N } }$ 时的 $i _ { \mathbf { D } }$ 


预夹断临界点轨迹


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/a4ff51287bcfa6890ae9b4a8c7deb5c2c1a23591fcf83744dc8ef117148480fa.jpg)


必须让FET工作在饱和区（放大区）才有放大作用。


（2）转移特性


## 3、MOS管的I-V 特性曲线及大信号特性方程

$$
i _ {\mathrm{D}} = f (v _ {\mathrm{GS}}) \bigg | _ {v _ {\mathrm{DS}} = \mathrm{const.}}
$$

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/bb181e079ee3b992d98355b4ed2a22951d9c55eec9d4fb37a03e8d5a2f2c7ba1.jpg)



预夹断临界点轨迹


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/2bb38ed5a45282140660f0304fb50cd51789f16cab5fbb960112eac46ce8a78a.jpg)



在饱和区， $i _ { \mathbf { D } }$ 受 $\mathbf { \Delta } \mathbf { \nu } _ { \mathbf { G S } } \mathbf { i }$ 控制


## N沟道 MOSFET

结构示意图和符号

SO 绝缘层中掺有正离子

P型衬底预埋了N型导电沟道

N沟道耗尽型

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/0ddb6f1f512dfeb1885b25e86edc3024a5b497756c4d09668f472881cc75cb00.jpg)


## N沟道 MOSFET工作原理

由于耗尽型场效应管预埋了导电沟道，所以在 $\mathbf { \partial } _ { \mathbf { V _ { G S } } } = \mathbf { 0 }$ 时，若漏–源之间加上一定的电压 $\nu _ { \mathrm { D S } }$ ，也会有漏极电流 $i _ { \mathbf { D } }$ 产生。

此时的漏极电流用 $\mathbf { I _ { D S S } }$ 表示，称为饱和漏极电流

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/20a18b4ca3ecd2c4ca57d41e7f7884687ed1515723dc300ec75babe1e32c96a9.jpg)



P型衬底


$\yen 123$ 0时，使导电沟道变宽，i增大；

$\yen 123$ 时，使导电沟道变窄，i减小； $\yen 123$ 达到一定负值时，沟道消失， $\dot { \pmb { l } } _ { \mathbf { D } } { = } \mathbf { 0 }$ 

此时的 $\nu _ { \textrm { G S } }$ 称为夹断电压$\mathrm { \overline { { P _ { G S ( o f f ) } } } ( \overline { { V _ { P N } } } ) _ { o } }$ 

## N沟道 MOSFET

## 特性曲线及大信号特性方程

（N沟道增强型）

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/0a8901c22bdcdea2f8529ae7d022cf4edf0514c876afd04e0bd356ac95c137b3.jpg)


P沟道耗尽型

## P沟道MOSFET

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/9b0dc6940264c67cab3bb0431f15095bff7c517a1a6d418659e7deb68a95d620.jpg)


## 不同MOS管的符号

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/2f5cefe8f1345358024e4c461afa93da727e1d1d713c795a9b9bc15eab523c30.jpg)


虚线表示增强型

P沟道耗尽型实线表示耗尽型

衬底的箭头方向表明了场效应管是N沟道还是P沟道：箭头向里是N沟道，箭头向外是P沟道。

PMOS 

NMOS 

## 4、 MOS管开关电路

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/bc81fd5479a505185ff0703b1be86c5c6796c1060d4eca7f52bd1b8bb2fdd09f.jpg)


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/bd60b90181dab27930e090b0db2b3535b640c03653409bcf4f7bad167ab81225.jpg)


NMOS: V<sub>T</sub>>0 

$\yen 10$ 管截止

$\equiv _ { \mathrm { l o } _ { \mathrm { G S } } \geq \mathrm { V } _ { \mathrm { T } } : \mathrm { M } \mathbf { O } \mathbf { S } }$ 管导通

PMOS: V<sub>T</sub><0 

$\yen 123,456$ 管截止

$\equiv \mathrm { I } \mathbf { 0 } _ { \mathbf { G S } } \leq \mathbf { V } _ { \mathbf { T } } : ~ \mathbf { M } \mathbf { O } \mathbf { S }$ 管导通

## 4、 MOS管开关电路

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/1a8ac61661c35b8d5fb6341cefc87dda29cb3ec5ac7bb8c5ff19841875194da5.jpg)


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/7b409c9694a17003d9a0467ccb59e4e1fd620ef3303209c0f250f1b275521efd.jpg)


$\ Y q$ : MOS管截止，输出高电平

$\ Y _ { I } > V _ { T }$ ：MOS管工作在可变电阻区，输出低电平

## 4、 MOS管开关电路

当 ${ \pmb { v } } _ { I }$ 为低电平时：

MOS管截止，相当于开关“断开”，输出为高电平。

当 $\mathbf { \delta } \mathbf { \cdot } \mathbf { \delta }$ 为高电平时：

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/1a56d7018f750084768ea45871535c310fc746dfc36ee19a6aadf76c44879a59.jpg)



(a)


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/8b606bf66f9977417d2d2d9df597cfb8492e59328c2cdbf4ba5765453f25d1e9.jpg)



(b)


MOS管工作在可变电阻区，相当于开关“闭合”，输出为低电平。

MOS管相当于一个由 $\nu _ { \mathrm { G S } } ^ { \mathrm { } } ,$ 控制的无触点开关。

## 5、 MOS管开关电路的动态特性

由于MOS管栅极、漏极与衬底间电容，栅极与漏极之间的电容存在，电路在状态转换之间有电容充、放电过程。

 输出波形上升沿、下降沿变得缓慢。

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/ebe795e91e2937b7aa4df6771541edbde732fcfc151d1c1e5f8455cd58fc015f.jpg)


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/74886a1e861ec90b69fd3f7df7e768f348b8c1eff38b7c350df29d72f104b641.jpg)


## 2.2 CMOS 反相器

1、工作原理 $V _ { \mathrm { { I N } } } = 2 \mathrm { { V } } = V _ { \mathrm { { I P } } } = - 2 \mathrm { { V } } = V _ { \mathrm { { I N } } } \geq ( V _ { \mathrm { { I N } } } + V _ { \mathrm { { I P } } } )$ 

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/f5bce03cccb689ef87defa78c8384a472e21cd5931009b6760c9e42c02887250.jpg)


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/fc8ac34aa524259546757d63ff3e7f40218102e6042655c93b885ae56d982764.jpg)



逻辑真值表


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/b9f22df21660c2d78344fd3a039c7862f6795ab929b1f80605862083c52c9df3.jpg)



逻辑图



逻辑表达式


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/dd9a2e7e0a29453c369d0075e50411531448ee186efcda14d64755d9fc8ab8f2.jpg)


## CMOS反相器的重要特点：

 v 是高电平还是低电平， $T _ { N }$ 和 $T _ { P }$ 中总是一个导通而另个截止。CMOS反相器的静态功耗几乎为零。

 MOS管导通电阻低，截止电阻高。使充、放电时间常数小，开关速度更快，具有更强的带负载能力。

 MOS管的， ${ \cal I } _ { \mathrm { G } } { \approx } \mathbf { 0 } ,$ 输入电阻高。理论上可以带任意同类门，但负载门输入杂散电容会影响开关速度。

## 2、电压传输特性和电流传输特性

电压传输特性 $\nu _ { 0 } = f ( \nu _ { \mathrm { { I } } } )$ 电流传输特性 $i _ { \mathrm { { D } } } = f ( \nu _ { \mathrm { { I } } } )$ 

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/e321782d5b0ef40c14799d072fac825e44cab8d2ed26e4fc098c2800a3913fc5.jpg)


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/12eaf8bc4882e3ed2c371fcda1772ad7b08b5b467a0f4b5c6690d8307d9a5dda.jpg)


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/be1f869d561264284ac6c97924896e6b553ed004c6bac11eeec6304feee90d0f.jpg)


## 3、输入逻辑电平和输出逻辑电平

## 4、CMOS反相器的工作速度

## 带电容负载

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/681963a7e028b5df498af454f7c0b7c6b3f9e7f454dbf28aca76ed79254abc97.jpg)


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/5d354af4a00f03f315a7d96d63641da721f62b815c71c06df07c9c0eff94e0a6.jpg)


在由于电路具有互补对称的性质，它的开通时间与关闭时间是相等的。平均延迟时间小于 $1 0 n s _ { \circ }$ 

与非门

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/f107dc077935d417930ea4735ebfd340140074e91b931b8dabdd6d63c32782fe.jpg)


## 2.3 其他基本CMOS 逻辑门电路

## 1、 CMOS 与非门

$$
V _ {\mathrm{TN}} = 2 \mathrm{V} \quad V _ {\mathrm{TP}} = - 2 \mathrm{V}
$$


(a) 电路结构



(b) 工作原理


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/65b4175a2c1e9c3e8c8f1ef76a5d221527c98077240984afb9a3c41c6b5bb1f2.jpg)



N输入的与非门的电路?


输入端增加有什么问题?

## 2、CMOS 或非门

$$
V _ {\mathrm{TN}} = 2 \mathrm{V} \quad V _ {\mathrm{TP}} = - 2 \mathrm{V}
$$

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/c538d1322e7d5a4a992f795f9761fe3932972420a77393c3b7b1822a256a1676.jpg)


截止 导通 截止 导通

导通 导通截止 截止 0

导通 导通截止 截止 0

导通 截止 截止导通 0


N输入的或非门的电路的结构?



输入端增加有什么问题?



或非门


$$
L = A + B
$$

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/7d3e734f159726f42ba7abe2da48de40e125609fb3a4da8665c5ad2070160cc9.jpg)


## CMOS门一般结构

P管阵列与N管阵列对偶：串联—并联，若一阵列是串联，则另一阵列必定是并联。

与：N阵列串，对应P阵列并或：N阵列并，对应P阵列串

inputs 

N型阵列和P型阵列接同一个输入信号。

NMOS阵列是原量控制(高电平导通)，PMOS阵列是非量控制(低电平导通)；

电路中PMOS管的数目与NMOS管的数目相同。

如果输入变量共有k个，则总共需要2k个晶体管，形成一种全互补电路。

pullup network 

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/fba648407e0b4aef168de112e61e8483f208e1e8ff0fdf9416c4494055535bea.jpg)


pulldown network 

例：分析CMOS电路，说明其逻辑功能。

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/ad1563b1a53907ffae104781924dffb9a32396212f92a50773ce7a92b5366e3f.jpg)


$$
\begin{array}{r l} & L = A \cdot B + X \\ & = \overline {{A \cdot B + \overline {{A + B}}}} \\ & = \overline {{A \cdot B + \overline {{A}} \cdot \overline {{B}}}} \\ & = A \oplus B \end{array}
$$

异或门电路

## 2.4 CMOS传输门(双向模拟开关)

## 1、传输门的结构及工作原理

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/83e9fb47bd369feb00822b5b738038d4702f377190e603cf22be286b8b3f851e.jpg)


## 1、传输门的结构及工作原理

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/1be7e510dc4892e75ecc41058629f06e6e6729fd22701621b237d7419d43f0ec.jpg)


设 $V _ { \cdot \mathrm { { P } ^ { \circ } } } ( V _ { \cdot \mathrm { { P } } } | = 2 V , \frac { \gamma } { V } , V _ { \cdot \mathrm { { N } } } = 2 V ,$ ，

$\upsilon _ { \mathrm { I } }$ 的变化范围为0到+5V。

$$
C = 0 = 0 \mathrm{V}, \quad C = 1 = + 5 \mathrm{V}
$$

$$
1) \text {   当   } C = 0, \quad \overline {{C}} = 1 \text {   时   }
$$

$$
v _ {\mathrm{GSN}} = 0 \mathrm{V} - (0 \mathrm{V} \text {到} + 5 \mathrm{V}) = (0 \text {到} - 5) \mathrm{V}
$$

$\upsilon _ { \mathrm { G S N } } { < } \mathrm { V } _ { \mathrm { T N } } , \mathrm { T } _ { \mathrm { N } }$ 截止

$$
v _ {\mathrm{GSP}} = + 5 \mathrm{V} - (0 \mathrm{V} \text {到} + 5 \mathrm{V}) = (5 \text {到} 0) \mathrm{V}
$$

$v _ { \mathrm { G S P } } { > } 0 , \mathrm { T } _ { \mathrm { P } }$ 截止

开关断开，不能转送信号

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/a55c37055747085e97046ab7ec5cb1b857dfc650aec2b1f3e8e3b5f8183f10a8.jpg)


## 2) 当C=1， C = 0 时

$$
a 、 v _ {\mathrm{I}} = 0 \mathrm{V} \sim 3 \mathrm{V}
$$

$$
\upsilon_ {\mathrm{GSN}} = 5 \mathrm{V} - (0 \mathrm{V} \sim + 3 \mathrm{V}) = (5 \sim 2) \mathrm{V}
$$

$\mathrm { \Delta \ v _ { G S N } > V _ { T N } , \Delta T _ { N } }$ 导通

$$
b 、 v _ {\mathrm{I}} = 2 \mathrm{V} \sim 5 \mathrm{V}
$$

$$
\upsilon_ {\mathrm{GSP}} = 0 \mathrm{V} - (2 \mathrm{V} \sim + 5 \mathrm{V}) = - 2 \mathrm{V} \sim - 5 \mathrm{V}
$$

$\mathbf { \sigma } _ { \mathbf { U S P } } \mathbf { > | V _ { T } | , } \mathbf { T _ { P } }$ 导通

$$
C 、 v _ {\mathrm{I}} = 2 \mathrm{V} \sim 3 \mathrm{V}
$$

T<sub>N</sub>导通，T<sub>P</sub>导通

$$
\nu_ {o} = \nu_ {\mathrm{I}}
$$

## 2.4 CMOS传输门(双向模拟开关)

## 1、传输门的结构及工作原理

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/65fb1b7bede2c10710b084b933730742d670ebb435776ea46238146e9aa914ce.jpg)


## 2、传输门的应用

1) 传输门组成的异或门

$$
B = 0
$$

TG1断开, TG2导通

$$
L = A
$$

$$
B = 1
$$

TG1导通, TG2断开

$$
L = \overline {{A}}
$$

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/46605cd4613b2ebc9522f05098ae76f39518c7bdfe26862c8747b04177ad171c.jpg)


## 2、传输门的应用

2) 传输门组成的数据选择器

TG1导通, TG2断开

$$
L = X
$$

TG2导通, TG1断开

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/c0afa635282618d0561d4277cecd4bf5c2c12e519062684f9731869dbdba3861.jpg)


## 3、CMOS逻辑门电路的不同输出结构及参数

3.1 CMOS逻辑门电路的保护和缓冲电路

3.2 CMOS漏极开路和三态门电路

3.3 CMOS逻辑门电路的重要参数

## CMOS门一般结构

P管阵列与N管阵列对偶：串联—并联，若一阵列是串联，则另一阵列必定是并联。

与：N阵列串，对应P阵列并或：N阵列并，对应P阵列串

inputs 

N型阵列和P型阵列接同一个输入信号。

NMOS阵列是原量控制(高电平导通)，PMOS阵列是非量控制(低电平导通)；

电路中PMOS管的数目与NMOS管的数目相同。

如果输入变量共有k个，则总共需要2k个晶体管，形成一种全互补电路。

pullup network 

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/a5e2614d77f27fc3e90955faca89b5097723280ab361b01b1d03ac9b6ff174f4.jpg)


pulldown network 

## 3.1 输入保护电路和缓冲电路

采用缓冲电路能统一参数，使不同内部逻辑集成逻辑门电路具有相同的输入和输出特性。

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/e2345dc4ea8868780e433dfbe93f08087294dc612bc420629dced6453694cabb.jpg)


## 1、输入端保护电路:

二极管导通电压： $\scriptstyle \mathbf { p _ { D F } }$ 

D ---分布式二极管(i 大)

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/16a53bbaddd037ac7f8d64c947d9be6cfd0ed4eb0fd62108728c3b8ad0fdc821.jpg)


$$
(1) 0 <   v _ {\mathrm{I}} <   V _ {\mathrm{DD}} + v _ {\mathrm{DF}}
$$

$\mathbf { D } _ { 1 \bullet } \mathbf { \ D } _ { 2 } ^ { \phantom { } }$ 截止

$$
(2) v _ {\mathrm{I}} > V _ {\mathrm{DD}} + v _ {\mathrm{DF}}
$$

D<sub>1</sub>导通, $\mathbf { D } _ { 2 } ^ { - }$ 截止

$$
\nu_ {\mathrm{G}} = V _ {\mathrm{DD}} + \nu_ {\mathrm{DF}}
$$

(3) $ { \boldsymbol { \nu } } _ { \mathrm { { I } } } < -  { \boldsymbol { \nu } } _ { \mathrm { { D F } } }$ 

$\mathbf { D } _ { 2 } .$ 导通, $\mathbf { D } _ { 1 }$ 截止

$$
\nu_ {\mathrm{G}} = - \nu_ {\mathrm{DF}}
$$

当输入电压不在正常电压范围时，二极管导通，限制了电容两端电压的增加，保护了输入电路。

$R s$ 和MOS管的栅极电容组成积分网络，使输入信号的过冲电压延迟且衰减后到栅极。

## 2、CMOS逻辑门的缓冲电路

输入、输出端加了反相器作为缓冲电路，所以电路的逻辑功能也发生了变化。增加了缓冲器后的逻辑功能为与非功能

$$
L = A + B = A \cdot B
$$

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/4e00b2251c511827f420c44a747ae2a8291f34b46e8459b409dc57b62f6c2f2f.jpg)


## 3.2 CMOS漏极开路（OD）门和三态输出门电路

1、 CMOS漏极开路门

1) CMOS漏极开路门的提出

输出短接，在一定情

况下会产生低阻通路，大

电流有可能导致器件的损

毁，并且无法确定输出是

高电平还是低电平。

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/73c77e348e7588c7227992475fcbffcdb1487e56921120aa8da152046fdac16f.jpg)


## 2、漏极开路门的结构与逻辑符号

## 电路

逻辑符号

漏极开路输出

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/f7b908452fdbf7aa22206674e362372b939e7d28c81b9d8b1503b2881335d580.jpg)


(a) 工作时必须外接电源和电阻;

(b) 与非逻辑不变

(c) 可以实现线与功能;

## 漏极开路门输出连接

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/ffba8d90dd1c1eb4b14135b733a1b6734e9b1ff32f5a15e965f366cd22123529.jpg)


$$
L = A B \cdot C D = A B + C D
$$

## 2) 上拉电阻对OD门动态性能的影响

Rp的值愈小，负载电容的充电时间常数亦愈小，因而开关速度愈快。但功耗大，且可能使输出电流超过允许的最大值 $I _ { \mathrm { O L ( m a x ) } }$ 0

Rp的值大，可保证输出电流不能超过允许的最大值 $I _ { \mathrm { O L ( m a x ) } }$ <sub>、</sub>功耗小。但负载电容的充电时间常数亦愈大，开关速度因而愈慢。

## 电路带电容负载

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/3fc985da33e1201bd2206807f6ca6e251860e8e51510cf3559fee0a3a208cdb5.jpg)


$$
\mathrm{当} V _ {\mathrm{O}} = V _ {\mathrm{OL}}
$$

## 最不利的情况：

只有一个OD门导通，为保证低电平输出OD门的输出电流不能超过允许的最大值$I _ { \mathrm { O E ( m a x ) } } \mathrm { E } \mathrm { E } V _ { 0 } { = } V _ { \mathrm { O E ( m a x ) } } \mathrm { , ~ } R _ { \mathrm { P } } \mathrm { \Delta } \sqrt { \mathrm { ~ \Omega ~ } }$ 能太小。

$$
I _ {\mathrm{OL} (m a x)} = \frac {V _ {\mathrm{DD}} - V _ {\mathrm{OL} (m a x)}}{R _ {\mathrm{p} (m i n)}} + I _ {\mathrm{IL(total)}}
$$

$$
R _ {\mathrm{p} (m i n)} = \frac {V _ {\mathrm{DD}} - V _ {\mathrm{OL} (m a x)}}{I _ {\mathrm{OL} (m a x)} - I _ {\mathrm{IL(total)}}}
$$

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/d9e207256cb08e960e1e6dab02f4ccf5e28ecf068e6dd97445d69ac913eca3ee.jpg)


$$
\text {当} V _ {\mathrm{O}} = V _ {\mathrm{OH}}
$$

为使得高电平不低于规定的 $V _ { \mathrm { H } }$ 的最小值，则 $R _ { \mathbf { p } }$ 的选择不能过大。

$R _ { \mathbf { p } }$ 的最大值 $R _ { \mathrm { p ( m a x ) } } :$ ：

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/17831ad68236ea87f76cff85d205b1ba2f1af044fe46b488e69ae21ca9697237.jpg)


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/53c532f5e98d7f736acd9396f5462e93a5642397eea80342bd53ba99ededcf62.jpg)


## 2、三态(TSL)输出门电路

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/0c9c858bfd4704115682fef653f95cef8b685229ea1020daacc3b02ec094dccc.jpg)


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/f608c497fcbc687175554570311fadc8134df9a129b5966b0f73e6b7cd1f6e46.jpg)


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/85373464e42d3954a7787b9a473af6ec1a58b9961234afefc42e951420e5089c.jpg)


逻辑功能：高电平有效的同相逻辑门

## 三态门电路的应用


数据总线


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/129b4311a8bd886c22e78d5de7a4ac178d200a59ab19251f890d47cf12543be7.jpg)


任何时刻只能有一个门的使能端为有效，其他门输出高阻

## 3.3 CMOS逻辑门电路的重要参数

## 1、输入和输出的高、低电平

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/5b5c3da1f1feb96b8aae6f0b39904311fa9342e0cb01579cc4be08731454971f.jpg)


## 1、输入和输出的高、低电平

<table><tr><td>类型参数/单位</td><td>4000<eq>\left( \begin{array}{l}V_{\text{DD}} = 5\text{V}\\I_{\text{O}} = 1\text{mA}\end{array} \right)</eq></td><td>74HC<eq>\left( \begin{array}{l}V_{\text{DD}} = 5\text{V}\\I_{\text{O}} = 0.02\text{mA}\end{array} \right)</eq></td><td>74HCT<eq>\left( \begin{array}{l}V_{\text{DD}} = 5\text{V}\\I_{\text{O}} = 0.02\text{mA}\end{array} \right)</eq></td><td>74LVC<eq>\left( \begin{array}{l}V_{\text{DD}} = 3.3\text{V}\\I_{\text{O}} = 0.1\text{mA}\end{array} \right)</eq></td><td>74AUC<eq>\left( \begin{array}{l}V_{\text{DD}} = 1.8\text{V}\\I_{\text{O}} = 0.1\text{mA}\end{array} \right)</eq></td></tr><tr><td><eq>V_{\text{IL(max)}}/\text{V}</eq></td><td>1.0</td><td>1.5</td><td>0.8</td><td>0.8</td><td>0.6</td></tr><tr><td><eq>V_{\text{OL(max)}}/\text{V}</eq></td><td>0.05</td><td>0.1</td><td>0.1</td><td>0.2</td><td>0.2</td></tr><tr><td><eq>V_{\text{IH(min)}}/\text{V}</eq></td><td>4.0</td><td>3.5</td><td>2.0</td><td>2.0</td><td>1.2</td></tr><tr><td><eq>V_{\text{OH(min)}}/\text{V}</eq></td><td>4.95</td><td>4.9</td><td>4.9</td><td>3.1</td><td>1.7</td></tr><tr><td>高电平噪声容限(<eq>V_{\text{NH}}/\text{V}</eq>)</td><td>0.95</td><td>1.4</td><td>2.9</td><td>1.1</td><td>0.5</td></tr><tr><td>低电平噪声容限(<eq>V_{\text{NL}}/\text{V}</eq>)</td><td>0.95</td><td>1.4</td><td>0.7</td><td>0.6</td><td>0.4</td></tr></table>

$\mathbf { G } _ { 2 } \mid \big ] \mid v _ { \mathrm { I } }$ 范围

## 2、 噪声容限

在保证输出电平不变的条件下，输入电平允许波动的范围。它

表示门电路的抗干扰能力

负载门输入高电平时的噪声容限：

$V _ { \mathbf { N H } }$ —当前级门输出高电平的最v<sub>O</sub>小值时允许负向噪声电压的最大值。

$$
V _ {\mathrm{NH}} = V _ {\mathrm{OH(min)}} - V _ {\mathrm{IH(min)}}
$$

负载门输入低电平时的噪声容限：

$V _ { \mathbf { N } }$ 当前级门输出低电平的最大值时允许正向噪声电压的最大值

$$
V _ {\mathrm{NL}} = V _ {\mathrm{IL} (\max)} - V _ {\mathrm{OL} (\max)}
$$

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/fd03b5844f6d159413b464ac286c531393933863a9cd144f13f36a338dbe721e.jpg)


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/4ac2da54757f8fdfbfb083551b5feb2aa83235587a9ec20c562b934758884cf6.jpg)



$\mathrm { G } _ { 1 } \dot { | } \bigtriangledown v _ { 0 }$ 范围


## 3、传输延迟时间

传输延迟时间是表征门电路开关速度的参数，它说明门电路在输入脉冲波形的作用下，其输出波形相对于输入波形延迟了多长的时间。

传输延迟时间与电源电压 $\bf V _ { D D }$ 及负载电容大小有关。

表中为各个非门的参数。

<table><tr><td>类型参数</td><td>74HC<eq>V_{DD}=5V</eq></td><td>74AHC<eq>V_{DD}=5V</eq></td><td>74LVC<eq>V_{DD}=3.3V</eq></td><td>74AUC<eq>V_{DD}=1.8V</eq></td></tr><tr><td><eq>t_{PLH}</eq>或<eq>t_{PHL}(ns)</eq></td><td>6</td><td>3.8</td><td>2.5</td><td>0.8</td></tr></table>

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/8dc21715bf16a479677309e056231c5b4dd88fd469cdde5235333ddf9f32dc0f.jpg)


## 4、 功耗

静态功耗：指的是当电路没有状态转换时的功耗，即门电路空载时电源总电流 $I _ { \mathbf { D } }$ 与电源电压 $V _ { \mathbf { D } \mathbf { D } }$ 的乘积。

动态功耗：指的是电路在输出状态转换时的功耗，

对于TTL门电路来说，静态功耗是主要的。

CMOS电路的静态功耗非常低，CMOS门电路有动态功耗

5、延时-功耗积

是速度功耗综合性的指标.延时-功耗积，用符号DP表示。

几种CMOS系列非门的DP见下页。

6、扇入与扇出数

扇入数：取决于逻辑门的输入端的个数。

## 几种CMOS系列非门的DP性能比较

<table><tr><td>系列参数/单位</td><td>74HC04(<eq>V_{DD}</eq>=5V)</td><td>74AHC04(<eq>V_{DD}</eq>=5V)</td><td>74LVC04(<eq>V_{DD}</eq>=3.3V)</td><td>74AUC04(<eq>V_{DD}</eq>=1.8V)</td></tr><tr><td>功耗电容<eq>C_{PD}</eq>/pF</td><td>21</td><td>12</td><td>8</td><td>17</td></tr><tr><td>传输延迟时间<eq>t_{pd}</eq>/ns(<eq>C_L</eq>=15pF)</td><td>6</td><td>3.8</td><td>2.5</td><td>0.8</td></tr><tr><td>功耗<eq>P_D</eq>/mW(10MHz)</td><td>9</td><td>6.8</td><td>2.5</td><td>1</td></tr><tr><td>延时功耗积DP/pJ</td><td>54</td><td>25.84</td><td>6.25</td><td>0.8</td></tr></table>

## 扇出数：是指其在正常工作情况下，所能带同类门电路的最大数目。

## (a) 带拉电流负载

当负载门的个数增加时，总的拉电流将增加，会引起输出高电压的降低。但不得低于输出高电平的下限值，这就限制了负载门的个数。 I<sub>OH</sub>

高电平扇出数:

$$
N _ {\mathrm{OH}} = \frac {I _ {\mathrm{OH}} (\text {驱动门})}{I _ {\mathrm{IH}} (\text {负载门})}
$$

$I _ { \mathrm { O H } } \colon$ 驱动门的输出端为高电平电流$I _ { \mathrm { I H } }$ : 负载门的输入电流为。

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/955c2060af79769891a4703d1fbb387efbd0eb1b6582d5535af3c0f32c0eccac.jpg)


## (b) 带灌电流负载

当负载门的个数增加时，总的灌电流 $I _ { \mathbf { O L } }$ 将增加，同时也将引起输出低电压 $V _ { \mathbf { O L } }$ 的升高。当输出为低电平，并且保证不超过输出低电平的上限值。

$$
N _ {\mathrm{OL}} = \frac {I _ {\mathrm{OL}} (\text {驱动门})}{I _ {\mathrm{IL}} (\text {负载门})}
$$

$I _ { \mathrm { o L } } \colon$ 驱动门的输出端为低电平电流

$I _ { \mathrm { { I L } } } \colon$ 负载门输入端电流之和

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/74e0af49ee69bd1d91d7ef308d13ebb6e659888383d862b91620febc6b388800.jpg)


5 TTL逻辑门电路
5.1 BJT的开关特性
5.2 TTL反相器的基本电路
5.3 改进型TTL门电路

## 5.1 BJT的开关特性

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/6e320bc69bdb808116b0724716ca470e74c6d8bf97334842cac9b5d2251959c8.jpg)


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/5a4e9af7e73ebaf22efafbb69e8c1f81349ea29b1066ede9319ebf66379a7b13.jpg)


$\scriptstyle \pmb { \nu } _ { \mathbf { I } } = \mathbf { 0 } \mathbf { V }$ 时: $i _ { \mathrm { B } } { \approx } 0$ $i _ { \mathrm { { C } } } { \approx } 0 , \quad \nu _ { 0 } { = } V _ { \mathrm { { C E } } } { \approx } V _ { \mathrm { { C C } } } , \quad \mathrm { { c } } .$ e极之间近似于开路。

$\scriptstyle \nu _ { \mathrm { I } } = 5 \mathbf { V }$ 时: $i _ { \mathrm { B } } { \approx } i _ { \mathrm { B S } } , ~ \nu _ { 0 } { = } V _ { \mathrm { C E } } { \approx } 0 . 2 V ,$ c、e极之间近似于短路。

BJT相当于受 $| \nu _ { \mathrm { I } } |$ 控制的电子开关。

BJT的开关时间

BJT饱和与截止两种状态的相

互转换需要一定的时间才能完成。

从截止到导通

开通时间 $\lvert t _ { \mathrm { o n } } ( = t _ { \mathrm { d } } + t _ { \mathrm { r } } )$ 

从导通到截止

关闭时间 $\mathbf { \sigma } _ { \mathrm { t _ { o f f } } } ( = t _ { s } { + } t _ { \mathrm { f } } )$ 

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/63eb0718ac8903078a28ee5b6407e6ecd77d516e8d85ad35fa4de08c2608269b.jpg)


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/f07e48fc67c458a7c71da12088a8753e2e4b65559dd8d796f433968909264d91.jpg)


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/d6d373d596fe7f7f3217640e9125484c0bbf227381d25e51b837651d6a7ab6d7.jpg)



(c)


## BJT的开关时间

若带电容负载

$\mathbf { C _ { L } }$ 的充、放电过程均需经历定的时间，必然会增加输出电压 $\scriptstyle { \boldsymbol { v _ { 0 } } }$ 波形的上升时间和下降时间，导致基本的BJT反相器的开关速度不高。

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/c9c88f5224f31cfcc7b3fc94889ea5beafc94af94599af545095146caab31fb0.jpg)


故需设计有较快开关速度的实用型TTL门电路。

## 5.2TTL反相器的基本电路

## 1、电路组成

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/094a080b59adadc8a9c9e7ae0c21b7058cad30809bedc92b206b46398e09b254.jpg)


## 2、TTL反相器的工作原理（逻辑关系、性能改善）

(1) 当输入为低电平 $( \upsilon _ { \mathrm { I } } = 0 . 2 \ : \mathrm { V } )$ ）

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/f7497675c371b2fa60b7574f17cafdb9e7024ef384f88b4e1a5c7b85f35f5153.jpg)


$\mathbf { T _ { 1 } }$ 深度饱和, $V _ { \mathrm { B I } } { = } 0 . 9 \mathrm { V }$ 

要使 $\mathrm { T } _ { 2 } \cdot \mathrm { T } _ { 3 }$ 导通则要求，

$$
V _ {\mathrm{B1}} = 2. 1 \mathrm{V}
$$

$\mathbf { T } _ { 2 } , \mathbf { T } _ { 3 }$ 截止， $\mathrm { { T _ { 4 \cdot } } }$ D导通

$$
\nu_ {\mathrm{O}} = \nu_ {\mathrm{B4}} - \nu_ {\mathrm{BE4}} - \nu_ {\mathrm{D}} =
$$

$$
(5 - 0. 7 - 0. 7) \mathrm{V} = 3. 6 \mathrm{V}
$$

<table><tr><td>输入</td><td><eq>T_1</eq></td><td><eq>T_2</eq></td><td><eq>T_3</eq></td><td><eq>D_4</eq></td><td><eq>T_4</eq></td><td>输出</td></tr><tr><td>低电平</td><td>饱和</td><td>截止</td><td>截止</td><td>导通</td><td>导通</td><td>高电平</td></tr></table>

(1) 当输入为高电平 $( \mathcal { V } _ { \mathrm { I } } { = } 3 . 6 \ : \mathrm { V } )$ 

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/44527f1814347b37525eb54e3a8a0e2027d75cdce2306045044e5de8266a69ec.jpg)


$\mathbf { T } _ { 2 } \mathbf { \hat { \Omega } } \mathbf { \Sigma } \mathbf { T } _ { 3 }$ 饱和导通

$\mathbf { T _ { i } } \mathbf { : }$ 倒置的放大状态。

$\mathbf { T _ { 4 } } ^ { - }$ 和D截止。

使输出为低电平。

$$
v _ {\mathrm{O}} = v _ {\mathrm{C3}} = V _ {\mathrm{CES3}} = 0. 2 \mathrm{V}
$$

## 2、TTL反相器的工作原理

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/798799de9646156d3dcc549dacd59c08c56717a5434dbc09ec86199ac7f1e6a0.jpg)



逻辑真值表


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/05bc89696183646ec22d3167db3b88968dfd8eb00dd8a9684ee55d74a809d9c8.jpg)


$$
L = A
$$

## 5.3改进型TTL门电路-抗饱和TTL门电路

采用肖特基势垒二极管SBD 限制BJT导通时的饱和深度。

SBD导通电压为0.4V。使BJT的c、e间正偏电压钳位在

0.4V，而不进入深度饱和。

1、肖特基TTL反相器电路如图所示。

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/0dae169cc4bd60e2056bc7bed8fce7c7dd67113bbf3202495e548ab72f22876b.jpg)


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/942039869fe392eecbc6361055a3e7864e106b601cb81306698d539ef8d44b45.jpg)


## 2、其他TTL门电路

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/994c2102866449c7f2939d9280603a3934c7dc9b85041fcce4574ba2fbc2a08c.jpg)



与非门


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/6a23b0dd3cb5d59bf6fceb059e60fb449ddf46bcd2d9df9174dc1dccec8bce19.jpg)



或非门


8 逻辑门电路使用中的几个实际问题
8.1 各种门电路之间的接口问题
8.2 门电路带负载时的接口问题
8.3 抗干扰措施
8.4 CMOS小逻辑和宽总线系列

## 8.1 各种门电路之间的接口问题

在数字电路或系统的设计中，往往将不同电源电压的MOS系列（或CMOS和TTL）两种器件混合使用，以满足综合要求。由于每种器件的电压和电流参数各不相同，因而在这两种器件连接时，要满足驱动器件和负载器件以下条件：

1) 门电路的输入或输出电压必须处在手册规定的极值之内。

2) 驱动器件的输出电压必须处在负载器件所要求的输入电压范围，包括高、低电压值（属于电压兼容性的问题）。

3) 驱动器件必须对负载器件提供足够大的拉电流和灌电流属于门电路的扇出数问题）；

## 1、 各种门电路输入或输出电压的极值

(1)、输入电压极值 $V _ { \mathrm { I ( m a x ) } }$ 和 $V _ { \mathrm { H } \mathrm { m i n } } )$ 有些逻辑门电路允许 $V _ { \mathrm { { I } } }$ 超过 $V _ { \mathbf { D } \mathbf { D } } .$ 有些不允许。$7 4 \mathbf { H } \mathbf { C }$ 系列最大输入 $V _ { \mathrm { I ( m a x ) } } { = } V _ { \mathrm { D D } } { + } 0 . 5 V$ ，V 被钳位，不能超过 $V _ { \mathbf { D 0 } \circ }$ 74AHC系列 $V _ { \mathrm { I ( m a x ) } } { = } 7 \mathrm { V } ,$ 采用 $V _ { \mathrm { D D } } { = } 3 . 3 \mathrm { V }$ 时，允许 $V _ { \mathrm { I } } { > } 3 . 3 \mathbf { V } _ { \mathrm { \ell } }$ 两系列 $V _ { \mathrm { I ( m i n ) } }$ 均为0V，考虑保护二极管作用， $V _ { \mathrm { I ( m i n ) } } { = } { - } 0 . 5 V _ { \mathrm { c } }$ 

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/7edac19c47be73b2d7e78f75132b8f2ccad0aa94f48e5ae49f78e83c56de5e4a.jpg)



74HC系列输入电路


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/2a505448d40bf15f2228cec800e43df8412bd620e0c4fb055e57c86cedc0e0ae.jpg)



74AHC 系列输入电路


## 1、各种门电路输入或输出电压的极值

(2) 输出电压极值 $V _ { \mathbf { O ( m a x ) } }$ 和 $V _ { \mathbf { O ( m i n ) } }$ 有些逻辑门电路允许 $V _ { 0 }$ 超过 $V _ { \mathbf { D } \mathbf { D } } .$ 有些不允许。74HC和AHC系列最大输入 $V _ { \mathrm { o ( m a x ) } } { = } V _ { \mathrm { D D } } { + } 0 . 5 V ,$ 不能超过 $V _ { \mathbf { D } \mathbf { D } }$ 74LVC系列 $V _ { \mathrm { O ( m a x ) } } { = } 6 . 5 \mathrm { V } .$ 。采用 $V _ { \mathrm { D D } } { = } 3 . 3 \mathrm { V }$ 时，允许 $V _ { \mathrm { o } } { > } 3 . 3 \mathrm { V } , \lambda$ 要小于6.5V即可。

驱动门G<sub>1</sub>

## 2、各种门电路电压兼容性和电流匹配性问题

负载器件所要求的输入电压

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/c8947fa819a7df966b174f2b80d061535169a5ab5a68e8cd7e8410ee04359e1f.jpg)


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/76d47a50037683d59069c71e4e8e7d28ce94b0635021534dc064e5c3d6554853.jpg)


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/9c163954ad2eb4411e8d77518c4bace4b1b1d3e56048bbd2c1fbc8522be9bf9d.jpg)


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/706e70a67e61377d39d2416de1069c997b8417c051b83e15029d7d388274ef60.jpg)


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/4c3c5ecc0bcb07f27b04ecd67879f9889e8a331d3356024ea07a53dea6087caf.jpg)



拉电流


## 对负载器件提供足够大的灌电流和拉电流

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/443d837994aeb0d7fc38fd3ace57503f7e96ed1895b5b65031eacb54109c1a9b.jpg)


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/b5132cc8141a6089476db45bcfca4ba7a76bffca804dc666dc3c9c65d160b599.jpg)


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/d5319b1cc019bf09e379aee0302eeaf7457df33bb87611c65d1cf083edefa409.jpg)


2、各种门电路电压兼容性和电流匹配性问题

驱动电路必须能为负载电路提供合乎相应标准的高、低电平

驱动电路必须能为负载电路提供足够的驱动电流

驱动电路 负载电路

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/b9079f0349451602bb0a2ca7fe23b3bb6b478aa4ceff87817c89c60abfd6474a.jpg)


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/c0771071abacef5131751e00a4829b41acc5f5285f8ba0a4ff601bc0d8cd574f.jpg)


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/ef5e47feebcf54a142fe100bd6f2b7a1262b4325e115ce60fc7f4646ea888bac.jpg)


5VCMOS系

（LVC、AUP、BiCMOS等系列）

（LVC、AUC、 AVC、 


图中给出了各个系列在给定电源电压下四个逻辑电平参数


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/89cc50f09397a49f09314bffae2d67cbffc21d613aa166abcaf947127be8662b.jpg)


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/d28498c0e46129c46225159e19cf75e6135f812bdbf735ee28665b55de4899b3.jpg)


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/d0c141a00a739c07a0d9bc26f6bff0f1ac5d95d655aa388336cf80729ad85183.jpg)


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/4c728bbe2ddaa7d373d434fe368fba6d46904b1a6fe57c21d06e53c2f3f1bd68.jpg)


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/75c7bc5af0c0527ee708c0f1e55b6eb8870ae59e630c9b73d41fa68b14ae660a.jpg)



1.8VCMOS系



（与2.5VCMOS系列相同）


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/0f17d1bf27e2256c8308a4c259d29fea14f43312c400fd66ed799fe7a41b42b6.jpg)



1.5VCMOS系


## 3、5V CMOS门驱动3.3V CMOS门

已知：5VCMOS门系列 $\mathrm { V } _ { \mathbf { O H } \mathbf { \Lambda } ( \operatorname* { m i n } ) } { = } 4 . 4 \mathrm { V }$ V<sub>OL(max)</sub> =0.5V

$$
\mathrm{I} _ {\mathrm{OL} (\max)} = 2 0 \mu \mathrm{A}
$$

$$
\mathrm{I} _ {\mathrm{OH} (\max)} = - 2 0 \mu \mathrm{A}
$$

3.3V CMOS门系列

$$
\mathrm{V} _ {\mathrm{IH(min)}} = 2 \mathrm{V}
$$

$$
\mathrm{V} _ {\mathrm{IL(max)}} = 0. 8 \mathrm{V}
$$

$$
I _ {I H (m a x)} = 5 \mu A
$$

$$
I _ {I L (m a x)} = - 5 \mu A,
$$

输出、输入电压

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/f3674b34e50ab0cdfb91e66f5698b07f0373214a81f035abaea1103799dea4bd.jpg)


$$
V _ {O L (m a x)} \leq V _ {I L (m a x)}
$$

当负载门个数n小于≤4

带拉电流负载

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/5662155a758ed83f0d20dd153824d908f33b9f561e4bec66f33d74a8ca8d8487.jpg)


带灌电流负载

## 4. 3.3V CMOS门驱动5V CMOS门

已知：3.3V CMOS门系列 $V _ { \mathbf { O H } \mathbf { \Lambda } ( \mathbf { m i n } ) } { = } 2 . 4 V$ $\mathrm { V } _ { \mathbf { O L } ( \mathbf { m a x } ) } { = } 0 . 4 \mathrm { V }$ 

$$
\mathrm{I} _ {\mathrm{OL} (\max)} = 0. 1 \mathrm{mA} \quad \mathrm{I} _ {\mathrm{OH} (\max)} = - 0. 1 \mathrm{mA}
$$

5V CMOS门系列

$$
\mathrm{V} _ {\mathrm{IH(min)}} = 3. 5 \mathrm{V}
$$

$$
\mathrm{V} _ {\mathrm{IL(max)}} = 1. 5 \mathrm{V}
$$

$$
\mathrm{I} _ {\mathrm{IH} (\max)} = 5 \mu \mathrm{A}
$$

$$
I _ {I L (m a x)} = - 5 \mu A,
$$

式2、3、4、都能满足，但式1 $\mathbf { V _ { O H ( m i n ) } } \geq \mathbf { V _ { H ( m i n ) } }$ 不满足采用外接上拉电阻。 +3.3V

$$
V _ {\mathrm{OH}} = V _ {D D} - R _ {P} (I _ {\mathrm{O}} + \mathbf {n} I _ {\mathrm{IH}})
$$

（I ：驱动门输出级截止管的漏电流）

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/409d1c38baac3488c84daa15a5dda16a77cb1182e70a35d1a034693b138f2059.jpg)


## 5. 低电压CMOS电路之间的接口

不同系列逻辑电路之间接口，通常采用专门的逻辑电平转换器，如图所示。 $V _ { \mathbf { D } \mathbf { D } \mathbf { A } }$ 和 $V _ { \mathbf { D _ { \mathbf { 0 } \mathbf {  B } } } }$ 分别为两种系列逻辑电路的电源电压。

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/3ca9c36292f5fecd4c074dde62d219b627f8f6595baa6e17858f95e4d406563c.jpg)


## 8.2 门电路带负载时的接口电路

1、用门电路直接驱动显示器件

门电路的输入为低电平，输出为高电平时，LED发光

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/b43618bb3e033a453775ba3a5ae0545660ad987904d2c9a9eb40a751eaf0c5e8.jpg)


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/af3f8ae6ea8fd01a381552be03bf13c9185d3acb521aa74277652744f599aa3a.jpg)


当输入信号为高电平，输出为低电平时,LED发光

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/7dd1c1bd697cdbe15260e4239ca4300210f509eb462a0d9051df645349df85f3.jpg)


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/b685af58be33d9ad95473b82eca4e39775a324fc252c1c699388e3899dac6bd7.jpg)


## 8.2 门电路带负载时的接口电路

例3.8.2 试用74HC04六个CMOS反相器中的一个作为接口电路，使门电路的输入为高电平时，LED导通发光。

解：LED正常发光需要 $\mathbf { \widehat { f l m A } }$ 的电流，并且导通时的压降$V _ { \mathbf { F } }$ 为1.6V。根据表3.3.4查得，当 $V _ { \mathrm { C C } } { = } 5 \mathbf { V }$ 时， $V _ { \mathbf { O L } } { = } 0 . 1 \mathbf { V } ,$ $I _ { \mathrm { O L ( m a x ) } } { = } 4 \mathrm { m A }$ 。因此 $I _ { \mathbf { p } } ^ { }$ 取值不能超过 $4 \mathbf { m } \mathbf { A } _ { \circ }$ 限流电阻的最小值为

$$
R = \frac {(5 - 1 . 6 - 0 . 1) \mathrm{V}}{4 \mathrm{mA}} = 8 2 5 \Omega
$$

## 2、机电性负载接口

用各种数字电路来控制机电性系统的功能，而机电系统所需的工作电压和工作电流比较大。要使这些机电系统正常工作，必须扩大驱动电路的输出电流以提高带负载能力，而且必要时要实现电平转移。

如果负载所需的电流不特别大，可以将两个反相器并联作为驱动电路，并联后总的最大负载电流略小于单个门最大负载电流的两倍。 继电器

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/aa29086562e589ae06c9d4a907f24d9eda96efcbc52ba9747cf83724eac4de5a.jpg)


如果负载所需的电流比较大，则需要在数字电路的输出端与负载之间接入一个功率驱动器件。

## 8.3 抗干扰措施

## 1、 多余输入端的处理措施

以不改变电路工作状态及稳定可靠为原则。

一是与其他输入端并接，二是直接接电源或地。与门、与非门输入端接电源。或门、或非门输入端接地。

## 2、耦合滤波电容

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/e102825e76fae4e5cfe6d5961cf6515307cbd1ec4607ad3e9ca39f21f94e3917.jpg)


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/f04c2c8a4c8a897b451a14d7af3ad565956d01bda933d77d050003e692fd6126.jpg)


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/e14192fac6f7b8e93235d5c3a03e0cf96c0b1e6429eec49e345690475f6d286c.jpg)


在直流电源和地之间接去耦合滤波电容，滤除干扰信号。

## 3、接地和安装工艺

将电源地和信号地、模拟和数字地分开。印刷版的连线尽量短，以去除寄生干扰。

## 8.4 小尺寸逻辑和宽总线系列

## 1、小尺寸逻辑电路

相比传统逻辑器件，小尺寸逻辑芯片体积更小。它是作为大规模可编程逻辑器件的补充或接口。用来修改或完善大规模集成芯片之间连线或外围电路连线。

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/637535f670105732585a43b9987d3d2d37fc4cc97cbf9be409d6469fb14f1f14.jpg)


传统封装的2输入与非门

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/dc32c4e26e7abccc783aec81400e93baf5f094c3f9f4d5a234286fbf6a4cde51.jpg)



NanoStar 封装面积为 $0 . 9 \mathrm { m m } ^ { 2 }$


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/bf7e93eab514dee19282a4ce30124296f7c2c749594d1ed1c284c93582eb52b2.jpg)



Micro QFN 封装面积为 $1 . 4 \mathrm { m m } ^ { 2 }$


小尺寸逻辑封装的2输入与非门

## 2、宽总线电路

宽总线是指将多个相同的单元电路封装在一起，以减少体积、改善电路性能，满足计算机、信息传输等设备的总线传输需求。

74AUC16240内部有16个三态输出缓冲器，分成4组，如图(下一页)。使用时，可连成16位、两组8位或其他形式。

74AUC16240功能表

<table><tr><td>使能 <eq>\overline{OE}</eq></td><td>输入A</td><td>输出Y</td></tr><tr><td>L</td><td>H</td><td>L</td></tr><tr><td>L</td><td>L</td><td>H</td></tr><tr><td>H</td><td>×</td><td>高阻</td></tr></table>

## 2、宽总线电路

## 74AUC16240

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/2b764b9508bba729885e779921068e28a4a738b4695525fcdffef356107cdc27.jpg)


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/37397df33ab388d790efe7d2808bda418a2e4951a43b6ed98001de2e4d644a65.jpg)


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/190c7ca6fc1460f22b8b5276a58a2852d2313fb3b573c52959160f6db15009ac.jpg)


## 9 用VerilogHDL描述CMOS门电路

## 9.1 CMOS门电路的Verilog建模

用VerilogHDL对MOS管构成的电路建模，称为开关级建模，是最底层的描述。

用关键词nmos、pmos定义NMOS、PMOS管模型。rnmos、rpmos定义输入与输出端存在电阻的NMOS、PMOS管模型。关键词supply1、supply0分别定义了电源线和地线。

## 1、设计举例

试用Verilog语言的开关级

建模描述CMOS与非门。

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/204b708e5b5294f23393bf75d9f69ec449fc2b9b4f4bcef84711bc01a04d065f.jpg)


L 

module NAND2 (L,A,B); //IEEE 1364—1995 Syntax 

input A, B; //输入端口声明output L; //输出端口声明supply1 Vdd;supply0 GND;wire W1; //将两个NMOS

管之间的连接点定义为W1

pmos (L,Vdd, A); //PMOS 

管的源极与Vdd相连

pmos (L,Vdd, B); //两个

PMOS管并行连接

nmos (L,W1, A); //两

NMOS管串行连接

nmos (W1,GND, B); 

//NMOS管的源极与地相连

endmodule 

## 9.2 CMOS传输门电路的Verilog建模

用关键词cmos定义传输门模型。cmos C1(输出信号, 输入信号,TN管控制信号,TP管控制信号);

例：用Verilog语言的开关级建模描述下列异或门。

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/4a6c01056dafa158df617beae91ed4a94a68a22272c35b2929173422aefad5f4.jpg)


module mymux2to1 (A, B, L);//IEEE 1364—1995 Syntaxinput A, B; //输入端口声明output L; //输出端口声明wire Anot, Bnot; //声明模块内部的连接线inverter V1(Anot, A); //调用底层模块inverter，见下一页inverter V2(Bnot, B);cmos (L, Anot, B, Bnot); //调用内部开关元件$\mathbf { c m o s } \left( \mathbf { L } , \mathbf { A } , \mathbf { B n o t } , \mathbf { B } \right) ;$ //(output, input, ncontrol, pcontrol)endmodule

## 9.2 CMOS传输门电路的Verilog建模

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/bd8476420b5d5031eff4736ce840247be45300188aafc48333c777cbc24127b0.jpg)


## //CMOS反相器

module inverter $( \mathbf { V _ { 0 } } , \mathbf { V } \mathbf { i } ) { \mathrm { : } }$ 

//IEEE 1364—1995 Syntax 

input Vi; //输入端口声明

$\mathbf { o u t p u t V o ; }$ //输出端口声明

supply1 Vdd; 

supply0 GND; 

$\mathbf { p m o s } \left( \mathrm { V } \mathbf { 0 } , \mathrm { V d } \mathbf { d } , \mathrm { V } \mathbf { i } \right)$ ; //实例化，

调用内部开关元件

$\mathbf { \eta } _ { \mathrm { { I m } 0 S } } \left( \mathbf { V } \mathbf { 0 } , \mathbf { G } \mathbf { N } \mathbf { \dot { p } } , \mathbf { V } \mathbf { \dot { p } } \right)$ ; //(漏极,

源极,控制栅极)

endmodule 

组合逻辑电路
1、组合逻辑电路的分析
2、组合逻辑电路的设计
3、组合逻辑电路中的竞争和冒险
4、若干典型的组合逻辑电路
5、组合可编程逻辑器件
6、用Verilog HDL描述组合逻辑电路

## 教学基本要求

1. 熟练掌握组合逻辑电路的分析方法和设计方法

2. 掌握编码器、译码器、数据选择器、数值比较器和加法器的逻辑功能及其应用；

3. 学会阅读器件的功能表，并能根据设计要求完成电路的正确连接。

4. 掌握可编程逻辑器件的表示方法，会用PLD实现组合逻辑电路

## 组合逻辑电路分析

1.1组合逻辑电路的定义

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/8c848e2e75795c10ed93c61452a99d2bd431a234ec38aa8b1a2490e13c023318.jpg)


组合逻辑电路的一般框图

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/0b24d0537c4034dcebab455dc88e5fb67db995ba41e9d36a964fce0879425b5a.jpg)


组合逻辑电路

结构特征:

$$
L _ {i} = f (A _ {1}, A _ {2}, \dots , A _ {n}) (i = 1, 2, \dots , m)
$$

1、输出、输入之间没有反馈延迟通路

2、不含记忆单元

 工作特征:

组合逻辑电路工作特点：在任何时刻，电路的输出状态只取决于同一时刻的输入状态而与电路原来的状态无关。

1.2 组合逻辑电路的分析方法
一、组合逻辑电路分析
根据已知逻辑电路，经分析确定电路的逻辑功能。
二、组合逻辑电路的分析步骤：
1、由逻辑图写出各输出端的逻辑表达式；
2、化简和变换逻辑表达式；
3、列出真值表；
4、根据真值表或逻辑表达式，经分析最后确定其功能。

## 三、组合逻辑电路的分析举例

例1分析如图所示逻辑电路的功能。

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/4570171a85f06e966d1418370bb4b4c0b9d5231e6918c8d19348df43c673b477.jpg)



1、根据逻辑图写出输出函数的逻辑表达式解：


$$
\begin{array}{r l} & L = Z \oplus C \\ & \qquad = (A \oplus B) \oplus C \\ & \qquad = A \oplus B \oplus C \end{array}
$$

2、列写真值表。

3、确定逻辑功能：

输入变量的取值中有奇数个1时，L为1，否则L为0，电路具有为奇校验功能。

<table><tr><td>A</td><td>B</td><td>C</td><td><eq>Z = A \oplus B</eq></td><td><eq>L = (A \oplus B \oplus C)</eq></td></tr><tr><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td></tr><tr><td>0</td><td>0</td><td>1</td><td>0</td><td>1</td></tr><tr><td>0</td><td>1</td><td>0</td><td>1</td><td>1</td></tr><tr><td>0</td><td>1</td><td>1</td><td>1</td><td>0</td></tr><tr><td>1</td><td>0</td><td>0</td><td>1</td><td>1</td></tr><tr><td>1</td><td>0</td><td>1</td><td>1</td><td>0</td></tr><tr><td>1</td><td>1</td><td>0</td><td>0</td><td>0</td></tr><tr><td>1</td><td>1</td><td>1</td><td>0</td><td>1</td></tr></table>

如要实现偶校验，电路应做何改变？

例2 试分析下图所示组合逻辑电路的逻辑功能。

解：

1、根据逻辑电路写出各输出端的逻辑表达式，并进行化简和变换。

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/c670ddf803421b967ec8cb1c472eaeec2ddd8762ced8d3c581387bd19a1295c3.jpg)


$$
Y = A B \cdot A B
$$

$$
Z = A C \cdot A C
$$

## 2、列写真值表

$$
X = A
$$

$$
Y = A B \cdot A B
$$

$$
= A B + A B
$$

$$
\begin{array}{c c} \hline & \\ \hline & \\ \hline & \end{array}
$$

$$
Z = A C \cdot A C
$$

$$
= A C + A C
$$


真值表


<table><tr><td>A</td><td>B</td><td>C</td><td>X</td><td>Y</td><td>Z</td></tr><tr><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td></tr><tr><td>0</td><td>0</td><td>1</td><td>0</td><td>0</td><td>1</td></tr><tr><td>0</td><td>1</td><td>0</td><td>0</td><td>1</td><td>0</td></tr><tr><td>0</td><td>1</td><td>1</td><td>0</td><td>1</td><td>1</td></tr><tr><td>1</td><td>0</td><td>0</td><td>1</td><td>1</td><td>1</td></tr><tr><td>1</td><td>0</td><td>1</td><td>1</td><td>1</td><td>0</td></tr><tr><td>1</td><td>1</td><td>0</td><td>1</td><td>0</td><td>1</td></tr><tr><td>1</td><td>1</td><td>1</td><td>1</td><td>0</td><td>0</td></tr></table>

## 3、确定电路逻辑功能

这个电路逻辑功能是对输

入的二进制码求反码。最高

位为符号位，0表示正数，1

表示负数，正数的反码与原

码相同；负数的数值部分是

在原码的基础上逐位求反。

## 真值表

<table><tr><td>A</td><td>B</td><td>C</td><td>X</td><td>Y</td><td>Z</td></tr><tr><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td></tr><tr><td>0</td><td>0</td><td>1</td><td>0</td><td>0</td><td>1</td></tr><tr><td>0</td><td>1</td><td>0</td><td>0</td><td>1</td><td>0</td></tr><tr><td>0</td><td>1</td><td>1</td><td>0</td><td>1</td><td>1</td></tr><tr><td>1</td><td>0</td><td>0</td><td>1</td><td>1</td><td>1</td></tr><tr><td>1</td><td>0</td><td>1</td><td>1</td><td>1</td><td>0</td></tr><tr><td>1</td><td>1</td><td>0</td><td>1</td><td>0</td><td>1</td></tr><tr><td>1</td><td>1</td><td>1</td><td>1</td><td>0</td><td>0</td></tr></table>

## 分析实例3

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/7af6befe79d3f67937d1908716c22e3aa7bd6ba006b421868f1635265611ca68.jpg)


$$
Z _ {1} = A B
$$

$$
Z _ {2} = A B + A B
$$

$$
Z _ {3} = A B
$$

## 实例3真值表、功能

$$
Z _ {1} = A B
$$

$$
Z _ {2} = A B + A B
$$

$$
Z _ {3} = A B
$$

<table><tr><td>A B</td><td><eq>Z_1</eq></td><td><eq>Z_2</eq></td><td><eq>Z_3</eq></td></tr><tr><td>0 0</td><td>0</td><td>1</td><td>0</td></tr><tr><td>0 1</td><td>1</td><td>0</td><td>0</td></tr><tr><td>1 0</td><td>0</td><td>0</td><td>1</td></tr><tr><td>1 1</td><td>0</td><td>1</td><td>0</td></tr></table>

功能：一位比较器

$$
Z _ {1}: A <   B
$$

$$
Z _ {2}: A = B
$$

$$
Z _ {3}: A > B
$$

## 分析实例4

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/cc471075de7d3e00d265b46ef45143d2a69696776a6caa2b3e6d125d9463c633.jpg)


$$
S = A B \cdot A \cdot A B \cdot B = A B \cdot A + A B \cdot B = A \oplus B
$$

$$
C = A B
$$

## 分析实例4真值表、功能

$$
S = A B \cdot A + A B \cdot B = A \oplus B
$$

$$
C = A B
$$

<table><tr><td>A B</td><td>S</td><td>C</td><td>功能:半加器</td></tr><tr><td>0 0</td><td>0</td><td>0</td><td>A:被加数</td></tr><tr><td>0 1</td><td>1</td><td>0</td><td>B:加数</td></tr><tr><td>1 0</td><td>1</td><td>0</td><td>S:和</td></tr><tr><td>1 1</td><td>0</td><td>1</td><td>C:进位</td></tr></table>

## 分析实例5

电路的输出波形如图，分析功能

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/2e3ceb4bd46880ecdbf88c8bc17aab69fc9ccbb1e91ed2d0afd7fd09a55e4efd.jpg)


## 实例5真值表、功能

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/0d5e47b2b36dfd8fe56c7011e03d28697eec2910632636f92de5520f4ce19b0d.jpg)


## 表达式：

$$
X = A B C + A B C + A B C + A B C
$$

$$
Y = A B C + A B C + A B C + A B C
$$

## 功能描述：

一位全加器，A、B为加数和被加数，C是低位的进位，X是和，Y是向高位的进位。

## 2、组合逻辑电路的设计

## 2.1 组合逻辑电路的设计过程

一、组合逻辑电路的设计：根据实际逻辑问题，求出所要求逻辑功能的最简单逻辑电路。

## 二、组合逻辑电路的设计步骤

1、逻辑抽象：根据实际逻辑问题的因果关系确定输入、输出变量，并定义逻辑状态的含义；

2、根据逻辑描述列出真值表；

3、由真值表写出逻辑表达式；

4、简化和变换逻辑表达式，画出逻辑图。

## 设计实例1

某火车站有特快、直快和慢车三种类型的客运列车进出，试设计一个指示列车等待进站的逻辑电路，当有两种或以上的列车等待进站时，要求发出信号，提示工作人员安排进站事宜。

解：(1) 逻辑抽象。

输入信号: A、B、C 分别表示特快、直快和慢车，且有进站请求时为1，没有请求时为0。

输出信号: L表示进站状况，有两种以上的车进站为1，否则为0。

## (2) 根据题意列出真值表

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/bd5a7718931ef3dcec4b60ea088e9418418029c112f420081d815375062d1292.jpg)


(3) 写出输出逻辑表达式，并化简。

$$
L = A B C + A B C + A B C + A B C
$$

$$
L = A B + A C + B C
$$

(4) 根据输出逻辑表达式画出逻辑图。

表达式为最简与或式，用与门和或门实现两级“与-或”结构的最简电路如图。

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/1322acc161a914b6b55af37a1cb3faf4bc498fd7c8487ed491b6dccbdf5858fc.jpg)


## 设计实例2

试设计一个码转换电路，将4位格雷码转换为自然二进制码。可以采用任何逻辑门电路来实现。

解：(1) 明确逻辑功能，列出真值表。

设输入变量为 $G _ { 3 } { \mathrm { . } }$ 、 $G _ { 2 ^ { \bullet } }$ 、 $G _ { 1 ^ { \bullet } }$ 、 $G _ { 0 }$ 为格雷码，

输出变量 $B _ { 3 \cdot }$ 、 $B _ { 2 ^ { \bullet } }$ $B _ { 1 }$ 和 $\mathbf { { \mathit { B } } _ { 0 } }$ 为自然二进制码。

当输入格雷码按照从0到15递增排序时，

可列出逻辑电路真值表


逻辑电路真值表


<table><tr><td>输入</td><td>输出</td><td>输入</td><td>输出</td></tr><tr><td><eq>G_3</eq> <eq>G_2</eq> <eq>G_1</eq> <eq>G_0</eq></td><td><eq>B_3</eq> <eq>B_2</eq> <eq>B_1</eq> <eq>B_0</eq></td><td><eq>G_3</eq> <eq>G_2</eq> <eq>G_1</eq> <eq>G_0</eq></td><td><eq>B_3</eq> <eq>B_2</eq> <eq>B_1</eq> <eq>B_0</eq></td></tr><tr><td>0 0 0 0</td><td>0 0 0 0</td><td>1 1 0 0</td><td>1 0 0 0</td></tr><tr><td>0 0 0 1</td><td>0 0 0 1</td><td>1 1 0 1</td><td>1 0 0 1</td></tr><tr><td>0 0 1 1</td><td>0 0 1 0</td><td>1 1 1 1</td><td>1 0 1 0</td></tr><tr><td>0 0 1 0</td><td>0 0 1 1</td><td>1 1 1 0</td><td>1 0 1 1</td></tr><tr><td>0 1 1 0</td><td>0 1 0 0</td><td>1 0 1 0</td><td>1 1 0 0</td></tr><tr><td>0 1 1 1</td><td>0 1 0 1</td><td>1 0 1 1</td><td>1 1 0 1</td></tr><tr><td>0 1 0 1</td><td>0 1 1 0</td><td>1 0 0 1</td><td>1 1 1 0</td></tr><tr><td>0 1 0 0</td><td>0 1 1 1</td><td>1 0 0 0</td><td>1 1 1 1</td></tr></table>

(2) 画出各输出函数的卡诺图，并化简和变换。

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/399493bbe3d6ecaac130298ba6c87154489c4777054a3d262f118f6c3b4ed0f2.jpg)


$$
B _ {3} = G _ {3}
$$

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/91735e6d0dd0c98453f7d224424ff8c3ef0a16052c34916cb0d69513c95e9b7e.jpg)


$$
B _ {2} = \overline {{G}} _ {3} G _ {2} + G _ {3} \overline {{G}} _ {2}
$$

(2) 画出各输出函数的卡诺图，并化简和变换。

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/7d1722df92da2999ce09095424c4cb5baa352661aa850e25b4fa4041ce8500ee.jpg)


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/f97b37cb0ee743b91faea88776967a2593ea0b6aa46ac69031d6a9278aa30dd1.jpg)


$$
B _ {1} = G _ {3} \overline {{G}} _ {2} \overline {{G}} _ {1} + \overline {{G}} _ {3} G _ {2} \overline {{G}} _ {1} + G _ {3} G _ {2} G _ {1} + \overline {{G}} _ {3} \overline {{G}} _ {2} G _ {1}
$$

$$
\begin{array}{r l} & {= (G _ {3} \overline {{G}} _ {2} + \overline {{G}} _ {3} G _ {2}) \overline {{G}} _ {1} + (\overline {{G _ {3} \overline {{G}} _ {2} + \overline {{G}} _ {3} G _ {2}}}) \overline {{G}} _ {1}} \\ & {= G _ {3} \oplus G _ {2} \oplus G _ {1}} \end{array}
$$

$$
B _ {\mathbf {0}} = G _ {3} \oplus G _ {2} \oplus G _ {1} \oplus G _ {\mathbf {0}}
$$

(3) 根据逻辑表达式，画出逻辑图

用异或门代替与门和或门能使逻辑电路比较简单。考虑相同乘积项可以减少门电路数目，降低实现电路的成本。

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/c04e19b20b00981fcdd04516e22425fe45f695e0461153dd39e76e7324ff245c.jpg)


## 设计实例3

某工厂有A、B、C、D四台设备，每台设备用电均为10KW，它们有F和G两台发电机组供电。F发电机组的功率为10KW，G发电机组的功率为20KW；四台设备不可能同时工作，但同时至少有一台工作。设计供电控制电路，既能保证设备正常工作，又节约用电。

解：输入变量：A、B、C、D，1表示设备工作

输出变量：F、 $\mathbf { G } _ { \pmb { \jmath } }$ 1表示发电机组工作

## 设计实例3真值表

<table><tr><td>A</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td></tr><tr><td>B</td><td>0</td><td>0</td><td>0</td><td>0</td><td>1</td><td>1</td><td>1</td><td>1</td><td>0</td><td>0</td><td>0</td><td>0</td><td>1</td><td>1</td><td>1</td><td>1</td></tr><tr><td>C</td><td>0</td><td>0</td><td>1</td><td>1</td><td>0</td><td>0</td><td>1</td><td>1</td><td>0</td><td>0</td><td>1</td><td>1</td><td>0</td><td>0</td><td>1</td><td>1</td></tr><tr><td>D</td><td>0</td><td>1</td><td>0</td><td>1</td><td>0</td><td>1</td><td>0</td><td>1</td><td>0</td><td>1</td><td>0</td><td>1</td><td>0</td><td>1</td><td>0</td><td>1</td></tr><tr><td>F</td><td>d</td><td>1</td><td>1</td><td>0</td><td>1</td><td>0</td><td>0</td><td>1</td><td>1</td><td>0</td><td>0</td><td>1</td><td>0</td><td>1</td><td>1</td><td>d</td></tr><tr><td>G</td><td>d</td><td>0</td><td>0</td><td>1</td><td>0</td><td>1</td><td>1</td><td>1</td><td>0</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>d</td></tr></table>

表达式： $F = \sum m ( 1 , 2 , 4 , 7 , 8 , 1 5 , 1 3 , 1 4 ) + \sum d ( 0 , 1 5 )$ 

$$
G = \sum m (3, 5, 6, 7, 9, 1, 1 1, 1 2, 1 3, 1 4) + \sum d (0, 1 5)
$$

## 设计实例3化简

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/1ea5a6be420b443f04f37583c82f30691f982a1de311bb91e454bc2fbb3d2054.jpg)


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/2ebb2de44f611a57dad72de09cff8c7eb862592a1e3e4cc7dee37a5ce33d4b85.jpg)


$$
F = A C D + B C D + A B D + A B C
$$

$$
+ A C D + B C D + A B D + A B C
$$

$$
G = A B + A C + A D + C D + B C + B D
$$

## 设计实例4

设计一个输血-受血判别电路，当输血者和受血者的血型符合下列规则时，配型成功，受血者可接受输血者提供的血液。（1）A型血可以输给A型或AB型血的人；（2）B型血可以输给B或AB型血的人；（3）AB型血只能输给AB型血的人；（4）O型血可以输给A、B、AB或O型血的人。

<table><tr><td>A型</td><td>00</td></tr><tr><td>B型</td><td>01</td></tr><tr><td>AB型</td><td>10</td></tr><tr><td>O型</td><td>11</td></tr></table>

## 设计实例4真值表、表达式

## 真值表：

<table><tr><td><eq>X_1</eq></td><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td></tr><tr><td><eq>X_2</eq></td><td>0</td><td>0</td><td>0</td><td>0</td><td>1</td><td>1</td><td>1</td><td>1</td><td>0</td><td>0</td><td>0</td><td>0</td><td>1</td><td>1</td><td>1</td><td>1</td></tr><tr><td><eq>X_3</eq></td><td>0</td><td>0</td><td>1</td><td>1</td><td>0</td><td>0</td><td>1</td><td>1</td><td>0</td><td>0</td><td>1</td><td>1</td><td>0</td><td>0</td><td>1</td><td>1</td></tr><tr><td><eq>X_4</eq></td><td>0</td><td>1</td><td>0</td><td>1</td><td>0</td><td>1</td><td>0</td><td>1</td><td>0</td><td>1</td><td>0</td><td>1</td><td>0</td><td>1</td><td>0</td><td>1</td></tr><tr><td>Y</td><td>1</td><td>0</td><td>1</td><td>0</td><td>0</td><td>1</td><td>1</td><td>0</td><td>0</td><td>0</td><td>1</td><td>0</td><td>1</td><td>1</td><td>1</td><td>1</td></tr></table>

表达式： $y = \sum m ( 0 , 2 , 5 , 6 , 1 0 , 1 2 , 1 3 , 1 4 , 1 5 )$ 

## 设计实例4化简

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/f5a28ced22b1e115449a56ddd12be68f9124dbfb057a40317f1d096b38328e47.jpg)


$$
Y = X _ {1} X _ {2} + X _ {3} X _ {4} + X _ {2} X _ {3} X _ {4} + X _ {1} X _ {2} X _ {4}
$$

## 设计实例4逻辑图

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/879adfcde552fe14cdc93e5f66dae4918c6887f4d520f2259336d9c294bffda8.jpg)


## 2.2组合逻辑电路的优化实现

用指定芯片中特定资源实现逻辑函数，使电路的成本低并且工作速度快。因此需要对逻辑表达式进行变换，以减少芯片资源的数目和连线。

## 1、单输出电路

$$
\begin{array}{r l} L & = A B + C D \\ & = \overline {{A B}} \cdot \overline {{C D}} \end{array}
$$

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/e1277d6e9dba5e2f3adb18fe4c2f239804342edd1a0ec58f34bd74f432a8af22.jpg)



(a)与-或结构


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/1d53de5f88222cfad30f74fbcd0d79d2d78d8d4746c923b96a3c84c938a1a463.jpg)



(b)与非门结构


相同输入端的与非门比与门或者或门所用晶体管少，速度快。图(b)电路最优

## 2、多输出电路

输出多个逻辑函数时需要考虑共享相同乘积项，减少逻

辑门数目。

$$
L _ {1} = A B + A C + B D
$$

$$
L _ {2} = A B + A C + A B D
$$

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/ea87dc458394bdc3ff32a06ed840a21eae7af0705ea9db2abfbd551f92bf3375.jpg)


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/0855421ef6c7c61c6b748f33a6edbfa59370f378b5405f39e82976405df26a1e.jpg)


(a) 如果分别实现两个逻辑函数，需要6个与门和两个或门。

(b)如果考虑相同乘积项，需要4个与门两个或门，如图。

## 3、多级逻辑电路

当限定逻辑门输入端数目，则需要进行逻辑变换。

(1) 提取公因子 $L = \angle B C D + \angle B C E + \angle B D F$ 

用与门、或门实现时，限定逻辑门的扇入数为3，需要变换成：

$$
L = A B (C D + C E + D F)
$$

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/4cb81b61a5520ab35cfe7b26b54a525fff058b3003c382227a9c346f18c60a2a.jpg)



（a）


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/f0b10a16ae6b5d2e9d905c6732ec1f2f2b3c4b72fc5539498670d7f23a450256.jpg)



（b）


图(a)电路为2级，图(b)为3级，但电路连线减少了。图(a)16根连线，图(b)13根。

(2) 函数分解 $L = A B C + A B C + A B D = A B D$ 

用与门、或门实现时，限定逻辑门的扇入数为3，需要变换成：

$$
L = (\overline {{A}} B + A \overline {{B}}) C + (A B + \overline {{A}} \overline {{B}}) D = (\overline {{A}} B + A \overline {{B}}) C + (\overline {{A}} B + A \overline {{B}}) D
$$

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/b7f8f6d54f293c517acbc429bbf0c6e7a2c28c9c83fd1891351ea469e808d460.jpg)


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/1ec6b1a5c142c0620b76da398ed1ccf0a529f94cc33f1bb1df4573ab4318138c.jpg)


图(a)电路为2级，图(b)为5级。

上述变换方法只适合手工化简，当变量数很多时，优化策略写入程序由计算机完成。

3、组合逻辑电路中的竞争冒险

3.1产生的竞争冒险的原因

3.2消去竞争冒险的方法

## 组合逻辑电路中的竞争冒险

## 一、竞争、冒险

竞争：信号经不同路径到达某一点时所用的时间不同，这个时间差称之为

冒险：由于竞争使得电路产生了暂时错误输出称之为 。

说明: (1)一般来说，时延对数字系统是有害的，它会降低系统的工作的速度，还会产生竞争冒险现象。

(2)竞争和冒险是对电路的，而不是针对函数的。

## 冒险分类

逻辑冒险：一个变量的变化。

功能冒险：多个变量的变化。

静态冒险：本应不变而发生了变化。

逻辑冒险

动态冒险：本应一次变化而发生了多次变化。

输出错误

0型冒险：产生低电平错误。

1型冒险：产生高电平错误。

静态0型

静态1型

动态0型

动态1型本应不变而发生了变化

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/76513473b6845e7b089fde9ec757952c57d567953c4e41db09186686e27f0865.jpg)


输入变化后的输出

本应一次变化而发生了多次变化输入变化前的输出

## 二、产生原因

信号路径不同。

器件延时不同。

三、静态逻辑冒险举例

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/ea60c1646c785dc08d911c0b01fb3be6e7b144432268bc5df092a1c686a1b0c5.jpg)


般情况

产生1型冒险A A×

$\mathbf { A } + \mathbf { \beta } \mathbf { A }$ 产生0型冒险

## 四、判别方法

## 有代数法和卡诺图法

1、代数法：

检查有否互补变量

检查是否存在某个变量X，它同时以原变量和反变量的形式出现在函数表达式中；

如果上述现象存在，则检查表达式是否可在一定条件下成为X+X或者X ×X 的形式。若能，则说明与函数表达式对应的电路可能产生冒险。 检查表达式 检查表达式

形式

## 实例：

例题：试判断电路 $F = A C + A B + A C$ 是否可能产生冒险。

解：变量A和C具备竞争的条件，应分别进行检查。

检查C：

$$
A B = 0 0
$$

$$
F = C
$$

$$
A B = 0 1
$$

$$
F = 1
$$

$$
A B = 1 0
$$

$$
F = C
$$

$$
A B = 1 1
$$

$$
F = C
$$

C发生变化时不会产生冒险。

检查A：

$$
F = A C + A B + A C
$$

$$
B C = 0 0
$$

$$
F = A
$$

$$
B C = 0 1
$$

$$
F = A
$$

$$
B C = 1 0
$$

$$
F = A
$$

$$
B C = 1 1
$$

$$
F = A + A
$$

 当 $\scriptstyle B = C = 1$ 时，A的变化可能使电路产生冒险。

## 2、卡诺图法

当描述电路的逻辑函数为“与或”式时, 可采用卡诺图来判断是否存在冒险。其方法是观察是否存在“相切”的卡诺圈, 若存在则可能产生冒险。

实例: $F = B C + A C + A C D$ 

相邻最小项 $\overline { { A B C D } }$ 与 $\overline { { A B C D } }$ 不被同一卡诺圈所包围。

因此当 $B = D = 1$ ，A＝0时(此时 $\scriptstyle { F = C + C } \ .$ 电路可能由于C 的变化而产生冒险。

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/41eb12baca883ff0c3588e2ccce79930e200b96dd9ef3c9f57df5d4131985f96.jpg)


## 五、冒险的消除

冒险应该消除，否则会影响电路的工作。

1、用增加冗余项的方法消除冒险

在表达式中“加”上多余的“与项”或者“乘”上多余的“或项”，使原函数不可能在某种条件下再出现X + X 或X × X 的形式，从而消除可能产生的冒险。

## 卡诺图中增加卡诺圈以消除"相切"

$$
F = A B + A C
$$

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/5622fdb5260c361832c24d0acd3bf77322e8ee8912ca6cf369807b1a29ceee63.jpg)


$$
F = A B + \overline {{A C}} + B C
$$

$$
F = A C + A B D + A C D
$$

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/976bffb1157f8b009822a31e24899b7b8dcd938f5c69f1cc83f2f42a56c11497.jpg)


$$
F = A \overline {{C}} + \overline {{A B D}} + B \overline {{C D}} + \overline {{A C D}} + \overline {{A B C}}
$$

## ⒉增加惯性延时环节

在电路的输出端连接一个惯性延时环节，通常是RC滤波器。

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/8dc32b7b2cfeb52825c9cf21f6770d9254fdb54de46e5f77943562c89a62a793.jpg)



组合电路


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/f51bc2f1fca2a2b8e594e0de8436bf871d7a37d1ebe1c4c1b6d44df3a9414645.jpg)


使用此方法时要适当选择时间常数( =RC)，要求 足够大，以便“削平”尖脉冲；但又不能太大，以免使正常的输出发生畸变。

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/f245f0fbb39f9d0d7257d4be5fb9a16ea2428b73697af62e24d6eb3ac0aa89d9.jpg)


## 3、加选通脉冲

(1) 先使 $\mathbf { E } = \mathbf { \theta } _ { \mathbf { \mu } }$ 关闭与非门

(2) 等A、B信号都来到后，

$\therefore \angle E = 1$ 得到可靠的 $F = A B$ 

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/558e789691dbef38ff7bdd7fef9ee7cf3e8ef6444f66e024782a75166912f099.jpg)


## 4、其它办法

(1) 计算机仿真，检查有无冒险存在；

(2) 实验验证，等等。

## 竞争与冒险

但是，对组合逻辑电路，只要有多个输入端的信号不同时到达，输出端就可能产生尖脉冲。

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/827b9335f9655dfceb5a3fd0a1577022637eed72d1ffd3e4d840565a0f7c77b2.jpg)


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/207eae8880537fcbcbb60674e4e0d82f93b6700decec8b6f5e113a96e4553273.jpg)


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/f1a725f3cbe9f6bae1f42397784186ed733723760f2d026dcdb1e5faa0600570.jpg)


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/d5fbcd2466be3946869ee83d213949ae7c3e8b734f9b454b0365787bc4ad80da.jpg)


## 竞争与冒险

However, simultaneous transitions on multiple variables can also cause glitches. These glitches cannot be fixed by adding hardware. 

Because the vast majority of interesting systems have simultaneous (or near-simultaneous) transitions on multiple variables, glitches are a fact of life in most circuits. 

Although we have shown how to eliminate one kind of glitch, the point of discussing glitches is not to eliminate them but to be aware that they exist. This is especially important when looking at timing diagrams on a simulator or oscilloscope. 

4、若干典型的组合逻辑电路
4.1 编码器
4.2 译码器/数据分配器
4.3 数据选择器
4.4 数值比较器
4.5 算术运算电路

## 4、若干典型的组合逻辑电路

 工作原理以及功能（典型集成芯片）

基本/典型应用

Verilog HDL描述

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/8de794de4276b380c56352a6a04311668602244480947c0c4a4ca25904e97a65.jpg)


## 4.1 编码器

编码：赋予二进制代码特定含义的过程称为编码。即，将其他形式的信号/码制按照一定的规则编成二进制码。

如：8421BCD码中，8对应的二进制码：1000

如：ASCII码中，A对应的二进制码：1000001

 编码器：具有编码功能的逻辑电路。

二进制编码器n位二进制码输出

## 1、编码器的工作原理

## 实例1： 4线─2线普通二进制编码器


（1）逻辑符号


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/833a925a43ba6dd820bf876cc6031cdabf689bad222138b8cfd218394d9fe6f7.jpg)


$$
Y _ {1} = \bar {I} _ {0} \bar {I} _ {1} I _ {2} \bar {I} _ {3} + \bar {I} _ {0} \bar {I} _ {1} \bar {I} _ {2} I _ {3}
$$

$$
Y _ {0} = \bar {I} _ {0} I _ {1} \bar {I} _ {2} \bar {I} _ {3} + \bar {I} _ {0} \bar {I} _ {1} \bar {I} _ {2} I _ {3}
$$


（2）逻辑功能表


<table><tr><td><eq>I_0</eq></td><td><eq>I_1</eq></td><td><eq>I_2</eq></td><td><eq>I_3</eq></td><td><eq>Y_1</eq></td><td><eq>Y_0</eq></td></tr><tr><td>1</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td></tr><tr><td>0</td><td>1</td><td>0</td><td>0</td><td>0</td><td>1</td></tr><tr><td>0</td><td>0</td><td>1</td><td>0</td><td>1</td><td>0</td></tr><tr><td>0</td><td>0</td><td>0</td><td>1</td><td>1</td><td>1</td></tr></table>

编码器的输入为高电平有效。

## 实例2：键盘输入8421BCD码编码器

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/e61dc47d12a7fffd7dbecc1a1b6fc0cd642446b62c2a808217d262279e7b1cba.jpg)



功能：按下某一个键，输出该键对应的二进制编码（BCD码）



键盘输入8421BCD码编码器功能表


<table><tr><td></td><td colspan="9">输入</td><td colspan="5">输出</td></tr><tr><td><eq>S_0</eq></td><td><eq>S_1</eq></td><td><eq>S_2</eq></td><td><eq>S_3</eq></td><td><eq>S_4</eq></td><td><eq>S_5</eq></td><td><eq>S_6</eq></td><td><eq>S_7</eq></td><td><eq>S_8</eq></td><td><eq>S_9</eq></td><td>A</td><td>B</td><td>C</td><td>D</td><td>GS</td></tr><tr><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td></tr><tr><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>0</td><td>1</td><td>0</td><td>0</td><td>1</td><td>1</td></tr><tr><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>0</td><td>1</td><td>1</td><td>0</td><td>0</td><td>0</td><td>1</td></tr><tr><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>0</td><td>1</td><td>1</td><td>0</td><td>1</td><td>1</td><td>1</td><td>1</td></tr><tr><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>0</td><td>1</td><td>1</td><td>1</td><td>0</td><td>1</td><td>1</td><td>0</td><td>1</td></tr><tr><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>0</td><td>1</td><td>1</td><td>1</td><td>1</td><td>0</td><td>1</td><td>0</td><td>1</td><td>1</td></tr><tr><td>1</td><td>1</td><td>1</td><td>1</td><td>0</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>0</td><td>1</td><td>0</td><td>0</td><td>1</td></tr><tr><td>1</td><td>1</td><td>1</td><td>0</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>0</td><td>0</td><td>1</td><td>1</td><td>1</td></tr><tr><td>1</td><td>1</td><td>0</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>0</td><td>0</td><td>1</td><td>0</td><td>1</td></tr><tr><td>1</td><td>0</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>0</td><td>0</td><td>0</td><td>1</td><td>1</td></tr><tr><td>0</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>0</td><td>0</td><td>0</td><td>0</td><td>1</td></tr></table>

## 实例：键盘输入8421BCD码编码器

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/3eca088eae47ce68e423f0c727b07a1762824f70b4fc7d36e0b9979b1ee7f24a.jpg)


表达式：

$$
\mathbf {D} = \mathbf {S} _ {1} \mathbf {S} _ {3} \mathbf {S} _ {5} \mathbf {S} _ {7} \mathbf {S} _ {9}
$$

$$
\mathbf {C} = \mathbf {S} _ {2} \mathbf {S} _ {3} \mathbf {S} _ {6} \mathbf {S} _ {7}
$$

$$
\mathbf {B} = \mathbf {S} _ {4} \mathbf {S} _ {5} \mathbf {S} _ {6} \mathbf {S} _ {7}
$$

$$
\mathbf {A} = \mathbf {S _ {8}} \mathbf {S _ {9}}
$$

$$
G S = \mathrm{S} _ {0} A + B + C + D
$$

问题：当两个键同时按下时，输出 $A B C D \cdot$ 代码

如： $S _ { I ^ { \mathbf { A } _ { \mathbf { \theta } } } }$ 同时被按下， $A B C D = 1 0 0 1$ 代表哪个键？

$S _ { \delta } S _ { \delta }$ 同时被按下， $A B C D = 1 1 1 0$ ，非8421码！

## 2、优先编码器

## 优先编码器的提出：

实际应用中，经常有两个或更多输入编码信号同时有效。

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/44fd49263791cdbff9ab89b1c0efeeda65e7688163caba535a6fcf2d95927001.jpg)


必须根据轻重缓急，规定好这些外设允许操作的先后次序，即优先级别。

识别多个编码请求信号的优先级别，并进行相应编码的逻辑部件称为优先编码器。

## 实例：8线—3线二进制优先编码器CD4532

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/518d26cef222554f8e4a7e8916a8de4d581df2c2f123ff321ddc63c2b7312895.jpg)


EI：输入使能端，EO：输出使能端，GS：状态端

输入、输出：高电平有效；

输出编码（二进制码）是对应输入端口对应的8421BCD码


为什么要设计GS、EO输出信号？


<table><tr><td colspan="9">输入</td><td colspan="5">输出</td></tr><tr><td colspan="2">EI</td><td><eq>I_7</eq></td><td><eq>I_6</eq></td><td><eq>I_5</eq></td><td><eq>I_4</eq></td><td><eq>I_3</eq></td><td><eq>I_2</eq></td><td><eq>I_1</eq></td><td><eq>I_0</eq></td><td><eq>Y_2</eq></td><td><eq>Y_1</eq></td><td><eq>Y_0</eq></td><td>GS</td></tr><tr><td colspan="2">0</td><td>×</td><td>×</td><td>×</td><td>×</td><td>×</td><td>×</td><td>×</td><td>×</td><td>0</td><td>0</td><td>0</td><td>0</td></tr><tr><td colspan="2">1</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td></tr><tr><td></td><td>1</td><td>1</td><td>×</td><td>×</td><td>×</td><td>×</td><td>×</td><td>×</td><td>×</td><td>1</td><td>1</td><td>1</td><td>1</td></tr><tr><td></td><td>1</td><td>0</td><td>1</td><td>×</td><td>×</td><td>×</td><td>×</td><td>×</td><td>×</td><td>1</td><td>1</td><td>0</td><td>1</td></tr><tr><td></td><td>1</td><td>0</td><td>0</td><td>1</td><td>×</td><td>×</td><td>×</td><td>×</td><td>×</td><td>1</td><td>0</td><td>1</td><td>1</td></tr><tr><td></td><td>1</td><td>0</td><td>0</td><td>0</td><td>1</td><td>×</td><td>×</td><td>×</td><td>×</td><td>1</td><td>0</td><td>0</td><td>1</td></tr><tr><td></td><td>1</td><td>0</td><td>0</td><td>0</td><td>0</td><td>1</td><td>×</td><td>×</td><td>×</td><td>0</td><td>1</td><td>1</td><td>1</td></tr><tr><td></td><td>1</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td><td>1</td><td>×</td><td>×</td><td>0</td><td>1</td><td>0</td><td>1</td></tr><tr><td></td><td>1</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td><td>1</td><td>×</td><td>0</td><td>0</td><td>1</td><td>1</td></tr><tr><td></td><td>1</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td><td>1</td><td>0</td><td>0</td><td>0</td><td>1</td></tr></table>

## 思考：如何实现4─2 线优先编码器？

输入编码信号高电平有效，输出为二进制代码

输入编码信号优先级从高到低为 $I _ { 3 } \sim I _ { 0 }$ 

输入为编码信号 $I _ { 3 } \sim I _ { 0 }$ 输出为 $Y _ { 1 } Y _ { 0 }$ 

（1）列出功能表

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/9ea2ff6327b759d136fb507aef7b9746ed8df149c1d001af3e709236ea411104.jpg)


（2）写出逻辑表达式

$$
Y _ {1} = I _ {2} \overline {{I _ {3}}} + I _ {3}
$$

$$
Y _ {0} = I _ {1} I _ {2} I _ {3} + I _ {3}
$$

（3）画出逻辑电路（略）

4.2 译码器/数据分配器

1、译码器的定义与分类

译码：译码是编码的逆过程，它能将二进制码翻译成代表某特定含义的信号。(即电路的某种状态)

译码器：具有译码功能的逻辑电路称为译码器。

译码器的分类：

二进制译码器：普通二进制译码器、二—十进制译码器

 显示译码器

代码转换译码器：将一种代码转换成另一种代码。

## 2、典型译码器电路及应用

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/80f692e185951377a7c520b7388b4c332947e2955cb0c08200a8bf472e871b74.jpg)


逻辑符号

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/b6c015fe13a6a2d776ff826f07f88b67fd1dce2fc9c19421100317c8b2cf1e32.jpg)


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/6ef49ed3c05ff098dab4a6881ad52dec0c66670f5bba5b0917292b26fdf672b6.jpg)


## 典型译码器1：3线-8线译码器（74HC138）


内部逻辑图


## 3线-8线译码器（74HC138）功能表

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/74468af6d6c1cbd6591f1c6d2dad0f8892ac3840a3fddd2a57a62d69f365d866.jpg)


$$
\overline {{Y _ {i}}} = \bar {m} _ {i} \quad \overline {{Y _ {2}}} = \bar {A} _ {2} A _ {1} \bar {A} _ {0} = \bar {m} _ {2} \quad \overline {{Y _ {5}}} = \overline {{A _ {2}}} \overline {{A}} _ {1} A _ {0} = \bar {m} _ {5}
$$

译码器— 最小项产生器

## 3线-8线译码器（74HC138）

使能信号 $E _ { 3 } \mathbf { \hat { \cdot } }$ 高电平有效；

$E _ { 2 } , ~ E _ { I } :$ 为低电平有效

表达式： $E _ { i } = E _ { 3 } \cdot ( E _ { 2 } + E _ { 1 } ) \cdot m _ { i }$ 

使能信号有效时： $Y _ { i } = m _ { i }$ 

最小项译码器

输出低电平有效

只有一个端口有效：N取一译码器

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/cd735c6c1fa02c0cddbd08b1cb8613065b1d3d34f17f40a1e8e46bcf21ad0515.jpg)


逻辑符号

## 3线-8线译码器（74HC138）

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/da0ece759d8bbd367354f53c275463b1517a9b6ad6d126856a2323ce1ca3b3b3.jpg)


## C A0 1 16 VCC A1 Y0 A2 Y1 <sup>E2</sup>E<sub>3E</sub> Y2 Y3 Y4 Y7 Y5 GND 8 9 Y6

引脚排列

## 典型译码器2：2线-4线译码器的逻辑电路74x139


逻辑符号


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/11b7cbb620865dda6abecdcbb6e00cd0a12ad57ebc8c06a77cfb242dd11b8249.jpg)



内部逻辑图


## 典型译码器2：2线-4线译码器的逻辑电路74x139

$$
\begin{array}{c c} \text {1 / 2 74x139} \\ \hline \text {E} & Y _ {0} \\ & Y _ {1} \\ A _ {0} & Y _ {2} \\ A _ {1} & Y _ {3} \end{array}
$$

$$
Y _ {0} = E A _ {1} A _ {0}
$$

$$
Y _ {2} = E A _ {1} A _ {0}
$$

## 功能表

$$
\begin{array}{c c c} \text {输入} & \text {输出} \\ \hline \overline {{E}} A _ {1} A _ {0} & \overline {{Y}} _ {0} \overline {{Y}} _ {1} \overline {{Y}} _ {2} \overline {{Y}} _ {3} \\ \hline 1 \times \times & 1 1 1 1 \\ \hline 0 0 0 & 0 1 1 1 \\ 0 0 1 & 1 0 1 1 \\ 0 1 0 & 1 1 0 1 \\ 0 1 1 & 1 1 1 0 \end{array}
$$

$$
Y _ {1} = E A _ {1} A _ {0}
$$

$$
Y _ {3} = E A _ {1} A _ {0}
$$

## （2）译码器应用I—产生逻辑函数

3-8DC 表达式： $\underline { { Y } } _ { i } = E _ { 3 } \cdot ( E _ { 1 } + E _ { 2 } ) \cdot m _ { i }$ 

任何逻辑函数都可表示成最小项之和形式：

$$
F = \sum m _ {i} = \prod \overline {{m _ {i}}} = \prod \overline {{Y _ {i}}}
$$

所以可以用译码器和与非门实现逻辑函数。一般，n个输入端的译码器可实现n变量的逻辑函数。

## 实例1：用一片74HC138实现函数 $E ( A , B , C ) = A C + A B$

首先将函数式变换为最小项之和的形式

$$
\begin{array}{c} \text {+5V} \\ \text {C} \\ \text {B} \\ \text {A} \end{array} \begin{array}{c} \text {E3} \\ \text {E2} \\ \text {E1} \\ \text {74HC138} \\ \text {A0} \\ \text {A1} \\ \text {A2} \end{array} \begin{array}{c} \text {Y0} \\ \text {Y1} \\ \text {Y2} \\ \text {Y3} \\ \text {Y4} \\ \text {Y5} \\ \text {Y6} \\ \text {Y7} \end{array} \begin{array}{c} L = \overline {{A}} \overline {{B}} \overline {{C}} + \overline {{A}} B \overline {{C}} + A B \overline {{C}} + A B C \\ = m _ {0} + m _ {2} + m _ {6} + m _ {7} \\ = \overline {{m _ {0}}} \cdot \overline {{m _ {2}}} \cdot \overline {{m _ {6}}} \cdot \overline {{m _ {7}}} \\ = Y _ {0} \cdot Y _ {2} \cdot Y _ {6} \cdot Y _ {7} \end{array}
$$

在译码器的输出端加一个与非门，即可实现给定的组合逻辑函数。

实例2：设计用3-8译码器实现全减器功能的电路。


全减器真值表


<table><tr><td><eq>A_i</eq></td><td>0</td><td>0</td><td>0</td><td>0</td><td>1</td><td>1</td><td>1</td><td>1</td></tr><tr><td><eq>B_i</eq></td><td>0</td><td>0</td><td>1</td><td>1</td><td>0</td><td>0</td><td>1</td><td>1</td></tr><tr><td><eq>C_{i-1}</eq></td><td>0</td><td>1</td><td>0</td><td>1</td><td>0</td><td>1</td><td>0</td><td>1</td></tr><tr><td><eq>D_i</eq></td><td>0</td><td>1</td><td>1</td><td>0</td><td>1</td><td>0</td><td>0</td><td>1</td></tr><tr><td><eq>C_i</eq></td><td>0</td><td>1</td><td>1</td><td>1</td><td>0</td><td>0</td><td>0</td><td>1</td></tr></table>


解：表达式


A表示被减数， $\mathbf { B } _ { \mathrm { i } }$ 表示减数，D表示本位最终运算结果，即就是低位向本位借位最终结果，$\mathbf { { C _ { i - 1 } } }$ 表示低位是否向本位借位，C表示本位是否向高位借位。

$$
D _ {i} (A _ {i}, B _ {i}, C _ {i - 1}) = \sum m (1, 2, 4, 7) = m _ {1} \cdot m _ {2} \cdot m _ {4} \cdot m _ {7}
$$

$$
C _ {i} (A _ {i}, B _ {i}, C _ {i - 1}) = \sum m (1, 2, 3, 7) = m _ {1} \cdot m _ {2} \cdot m _ {3} \cdot m _ {7}
$$

$$
D _ {i} (A _ {i}, B _ {i}, C _ {i - 1}) = \overline {{m _ {1} \cdot m _ {2} \cdot m _ {4} \cdot m _ {7}}} \quad C _ {i} (A _ {i}, B _ {i}, C _ {i - 1}) = \overline {{m _ {1} \cdot m _ {2} \cdot m _ {3} \cdot m _ {7}}}
$$

把译码器输入 $\mathbf { \nabla } \cdot \mathbf { A _ { 1 } } \mathbf { \nabla } \cdot \mathbf { A _ { 0 } }$ 分别接全减器的输入 $\mathbf { A _ { i } } , \mathbf { B _ { i } } , \mathbf { C _ { i - 1 } }$ 则输出表达式变为：

$$
D _ {i} (A _ {2}, A _ {1}, A _ {0}) = m _ {1} \cdot m _ {2} \cdot m _ {4} \cdot m _ {7} = Y _ {1} \cdot Y _ {2} \cdot Y _ {4} \cdot Y _ {7}
$$

$$
C _ {i} (A _ {2}, A _ {1}, A _ {0}) = m _ {1} \cdot m _ {2} \cdot m _ {3} \cdot m _ {7} = Y _ {1} \cdot Y _ {2} \cdot Y _ {3} \cdot Y _ {7}
$$

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/32905291bcdac1a042dfc10d9c69172832d6a7df31eff6442517d3e18ece10fd.jpg)


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/065f4bfecfa5c8deb3ade1fd4bc2fb9320ddc02b9fdb37a332bc4d5db8fa590e.jpg)


全加器？

(2) 译码器应用II—计算机系统中
■ 计算机系统
➢ 内存地址译码
➢ 输入/输出设备选择
➢ CPU中的微指令译码（使能不同的功能部件）
■ 很多其他应用

## 实例1：Decoder application: Address Decoding

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/d0397031-a490-4e95-abd8-2e783fb45a88/b57fd16e1e8af269894c75ad3b401e5cac64e393778165abb14cd44ed07374fb.jpg)


Microprocessor instruction decoding 

## 实例2：Decoder application – Operation Decoding

输入 BCD 码

## (3)二-十进制译码器

功能：将8421BCD码译成为10个状态输出。

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/a037a51036ceec19457f4c40b7243390e30efdf83dad25dba55e2a5ab18edaf7.jpg)



二–十进制译码器的真值表


<table><tr><td colspan="15">对于BCD代码以外的伪码(1010~1111这6个代码)Y0~Y9均为高电平。</td></tr><tr><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td></tr><tr><td>1</td><td>0</td><td>0</td><td>0</td><td>1</td><td>1</td><td>0</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td></tr><tr><td>2</td><td>0</td><td>0</td><td>1</td><td>0</td><td>1</td><td>1</td><td>0</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td></tr><tr><td>3</td><td>0</td><td>0</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>0</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td></tr><tr><td>4</td><td>0</td><td>1</td><td>0</td><td>0</td><td>1</td><td>1</td><td>1</td><td>1</td><td>0</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td></tr><tr><td>5</td><td>0</td><td>1</td><td>0</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>0</td><td>1</td><td>1</td><td>1</td><td>1</td></tr><tr><td>6</td><td>0</td><td>1</td><td>1</td><td>0</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>0</td><td>1</td><td>1</td><td>1</td></tr><tr><td>7</td><td>0</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>0</td><td>1</td><td>1</td></tr><tr><td>8</td><td>1</td><td>0</td><td>0</td><td>0</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>0</td><td>1</td></tr><tr><td>9</td><td>1</td><td>0</td><td>0</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>0</td></tr></table>

## （4）显示译码器

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/304ccdd92a1f90e1130a462ea8f0a950daccccf576b043353589abf363f55e7b.jpg)


## （4）显示译码器

 LED: Light Emitting Diode发光二极管

 LCD: Liquid Crystal Display 液晶显示

七段数码显示译码器

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/306ddccba6d1aac54ec43003645a98024ebfa548305b889d8e838860f60e2089.jpg)



七段数码显示器


8 88 81 8 

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/35744c6f015288c6526b6fb3ab494d9dbe2e03a6581677f99e9367f5e3f9eaec.jpg)


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/60351976fc04583e9e201eeb83e64b26c4834b8ac4fdc66b3fac816a5aea5d1e.jpg)


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/91515549090a5f147370434e842175e5494ed4fa1402fafb4220b18c469abfad.jpg)


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/d248694f483d15cee5d711d2bfbcc2a5d0566257586cd0f8ac4f57c03854ab84.jpg)


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/6eaaed2ba08fb8bd56444a6c9cbcd5edd2ac4af82e770076f60f818aff6e2334.jpg)


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/719319e054a64715ec856828ffef6bdb4209222ceaf06f975a9181e4a362a84c.jpg)


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/7f17132944810352b6489f88c6700f0e8b6b9f427e3ea7d8daa956c0cab86707.jpg)


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/89d903c25ef92ff022cbf1ec9cd84aba40668def8fbaaa51e3cb98fd3d7a94bc.jpg)


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/feec04089aff53b83a7e1a7a26137d2e95f1dda9add698ee902e205c326c682e.jpg)


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/bb10b5fc5368281386fe617bcfeabf297702ea75a7c4aba2681689aab1b42bee.jpg)


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/f5f46c9ad0c0b8081da9920124d1a2b6b0d13bdedf9f55109a1f8e146952834d.jpg)


## 七段显示译码器

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/3fb0a579f74e09a1dee83c37cffa4b73d704371898ee8d620dc7662536c64824.jpg)



共阳极显示器



共阴极显示器



显示器分段布局图


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/3179978fa10e472d1d24eaed23176a1f85a121c8b24e839e875484c924d1ced9.jpg)


## 常用的集成七段显示译码器

----------CMOS七段显示译码器74HC4511

显示译码器与显示器的连接方式（共阴极驱动）

LT：灯测试输入；

BL：灭灯输入；

LE：锁存使能输入

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/39aab8b2155a7a6d4a1910b4107b4f4f528ff7bd80a8f0b11d10039811898a7c.jpg)



CMOS七段显示译码器74HC4511功能表


<table><tr><td rowspan="2">十进制或功能</td><td colspan="7">输入</td><td colspan="7">输出</td><td rowspan="2">字形</td></tr><tr><td><eq>LE</eq></td><td><eq>\overline{BL}</eq></td><td><eq>\overline{LT}</eq></td><td><eq>D_3</eq></td><td><eq>D_2</eq></td><td><eq>D_1</eq></td><td><eq>D_0</eq></td><td>a</td><td>b</td><td>c</td><td>d</td><td>e</td><td>f</td><td>g</td></tr><tr><td>0</td><td>0</td><td>1</td><td>1</td><td>0</td><td>0</td><td>0</td><td>0</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>0</td><td>0</td></tr><tr><td>1</td><td>0</td><td>1</td><td>1</td><td>0</td><td>0</td><td>0</td><td>1</td><td>0</td><td>1</td><td>1</td><td>0</td><td>0</td><td>0</td><td>0</td><td>1</td></tr><tr><td>2</td><td>0</td><td>1</td><td>1</td><td>0</td><td>0</td><td>1</td><td>0</td><td>1</td><td>1</td><td>0</td><td>1</td><td>1</td><td>0</td><td>1</td><td>2</td></tr><tr><td>3</td><td>0</td><td>1</td><td>1</td><td>0</td><td>0</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>0</td><td>0</td><td>1</td><td>3</td></tr><tr><td>4</td><td>0</td><td>1</td><td>1</td><td>0</td><td>1</td><td>0</td><td>0</td><td>0</td><td>1</td><td>1</td><td>0</td><td>0</td><td>1</td><td>1</td><td>4</td></tr><tr><td>5</td><td>0</td><td>1</td><td>1</td><td>0</td><td>1</td><td>0</td><td>1</td><td>1</td><td>0</td><td>1</td><td>1</td><td>0</td><td>1</td><td>1</td><td>5</td></tr><tr><td>6</td><td>0</td><td>1</td><td>1</td><td>0</td><td>1</td><td>1</td><td>0</td><td>0</td><td>0</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>6</td></tr><tr><td>7</td><td>0</td><td>1</td><td>1</td><td>0</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>0</td><td>0</td><td>0</td><td>0</td><td>7</td></tr><tr><td>8</td><td>0</td><td>1</td><td>1</td><td>1</td><td>0</td><td>0</td><td>0</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>8</td></tr><tr><td>9</td><td>0</td><td>1</td><td>1</td><td>1</td><td>0</td><td>0</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>0</td><td>1</td><td>1</td><td>9</td></tr><tr><td rowspan="2">十进制或功能</td><td colspan="3"></td><td colspan="4">输入</td><td colspan="7">输出</td><td rowspan="2">字形</td></tr><tr><td><eq>LE</eq></td><td><eq>\overline{BL}</eq></td><td><eq>\overline{LT}</eq></td><td><eq>D_3</eq></td><td><eq>D_2</eq></td><td><eq>D_1</eq></td><td><eq>D_0</eq></td><td>a</td><td>b</td><td>c</td><td>d</td><td>e</td><td>f</td><td>g</td></tr><tr><td>10</td><td>0</td><td>1</td><td>1</td><td>1</td><td>0</td><td>1</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td><td>熄灭</td></tr><tr><td>11</td><td>0</td><td>1</td><td>1</td><td>1</td><td>0</td><td>1</td><td>1</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td><td>熄灭</td></tr><tr><td>12</td><td>0</td><td>1</td><td>1</td><td>1</td><td>1</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td><td>熄灭</td></tr><tr><td>13</td><td>0</td><td>1</td><td>1</td><td>1</td><td>1</td><td>0</td><td>1</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td><td>熄灭</td></tr><tr><td>14</td><td>0</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td><td>熄灭</td></tr><tr><td>15</td><td>0</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td><td>熄灭</td></tr><tr><td>灯测试</td><td>×</td><td>×</td><td>0</td><td>×</td><td>×</td><td>×</td><td>×</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>8</td></tr><tr><td>灭灯</td><td>×</td><td>0</td><td>1</td><td>×</td><td>×</td><td>×</td><td>×</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td><td>熄灭</td></tr><tr><td>锁存</td><td>1</td><td>1</td><td>1</td><td>×</td><td>×</td><td>×</td><td>×</td><td colspan="7">*</td><td>*</td></tr></table>

实例： 由译码器、显示译码及4个七段显示器构成的4位动态显示电路如图所示，试分析工作原理。

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/caaa82fd9e40848e12b886a7db3612397fb5cb48b365ae8d25c7c52d7da0ef86.jpg)


位选择信号 $\mathbf { A l } _ { \bullet }$ A0控制 $Y _ { 3 } \sim Y _ { 0 }$ 依次产生低电平，使4个显示器轮流显示。要显示的数据组依次送到 $D _ { 3 } D _ { 2 } D _ { 1 } D _ { 0 }$ 分别在4个显示器上显示。利用人的视觉暂留时间，可以看到稳定的数字。

$$
2 5 \mathrm{Hz} <   f _ {\mathrm{c}} <   1 0 0 \mathrm{Hz}
$$

其它显示译码器:

 74LS47 

 7448 

## 数据分配器（DMUX）

## DEMUX

有一路数据输入，2n路数据输出

输入信号有3组

 数据输入（1路）

通道选择信号 $( \mathrm { n } \mathrm { | } \dot { \underline { { \mathbf { \Pi } } } } )$ :地址

信号

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/4cfeb2fcc8aa06f7c859f1cd5772c548eb345a612a8a92edcac5fed3f2f1ce33.jpg)


 使能信号

通道选择信号

$$
(\mathrm{S} _ {\mathrm{n-1}}, \mathrm{S} _ {\mathrm{n-2}}, \dots , \mathrm{S} _ {1}, \mathrm{S} _ {0})
$$

 将输入送到2n路数据输出中的

路（由通道选择信号指定)

## 实例1：

1:2 DEMUX 逻辑电路

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/da99a94dd9017048c34a0837d33b6bd02d5489c31ffabe29b72d5a55c89ae8f9.jpg)


G：数据输入

S：通道地址输入

$\bf { Y _ { 0 } } { \sim } \bf { Y _ { 1 } } \cdot \bf { \sigma }$ 数据输出

逻辑表达式

$$
Y _ {0} = G \cdot S
$$

$$
Y _ {1} = G \cdot S
$$

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/142f54da3779863af0f910f6ae8e7acd7b882b68b78388dacc621b50ac003588.jpg)



逻辑符号


## 1:2 DEMUX Verilog 描述

$$
Y _ {0} = G \cdot S
$$

$$
Y _ {1} = G \cdot S
$$

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/084f5c3bf5f5f3221ab6b221fe104c7e7baed2df491926955b994592d5a5a046.jpg)


module dmux1to2 $( \mathbf { G } , \mathbf { S } , \mathbf { Y } ) ;$ 

input $\mathbf { G } , \mathbf { S } ;$ 

output [1:0]Y; 

$$
\text { assign } \mathrm{Y} [ 0 ] = \sim \mathrm{S} \& \mathrm{G},
$$

$$
\mathrm{Y} [ 1 ] = \mathrm{S} \& \mathrm{G};
$$

endmodule 

module dmux1to2(G, S, Y); 

input $\mathbf { G } , \mathbf { S } ;$ 

output reg [1:0]Y; 

always $\textcircled{4} \textcircled { 1 } \textcircled { 4 } \textcircled { 5 }$ 

$$
\text { if } (S = = 1) \text { begin } Y [ 1 ] = G; Y [ 0 ] = 0; \text { end }
$$

else begin Y[0]=G; Y[1]=0;end 

endmodule 

## 实例2：

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/4682856d634a4f692cae89b7386505daf8852e524d464fb559e90c78b25cc8f5.jpg)



74139:2- 4 decoder


$$
Y _ {0} = \overline {{\overline {{S}} _ {1} \overline {{S}} _ {0} \cdot \overline {{G}}}}
$$

$$
Y _ {1} = S _ {1} S _ {0} \cdot G
$$

$$
Y _ {2} = \overline {{S _ {1} \overline {{S}} _ {0} \cdot \overline {{G}}}}
$$

$$
Y _ {3} = S _ {1} S _ {0} \cdot G
$$

<table><tr><td><eq>S_1</eq></td><td><eq>S_0</eq></td><td><eq>Y_0</eq></td><td><eq>Y_1</eq></td><td><eq>Y_2</eq></td><td><eq>Y_3</eq></td></tr><tr><td>0</td><td>0</td><td>G</td><td>1</td><td>1</td><td>1</td></tr><tr><td>0</td><td>1</td><td>1</td><td>G</td><td>1</td><td>1</td></tr><tr><td>1</td><td>0</td><td>1</td><td>1</td><td>G</td><td>1</td></tr><tr><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>G</td></tr></table>

$\mathbf { S _ { 1 } }$ $\bf { S _ { 0 } }$ $\bf { Y _ { 0 } }$ $\mathbf { Y _ { 1 } }$ ${ \bf Y } _ { 2 }$ ${ \bf Y } _ { 3 }$ 1:4 demux 的行为描述 0 0 G 1 10 Gmodule dmux1to4(G, S, Y);1 0 1 1 G 1input G;1 1 1 1 1 Ginput [1:0]S;output reg [3:0]Y;always $\textcircled{4} ( \mathbf { G } , \mathbf { S } )$ case (S)$2 ^ { \circ } \mathrm { b } 0 0 { \div } \mathrm { b e g i n Y } [ 0 ] { = } \mathrm { G } { \cdot } \mathrm { Y } [ 1 ] { = } 1 ; \mathrm { Y } [ 2 ] { = } 1 ; \mathrm { Y } [ 3 ] { = } 1 ; \mathrm { e n d }$ $2 ^ { \cdot } \mathrm { b } 0 1 { \div } \mathrm { b e g i n Y } [ 1 ] { = } \mathrm { G } ; \mathrm { Y } [ 0 ] { = } 1 ; \mathrm { Y } [ 2 ] { = } 1 ; \mathrm { Y } [ 3 ] { = } 1 ; \mathrm { e n d }$ $2 ^ { \cdot } \mathrm { b } 1 0 { \cdot } \mathrm { b e g i n Y } [ 2 ] { = } \mathrm { G } { \cdot } \mathrm { Y } [ 0 ] { = } 1 ; \mathrm { Y } [ 1 ] { = } 1 ; \mathrm { Y } [ 3 ] { = } 1 ; \mathrm { e n d }$ $2 ^ { \circ } \operatorname { b } 1 1 : \operatorname { b e g i n } \mathbf { Y } [ 3 ] { \stackrel { } { = } } \mathbf { G } ; \mathbf { Y } [ \mathbf { 0 } ] { \stackrel { } { = } } 1 ; \mathbf { Y } [ 1 ] { \stackrel { } { = } } 1 ; \mathbf { Y } [ 2 ] { \stackrel { } { = } } 1 ; { \mathrm { e n d } }$ default:begin $\mathbf { Y } [ 0 ] { \stackrel { = } { = } } 1 ^ { 9 } \mathbf { b } \mathbf { z } ; \mathbf { Y } [ 1 ] { \stackrel { = } { = } } 1 ^ { 9 } \mathbf { b } \mathbf { z } ; \mathbf { Y } [ 2 ] { \stackrel { = } { = } } 1 \mathbf { b } ^ { 2 } \mathbf { z } ; \mathbf { Y } [ 3 ] { \stackrel { = } { = } } 1 \mathbf { b } ^ { 3 } \mathbf { z } ; { \mathrm { e n d } }$ endcase

实例3：用3-8译码器实现数据分配器

表达式： $E _ { i } = E _ { 3 } \cdot ( E _ { 1 } + E _ { 2 } ) \cdot m _ { i }$ 

当 $E _ { 3 } { = } 1 , E _ { l } { = } 0$ 时： $Y _ { i } = E _ { 2 } \cdot m _ { i }$ 

如： $Y _ { 2 } = E _ { 2 } A B C$ 

$\scriptstyle { \frac { 1 } { 2 } } \Delta _ { 0 } \Delta _ { 1 } \Delta _ { 2 } = \mathrm { C B A } = 0 1 0$ 时

并 $\mathbf { \nabla } E _ { 2 } { \mathrm { = } } \mathbf { D }$ 

Y<sub>2</sub>=D 

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/345216f78b6e03635b6067b68644ddcece882078c119b5c3279f8d4a2e94e4cf.jpg)



74HC138译码器作为数据分配器时的功能表


<table><tr><td colspan="6">输入</td><td colspan="8">输出</td></tr><tr><td><eq>E_3</eq></td><td><eq>E_2</eq></td><td><eq>E_1</eq></td><td><eq>A_2</eq></td><td><eq>A_1</eq></td><td><eq>A_0</eq></td><td><eq>Y_0</eq></td><td><eq>Y_1</eq></td><td><eq>Y_2</eq></td><td><eq>Y_3</eq></td><td><eq>Y_4</eq></td><td><eq>Y_5</eq></td><td><eq>Y_6</eq></td><td><eq>Y_7</eq></td></tr><tr><td>0</td><td>X</td><td>0</td><td>X</td><td>X</td><td>X</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td></tr><tr><td>1</td><td>D</td><td>0</td><td>0</td><td>0</td><td>0</td><td>D</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td></tr><tr><td>1</td><td>D</td><td>0</td><td>0</td><td>0</td><td>1</td><td>1</td><td>D</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td></tr><tr><td>1</td><td>D</td><td>0</td><td>0</td><td>1</td><td>0</td><td>1</td><td>1</td><td>D</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td></tr><tr><td>1</td><td>D</td><td>0</td><td>0</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>D</td><td>1</td><td>1</td><td>1</td><td>1</td></tr><tr><td>1</td><td>D</td><td>0</td><td>1</td><td>0</td><td>0</td><td>1</td><td>1</td><td>1</td><td>1</td><td>D</td><td>1</td><td>1</td><td>1</td></tr><tr><td>1</td><td>D</td><td>0</td><td>1</td><td>0</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>D</td><td>1</td><td>1</td></tr><tr><td>1</td><td>D</td><td>0</td><td>1</td><td>1</td><td>0</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>D</td><td>1</td></tr><tr><td>1</td><td>D</td><td>0</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>D</td></tr></table>

## 数据选择器/多路选择器（MUX）

## MUX：

有多路数据输入，一路数据输出

有3组输入信号：

 数据输入（2n路）

通道选择信号 $( \mathrm { n } / \dot { \Sigma } )$ 地址信号

 使能信号

从2n路数据输入中选择一路（由通道选择信号指定）送到输出端

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/fdd5dfc88355fe31ba740e0f503ea2a9f6c854cd3606d0ba2d24e5154a619e03.jpg)


通道选择信号

$$
(S _ {n - 1}, S _ {n - 2}, \dots , S _ {1}, S _ {0})
$$

## 实例1：2选1数据选择器

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/bb7910c8ba5a7cc0bc256a99e63db4af0abb35e04c9fc80f9a9e639ba58864c3.jpg)


<table><tr><td>S</td><td>D1</td><td>D0</td><td colspan="2">Y</td></tr><tr><td>0</td><td>X</td><td>0</td><td>0</td><td rowspan="2">D0</td></tr><tr><td>0</td><td>X</td><td>1</td><td>1</td></tr><tr><td>1</td><td>0</td><td>X</td><td>0</td><td rowspan="2">D1</td></tr><tr><td>1</td><td>1</td><td>X</td><td>1</td></tr></table>

2选1数据选择器(MUX) Verilog 描述

$$
Y = D _ {0} \cdot \overline {{S}} + D _ {1} \cdot S
$$

<table><tr><td>S</td><td><eq>D_1</eq></td><td><eq>D_0</eq></td><td colspan="2">Y</td></tr><tr><td>0</td><td>X</td><td>0</td><td>0</td><td rowspan="2"><eq>D_0</eq></td></tr><tr><td>0</td><td>X</td><td>1</td><td>1</td></tr><tr><td>1</td><td>0</td><td>X</td><td>0</td><td rowspan="2"><eq>D_1</eq></td></tr><tr><td>1</td><td>1</td><td>X</td><td>1</td></tr></table>

```verilog
module mux2to1(
    input D1, D0, S,
    output Y
);
assign Y = (~S&D0)|(S&D1);
//assign Y = S? D1:D0;
endmodule

module mux2to1(
    input D1, D0, S,
    output reg Y
);
always @(D1, D0, S)
Y=S? D1:D0;
endmodule 
```

## 实例2：4选1数据选择器

## （1）逻辑电路

数据选择信号(地址)

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/a8f53e2f23909657eb0cb363ddb027e477be93228e726fdce462a880374614b1.jpg)



逻辑电路图


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/f5da6c510bdee30782a76cf11d4fdec8ca51e7e74e8b3c90fbd83231fa4ce09b.jpg)



逻辑符号


## （2）工作原理及逻辑功能

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/e9bc8952b5a2de4ea9b7156f1e0df84df165ef4d98b607537ed9980ca38b2e2b.jpg)



功能表


<table><tr><td colspan="2">选择输入</td><td>输出</td></tr><tr><td><eq>S_1</eq></td><td><eq>S_0</eq></td><td>Y</td></tr><tr><td>0</td><td>0</td><td><eq>D_0</eq></td></tr><tr><td>0</td><td>1</td><td><eq>D_1</eq></td></tr><tr><td>1</td><td>0</td><td><eq>D_2</eq></td></tr><tr><td>1</td><td>1</td><td><eq>D_3</eq></td></tr></table>

$$
Y = \overline {{S _ {1} S _ {0}}} D _ {0} + \overline {{S _ {1}}} S _ {0} D _ {1} + S _ {1} \overline {{S _ {0}}} D _ {2} + S _ {1} S _ {0} D _ {3}
$$

$$
Y = D _ {0} m _ {0} + D _ {1} m _ {1} + D _ {2} m _ {2} + D _ {3} m _ {3}
$$


数据选择器 一般结构


2<sup>n</sup>-to-1 MUX可由 $\bf { n - t o - } 2 ^ { n }$ 译码器构成（地址译码）

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/ea6bee7efaf1c4078b89c404f5dde2cef114b60a0167658278aa319e03a5e31b.jpg)


输出高电平有效

$$
Y = D _ {0} m _ {0} + D _ {1} m _ {1} + \dots + D _ {2 ^ {n} - 1} m _ {2 ^ {n} - 1} = \sum_ {i = 0} ^ {2 ^ {n} - 1} D _ {i} m _ {i}
$$

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/fbfd9e1ff34825834c1cc24137659ba7f0410b399e0ca24900fd020726776bb5.jpg)



三态门构成的MUX


## 常用的数据选择器MUX芯片：

 2-1MUX: 74157 

 4-1MUX: 74153, CD4052 

 8-1MUX: 74151, CD4051 

 16-1MUX: 74150 

## 常用的数据选择器MUX芯片：8选1—74HC151

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/281a4fa76072d1aa6e35f5d324a625abff70b6cc7ba1d2ee90f7c219a994b4c5.jpg)



74HC151逻辑符号



74HC151的功能表


<table><tr><td rowspan="3"></td><td colspan="4">输入</td><td colspan="2">输出</td></tr><tr><td rowspan="2">使能E</td><td colspan="3">选择</td><td rowspan="2">Y</td><td rowspan="2"><eq>\overline{Y}</eq></td></tr><tr><td>S2</td><td>S1</td><td>S0</td></tr><tr><td>·当E=0时</td><td>1</td><td>X</td><td>X</td><td>X</td><td>L</td><td>H</td></tr><tr><td rowspan="2"><eq>Y = \overline{S_2 S_1 S_0 D_0} + \overline{S_2 S_1 S_0 D_1} + \overline{S_2 S_1 S_0 D_2}</eq></td><td>0</td><td>0</td><td>0</td><td>0</td><td>D0</td><td><eq>\overline{D_0}</eq></td></tr><tr><td>0</td><td>0</td><td>0</td><td>1</td><td>D1</td><td><eq>\overline{D_1}</eq></td></tr><tr><td rowspan="2">+ <eq>\overline{S_2 S_1 S_0 D_3} + S_2 \overline{S_1 S_0 D_4} + S_2 \overline{S_1 S_0 D_5}</eq></td><td>0</td><td>0</td><td>1</td><td>0</td><td>D2</td><td><eq>\overline{D_2}</eq></td></tr><tr><td>0</td><td>0</td><td>1</td><td>1</td><td>D3</td><td><eq>\overline{D_3}</eq></td></tr><tr><td rowspan="2">+ <eq>S_2 S_1 \overline{S_0 D_6} + S_2 S_1 S_0 D_7</eq></td><td>0</td><td>1</td><td>0</td><td>0</td><td>D4</td><td><eq>\overline{D_4}</eq></td></tr><tr><td>0</td><td>1</td><td>0</td><td>1</td><td>D5</td><td><eq>\overline{D_5}</eq></td></tr><tr><td rowspan="2"><eq>Y = \sum_{i=0}^{7} D_i m_i</eq></td><td>0</td><td>1</td><td>1</td><td>0</td><td>D6</td><td><eq>\overline{D_6}</eq></td></tr><tr><td>0</td><td>1</td><td>1</td><td>1</td><td>D7</td><td><eq>\overline{D_7}</eq></td></tr></table>

## 数据选择器应用—实现逻辑函数

逻辑函数的一般形式： $F = \sum _ { i } m _ { i }$ MUX的输出表达式： $\sum _ { i = 2 ^ { n } m _ { i } . } ^ { }$ 

令逻辑函数中 ${ \pmb { m } } _ { i }$ 所对应MUX输出表达式中的 $\mathbf { \nabla } _ { D _ { i } = l }$ 其余项所对应的 $\mathbf { \nabla } _ { D _ { i } = \theta }$ ，即可用MUX实现逻辑函数。

一般，具有n 个选通端的MUX可实现n 变量的逻辑函数，最多可实现 ${ \pm } l$ 个变量的逻辑函数。

实例1：

试用数据选择器实现下列逻辑函数

①用4选1数据选择器实现 $L _ { 0 } = A B + A B$ 

②用2选1数据选择器和必要的逻辑门实现 $L _ { 1 } = A B + A C + B C$ 

$$
Y = S _ {1} S _ {0} D _ {0} + S _ {1} S _ {0} D _ {1} + S _ {1} S _ {0} D _ {2} + S _ {1} S _ {0} D _ {3}
$$

① 当 $S _ { 1 } = A , \ S _ { 0 } = B ,$ 

$$
D _ {0} = D _ {3} = 0, \quad D _ {1} = D _ {2} = 1
$$

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/f1dbef74e6c92351d846e2f81fb02754a837df59ec0dc81cf22372bd5032ee7b.jpg)


②用2选1数据选择器和必要的逻辑门实现 $L _ { 1 } = A B + A C + B C$ 2选1数据选择器只有1个选通端接输入A，表达式有3个变量。因此数据端需要输入2个变量。考察真值表B、C与 $L _ { 1 }$ 的关系。

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/2d3018c774b6e43e4a39e8cbb2a70a3e67e2962d92fc5d12911c51410e90fe11.jpg)



(c)


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/6fea7cf0a00c3c019a4aae4148fe4b6c574bc066b3413dcb0613578799b5c6d0.jpg)


## 实例2：用8-1选择器74151实现函数

$$
F (A, B, C) = A B C + A B C + A B C + A B C
$$

$$
\begin{array}{r l} & {\text {解:} F (A, B, C) = \overline {{A}} B C + A \overline {{B}} C + A B \overline {{C}} + A B C} \\ & {\qquad = m _ {3} + m _ {5} + m _ {6} + m _ {7}} \\ & {\qquad = m _ {0} \cdot 0 + m _ {1} \cdot 0 + m _ {2} \cdot 0 + m _ {3} \cdot 1 + m _ {4} \cdot 0 + m _ {5} \cdot 1 + m _ {6} \cdot 1 + m _ {7} \cdot 1} \\ & {\qquad = m _ {0} D _ {0} + m _ {1} D _ {1} + m _ {2} D _ {2} + m _ {3} D _ {3} + m _ {4} D _ {4} + m _ {5} D _ {5} + m _ {6} D _ {6} + m _ {7} D _ {7}} \\ & {\qquad D _ {0} = 0 \quad D _ {1} = 0 \quad D _ {2} = 0 \quad D _ {3} = 1 \quad D _ {4} = 0 \quad D _ {5} = 1 \quad D _ {6} = 1 \quad D _ {7} = 1} \end{array}
$$

令74151的通道选择信号 $S _ { 2 } , \ S _ { 1 } , \ S _ { 0 }$ 分别接A、B、C，数据输入端 $\mathbf { D _ { 0 } } , \mathbf { D _ { 1 } } , \mathbf { D _ { 2 } } , \mathbf { D _ { 4 } }$ 接低电平， $\mathbf { D } _ { 3 } , \mathbf { D } _ { 5 } , \mathbf { D } _ { 6 } , \mathbf { D } _ { 7 } ^ { \mathrm { ~ ~ } }$ 接高电平，即可实现电路。

## 实例2: 电路

$$
F (A, B, C) = A B C + A B C + A B C + A B C
$$

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/0588f5139401592ece171455eea5219a1e1d9ab6017570939eecdccf32a804b4.jpg)


实例3: 数据选择器构成查找表LUT

构成FPGA基本单元的逻辑块主要是查找表LUT。LUT实质是个小规模的存储器，以真值表的形式实现给定的逻辑函数。3输入LUT的结构及逻辑符号如图。

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/e43b1fb8fb4674f727e340903f621da19862f149529603da75567cd7fc7f040b.jpg)



(a) 结构


## 用查找表LUT实现逻辑函数

$$
L _ {1} = A B + A C + B C
$$

用LUT实现逻辑函数，变量A、B、C接选择输入端，对存储单元进行编程。

根据前面例题已知

$$
\begin{array}{r l} L _ {1} & = A B + A C + B C \\ & = \sum m (3, 4, 6, 7) \end{array}
$$

$$
D _ {0} = D _ {1} = D _ {2} = D _ {5} = 0
$$

$$
D _ {3} = D _ {4} = D _ {6} = D _ {7} = 1
$$

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/e834d26faacd8d5bcb7792f1d786714aa86551157621d5da3c2a02cc766b64ae.jpg)


小结:

利用数据选择器实现函数的一般步骤:（变量数=选通端数）

a、将函数变换成最小项表达式

b、地址信号 $S _ { 2 \star }$ $S _ { 1 \cdot }$ $S _ { \mathbf { 0 } }$ 作为函数的输入变量

c、处理数据输入 $\mathbf { \delta } D _ { 0 } { \sim } D _ { 7 }$ 信号电平。逻辑表达式中有

${ \pmb { m } } _ { \mathbf { i } } ~ _ { \mathbf { \bar { \jmath } } }$ 则相应 $\mathbf { \mathrm { \mathbf { { D } } _ { i } = 1 } }$ 其他的数据输入端均为0。

当变量数选通端数，考虑如何将某些变量接入数据端。

数据输入

## MUX vs DEMUX

MUX 

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/3480c36c9e62f5b36c7debb713a0a0520465826c73854e6e5d366faa53686833.jpg)



数据输出



通道选择信号


$$
(\mathrm{S} _ {\mathrm{n-1}}, \mathrm{S} _ {\mathrm{n-2}}, \dots , \mathrm{S} _ {1}, \mathrm{S} _ {0})
$$

DEMUX 

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/8173dea1ff0b86cad69d32b8349bb6c841670f598c0ba92185f54f2f8eac2c90.jpg)



通道选择信号


$$
(\mathrm{S} _ {\mathrm{n-1}}, \mathrm{S} _ {\mathrm{n-2}}, \dots , \mathrm{S} _ {1}, \mathrm{S} _ {0})
$$

## 数据选择器、数据分配器与总线的连接

这种信息传输的基本原理在通信系统、计算机网络系统、以及计算机内部各功能部件之间的信息转送等等都有广泛的应用。

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/74cf665e90272a8e5c557f3b5616544eab6d84fb8e1dd9493e594d16e4389fea.jpg)


## 课堂练习

用一个4:1MUX实现函数 $F = B C D + A B C$ （不能添加任何门）

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/f76215880c540a7567d71d33e1d8ff1b69900d441bb8502883332cc107f9b497.jpg)


## 数据选择器的扩展

1）位的扩展

用两片74151

组成二位八

选一的数据

选择器

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/45d427d33f23fafd6e344a898914ec14ad3aa7fc0056dbcf71c3e63fc8364bc0.jpg)


## 2）字的扩展

将两片

74LS151连

接成一个16

选1的数据

选择器

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/467adf53e427da95cac2bd09b70b1806a6e9b33d148552801eaa20b6c89f626d.jpg)


用3-8译码器实现数据分配器

## 数值比较器

数值比较器：对两个1位数字进行比较（A B），以判断其大小的逻辑电路。

1. 1位数值比较器(设计)

输入：两个一位二进制数 $A , B _ { o }$ 

输出： $F _ { A > B } = 1$ ，表示A大于B

$F _ { A ^ { < } B } = 1$ ，表示A小于B

$F _ { A = B } = 1 ,$ 表示A等于B

## 1位数值比较器

$$
F _ {A > B} = A \overline {{B}}
$$

$$
F _ {A <   B} = \overline {{A}} B
$$

$$
F _ {A = B} = \overline {{A}} \overline {{B}} + A B
$$

## 位数值比较器真值表

<table><tr><td colspan="2">输入</td><td colspan="3">输出</td></tr><tr><td>A</td><td>B</td><td><eq>F_{A&gt;B}</eq></td><td><eq>F_{A1000</td><td>\( F_{A=B}</eq></td></tr><tr><td>0</td><td>0</td><td>0</td><td>0</td><td>1</td></tr><tr><td>0</td><td>1</td><td>0</td><td>1</td><td>0</td></tr><tr><td>1</td><td>0</td><td>1</td><td>0</td><td>0</td></tr><tr><td>1</td><td>1</td><td>0</td><td>0</td><td>1</td></tr></table>

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/0b4d5f37dd9cc38b0fc112efc8415f67ba235b989d1b4563e3adec171b0a48a0.jpg)


2、2位数值比较器：

比较两个2位二进制数的大小的电路

输入：两个2位二进制数 $\scriptstyle A = A _ { 1 } A _ { 0 } \dotsc B = B _ { 1 } B _ { 0 }$ 

能否用1位数值比较器设计两位数值比较器?

用一位数值比较器设计多位数值比较器的原则

当高位 $( A _ { 1 } , ~ B _ { 1 } )$ 不相等时，无需比较低位 $( A _ { 0 } , \ B _ { 0 } )$ ，高位比较的结果就是两个数的比较结果。

当高位相等时，两数的比较结果由低位比较的结果决定。

## 真值表

<table><tr><td colspan="4">输入</td><td colspan="3">输出</td></tr><tr><td><eq>A_1</eq></td><td><eq>B_1</eq></td><td><eq>A_0</eq></td><td><eq>B_0</eq></td><td><eq>F_{A&gt;B}</eq></td><td><eq>F_{A0}</eq></td><td><eq>F_{A=B}</eq></td></tr><tr><td colspan="4"><eq>A_1 &gt; B_1</eq> ×</td><td>1</td><td>0</td><td>0</td></tr><tr><td colspan="4"><eq>A_1 &lt; B_1</eq> ×</td><td>0</td><td>1</td><td>0</td></tr><tr><td colspan="4"><eq>A_1 = B_1</eq> <eq>A_0 &gt; B_0</eq></td><td>1</td><td>0</td><td>0</td></tr><tr><td colspan="4"><eq>A_1 = B_1</eq> <eq>A_0 &lt; B_0</eq></td><td>0</td><td>1</td><td>0</td></tr><tr><td colspan="4"><eq>A_1 = B_1</eq> <eq>A_0 = B_0</eq></td><td>0</td><td>0</td><td>1</td></tr></table>

$$
F _ {\mathrm{A} > \mathrm{B}} = (A _ {1} > B _ {1}) + (A _ {1} = B _ {1}) (A _ {0} > B _ {0})
$$

$$
F _ {\mathrm{A} <   \mathrm{B}} = (A _ {1} <   B _ {1}) + (A _ {1} = B _ {1}) (A _ {0} <   B _ {0})
$$

$$
F _ {\mathrm{A} = \mathrm{B}} = (A _ {1} = B _ {1}) (A _ {0} = B _ {0})
$$

注意：上述不是真正的逻辑函数表达式，只示意逻辑关系。

$$
F _ {\mathrm{A} > \mathrm{B}} = (A _ {1} > B _ {1}) + (A _ {1} = B _ {1}) (A _ {0} > B _ {0})
$$

$$
F _ {\mathrm{A} = \mathrm{B}} = (A _ {1} = B _ {1}) (A _ {0} = B _ {0})
$$

$$
F _ {\mathrm{A} <   \mathrm{B}} = (A _ {1} <   B _ {1}) + (A _ {1} = B _ {1}) (A _ {0} <   B _ {0})
$$

## 两位数值比较器逻辑图

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/19c4a2a02e6a14b7c6c6bf4b0ec67a0a5c297e285698a18e32f2bdcc4f17367a.jpg)


## 3、 集成数值比较器

(1) 集成数值比较器74HC85的功能

74HC85是四位数值比较器，其工作原理和两位数值比较器相同。

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/072b868d966b8f507d42528e00d1eba566a3a6f3402c96b77412f75aa9ab8e73.jpg)



74HC85的示意框图



4位数值比较器74HC85的功能表


<table><tr><td colspan="8">输入</td><td colspan="3">输出</td></tr><tr><td><eq>A_3</eq> <eq>B_3</eq></td><td><eq>A_2</eq> <eq>B_2</eq></td><td><eq>A_1</eq> <eq>B_1</eq></td><td><eq>A_0</eq> <eq>B_0</eq></td><td><eq>I_{A&gt;B}</eq></td><td><eq>I_{A10000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000</td><td></td><td></td><td></td><td></td><td></td></tr><tr><td>\( A_3 &gt; B_3</eq></td><td>×</td><td>×</td><td>×</td><td>×</td><td>×</td><td>×</td><td>×</td><td>1</td><td>0</td><td>0</td></tr><tr><td><eq>A_3 &lt; B_3</eq></td><td>×</td><td>×</td><td>×</td><td>×</td><td>×</td><td>×</td><td>×</td><td>0</td><td>1</td><td>0</td></tr><tr><td><eq>A_3 = B_3</eq></td><td><eq>A_2 &gt; B_2</eq></td><td>×</td><td>×</td><td>×</td><td>×</td><td>×</td><td>×</td><td>1</td><td>0</td><td>0</td></tr><tr><td><eq>A_3 = B_3</eq></td><td><eq>A_2 &lt; B_2</eq></td><td>×</td><td>×</td><td>×</td><td>×</td><td>×</td><td>×</td><td>0</td><td>1</td><td>0</td></tr><tr><td><eq>A_3 = B_3</eq></td><td><eq>A_2 = B_2</eq></td><td><eq>A_1 &gt; B_1</eq></td><td>×</td><td>×</td><td>×</td><td>×</td><td>×</td><td>1</td><td>0</td><td>0</td></tr><tr><td><eq>A_3 = B_3</eq></td><td><eq>A_2 = B_2</eq></td><td><eq>A_1 &lt; B_1</eq></td><td>×</td><td>×</td><td>×</td><td>×</td><td>×</td><td>0</td><td>1</td><td>0</td></tr><tr><td><eq>A_3 = B_3</eq></td><td><eq>A_2 = B_2</eq></td><td><eq>A_1 = B_1</eq></td><td><eq>A_0 &gt; B_0</eq></td><td>×</td><td>×</td><td>×</td><td>×</td><td>1</td><td>0</td><td>0</td></tr><tr><td><eq>A_3 = B_3</eq></td><td><eq>A_2 = B_2</eq></td><td><eq>A_1 = B_1</eq></td><td><eq>A_0 &lt; B_0</eq></td><td>×</td><td>×</td><td>×</td><td>×</td><td>0</td><td>1</td><td>0</td></tr><tr><td><eq>A_3 = B_3</eq></td><td><eq>A_2 = B_2</eq></td><td><eq>A_1 = B_1</eq></td><td><eq>A_0 = B_0</eq></td><td>1</td><td>0</td><td>0</td><td>0</td><td>1</td><td>0</td><td>0</td></tr><tr><td><eq>A_3 = B_3</eq></td><td><eq>A_2 = B_2</eq></td><td><eq>A_1 = B_1</eq></td><td><eq>A_0 = B_0</eq></td><td>0</td><td>1</td><td>0</td><td>0</td><td>0</td><td>1</td><td>0</td></tr><tr><td><eq>A_3 = B_3</eq></td><td><eq>A_2 = B_2</eq></td><td><eq>A_1 = B_1</eq></td><td><eq>A_0 = B_0</eq></td><td>×</td><td>×</td><td>1</td><td>0</td><td>0</td><td>0</td><td>1</td></tr><tr><td><eq>A_3 = B_3</eq></td><td><eq>A_2 = B_2</eq></td><td><eq>A_1 = B_1</eq></td><td><eq>A_0 = B_0</eq></td><td>1</td><td>1</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td></tr><tr><td><eq>A_3 = B_3</eq></td><td><eq>A_2 = B_2</eq></td><td><eq>A_1 = B_1</eq></td><td><eq>A_0 = B_0</eq></td><td>0</td><td>0</td><td>0</td><td>1</td><td>1</td><td>0</td><td>0</td></tr></table>

## 4、集成数值比较器的位数扩展

用两片74HC85组成8位数值比较器（串联扩展方式）。

输入: $\Delta / = \Delta / \mid _ { 7 } A / / \mid _ { 5 } A / / \mid _ { 4 } A / \mid _ { 3 } A / \mid _ { 2 } A / \mid _ { 1 } A$ B=B<sub>7</sub>B<sub>6</sub>B<sub>5</sub>B<sub>4</sub>B<sub>3</sub> B<sub>2</sub>B<sub>1</sub>B<sub>0</sub>

输出: $F _ { A } { > } _ { B } F _ { A } { < } _ { B } F _ { A } { = } B$ 

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/ccd801251f2952ac71bdefc0d449d851395996fef79b9d0a858c44467c0edc77.jpg)


## 采用串联扩展方式数值比较器

用两片74HC85组成16位数值比较器（串联扩展方式）。

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/9d2e96d163260b4c69dc59356cf57bb8486fe6075b86766d22f266e7d425da0f.jpg)


问题：如果每一片延迟时间为10ns，16位串行比较器延迟时间？


用74HC85组成16位数值比较器的并联扩展方式。


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/fff4373b44eb3907dc8fbcc739771a1e85d8ff73053a958cbca1e5ecb4677ca6.jpg)



问题：如果每一片延迟时间为10ns，16位并行比较器延迟时间？


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/0f0fbbb3006968bf1cca187bd8cd0db7f6d637e0391cfc30b2ed06013a265f5d.jpg)


## 算术运算电路

## 1、半加器和全加器

两个1位二进制数相加时，不考虑低位来的进位的加法---半加在两个1位二进制数相加时，考虑低位进位的加---全加加法器分为半加器和全加器两种。

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/3e358fbc961b02bb5b7230754e129a9c5b7365a2b8486cd82023ea6f6e4ee925.jpg)


(1) 1位半加器（Half Adder）

不考虑低位进位，将两个1位二进制数A、B相加的器件。

•半加器的真值表

• 逻辑表达式

$$
S = \overline {{A}} \overline {{B}} + A \overline {{B}}
$$

$$
C = A B
$$

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/e276100111fd0b4499436e68b6662ff841ccd2d52e3ca718bf1a7b3e4abd72ee.jpg)



逻辑图


## (1) 1位半加器（Half Adder）的Verilog描述

```verilog
module half_adder(A, B, S, C);
input A, B;
output S, C;
assign S = ~A&B|(~B&A);
assign C=A&B;
endmodule 
```

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/038677a9bb167c174add68ec82e4341f42b9ea0ef667819fe848c96a3f07b3aa.jpg)


$$
S = \overline {{A}} \overline {{B}} + A \overline {{B}}
$$

$$
C = A B
$$

## (2) 全加器（Full Adder）

全加器能进行加数、被加数和低位来的进位信号相加，并根据求和结果给出该位的进位信号。


全加器真值表


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/a2d6a05f8362a4f531ec7eb4d3584fd4e389ed363e377f72e4df900d0fb51122.jpg)


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/0678e9b254e3646d6449e05eaa393a8ade3c5ff250a29f7d3814738edb779c35.jpg)


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/037480d4b579087f1a6950c86b414e9ac77d2974ae1162171a3c4345130d00ce.jpg)


于是可得全加器的逻辑表达式为

$$
\begin{array}{r l} S & = \overline {{A}} \overline {{B}} C _ {\mathrm{i}} + \overline {{A}} B \overline {{C}} _ {\mathrm{i}} + A \overline {{B}} \overline {{C}} _ {\mathrm{i}} + A B C _ {\mathrm{i}} \\ & = A \oplus B \oplus C _ {\mathrm{i}} \end{array}
$$

$$
\begin{array}{r l} C _ {\mathrm{o}} & = A B + A \overline {{B}} C _ {\mathrm{i}} + \overline {{A}} B C _ {\mathrm{i}} \\ & = A B + (A \oplus B) C _ {\mathrm{i}} \end{array}
$$

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/824ff961b7fc2e301e8fbeca7367470614c618adac67532762d5ad3c57781e92.jpg)


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/3f2f6a8cb8089ee0afd73344d422337e5fa7ab5b0ce362f5c612ca32a6524ae5.jpg)


你能用74151\74138设计全加器吗?

用这两种器件组成逻辑函数产生电路，有什么不同?

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/1befad09c1c5a1ed9b51a1436a9f42ac81eebc1f2e2eaccc486ddf9708b5c30d.jpg)


//Description of 1-bit full adder 

module fulladder $( \mathrm { S } , \mathrm { C o } , \mathrm { A } , \mathrm { B } , \mathrm { C i } ) ;$ 

input A, B, Ci; 

output S, Co; 

wire S1, D1, D2; //内部节点信号

//Instantiate the halfadder 

half_adder HA1 (S1,D1,A,B); 

half_adder HA2 (S,D2,S1,Ci); 

or g1(Co,D2,D1); 

## 加法器的应用

## 全加器真值表

<table><tr><td>A</td><td>B</td><td><eq>C_{i-1}</eq></td><td>S</td><td><eq>C_i</eq></td></tr><tr><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td></tr><tr><td>0</td><td>0</td><td>1</td><td>1</td><td>0</td></tr><tr><td>0</td><td>1</td><td>0</td><td>1</td><td>0</td></tr><tr><td>0</td><td>1</td><td>1</td><td>0</td><td>1</td></tr><tr><td>1</td><td>0</td><td>0</td><td>1</td><td>0</td></tr><tr><td>1</td><td>0</td><td>1</td><td>0</td><td>1</td></tr><tr><td>1</td><td>1</td><td>0</td><td>0</td><td>1</td></tr><tr><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td></tr></table>

ABC有奇数个1时S为1；

ABC有偶数个1和全为0时

S为0。

----用全加器组成三位二进制代码奇偶校验器

用全加器组成八位二进制代码

奇偶校验器，电路应如何连接？

## 2、多位数加法器

•如何用1位全加器实现两个四位二进制数相加？

$$
A _ {3} A _ {2} A _ {1} A _ {0} + B _ {3} B _ {2} B _ {1} B _ {0} = ?
$$

（1）串行进位加法器

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/f17722717e3a2aad727682095b9acca328a13cf48bb93c9809cd388c2bbffd96.jpg)


低位的进位信号送给邻近高位作为输入信号，采用串行进位加法器运算速度不高。

module _4bit_adder (S, C3, A, B, C_1); 

output [3:0] S; 

wire C0, C1, C2; //内部进位信号

4位全加器的描述

--调用1位全加器

## Verilog的分模块、分层次的电路设计

分层次的电路设计:在电路设计中，将两个或多个模块组合起来描述电路逻辑功能的设计方法。

设计方法：自顶向下和自底向上两种常用的设计方法

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/8d7fd88d25d114392c9ef6d475ff9396cbfd475ea1d1238dc14e7fd8e4bc0f3a.jpg)


module halfadder (S, C, A, B); 

input A, B; 

output S, C; 

xor (S, A, B); 

and (C, A, B); 

半加器的门级描述

endmodule 

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/2ccc851336dd6adb187bcbe2f5a9ead6d418d6d40278e86677d5b42d81d30d89.jpg)



endmodule


module fulladder (S, CO, A, B, CI); 

input A,B,CI; 

output S,CO; 

wire S1,D1,D2; //内部节点信号

halfadder HA1 (S1, D1, A, B); 

halfadder HA2 (S, D2, S1, CI); 

-调用半加器

or g1(CO, D2, D1); 

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/64cbebc43e63f2fca74a67fbd8ee38bf16d3ea82de36599db69bf0e44bd4a52e.jpg)


module _4bit_adder (S, C3, A, B, C_1); 

input [3:0] A, B; 

input C_1; 

output [3:0] S; 

output C3; 

wire C0, C1, C2; //内部进位信号

FA3 (S[3],C3,A[3],B[3],C2); 

4位全加器的描述

## (2) 超前进位加法器

提高运算速度的基本思想：设计进位信号产生电路，在输入每位的加数和被加数时，同时获得该位全加的进位信号，而无需等待最低位的进位信号。

定义第i 位的进位信号 $( C _ { \mathrm { i } } )$ 

$$
C _ {i} = A _ {i} B _ {i} + (A _ {i} \oplus B _ {i}) C _ {i - 1}
$$

定义两个中间变量 $G _ { \mathrm { i } }$ 和 $P _ { \mathrm { i } }$ ：

$$
G _ {i} = A _ {i} B _ {i}
$$

$$
P _ {i} = (A _ {i} \oplus B _ {i})
$$

$$
C _ {i} = G _ {i} + P _ {i} C _ {i - 1} \quad S _ {i} = A _ {i} \oplus B _ {i} \oplus C _ {i - 1} = P _ {i} \oplus C _ {i - 1}
$$

4位全加器进位信号的产生：

由于 $C _ { \mathrm { i } } { = } G _ { \mathrm { i } } { + } P _ { \mathrm { i } } C _ { \mathrm { i - 1 } }$ 

$$
[ \boldsymbol {G} _ {i} = \boldsymbol {A} _ {i} \boldsymbol {B} _ {i}; \boldsymbol {P} _ {i} = (\boldsymbol {A} _ {i} \oplus \boldsymbol {B} _ {i}) ]
$$

$$
C _ {0} = G _ {0} + P _ {0} C _ {- 1}
$$

$$
C _ {1} = G _ {1} + P _ {1} C _ {0}
$$

$$
C _ {1} = G _ {1} + P _ {1} G _ {0} + P _ {1} P _ {0} C _ {- 1}
$$

$$
C _ {2} = G _ {2} + P _ {2} C _ {1}
$$

$$
C _ {2} = G _ {2} + P _ {2} G _ {1} + P _ {2} P _ {1} G _ {0} + P _ {2} P _ {1} P _ {0} C _ {- 1}
$$

$$
C _ {3} = G _ {3} + P _ {3} C _ {2} = G _ {3} + P _ {3} (G _ {2} + P _ {2} C _ {1}) = G _ {3} + P _ {3} G _ {2} + P _ {3} P _ {2} C _ {1}
$$

$$
= G _ {3} + P _ {3} G _ {2} + P _ {3} P _ {2} \left(G _ {1} + P _ {1} C _ {0}\right)
$$

$$
C _ {3} = G _ {3} + P _ {3} G _ {2} + P _ {3} P _ {2} G _ {1} + P _ {3} P _ {2} P _ {1} \left(G _ {0} + P _ {0} C _ {- 1}\right)
$$

进位信号只由被加数、加数和 $\bf { C _ { - 1 } }$ 决定，而与其它低位的进位无关。提高了速度，但位数增加时，进位电路复杂度增加。

## 超前进位产生电路

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/fc60718362c9623ecfa5fbc0d2d6dfdecd605a28093bcd34bf873876e4c9f867.jpg)



74HC283逻辑框图


## 3、超前进位加法器74LS283的应用

例1.用两片74LS283构成一个8位二进制数加法器。

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/a499c5b92caa61f91004f38f69c8b831e7c1adbdb85073eea1f96369f07e54f3.jpg)


在片内是超前进位，而片与片之间是串行进位。

## 例. 用74283构成将8421BCD码转换为余3码的

码制转换电路。

## 4、减法运算

若n位二进制的原码为 $N _ { \sqrt { \Xi } } ,$ 则与它相对应的2的补码为

$$
N _ {\text {补}} = 2 ^ {N} - N _ {\text {原}}
$$

补码与反码的关系式

$$
N _ {\text {补}} = N _ {\text {反}} + 1
$$

设两个数A、B相减，利用以上两式

可得

$$
A - B = A + B _ {\text {补}} - 2 ^ {n} = A + B _ {\text {反}} + 1 - 2 ^ {n}
$$

在实际应用中，通常是将减法运算变为加法运算来处理，即采用加补码的方法完成减法运算。

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/5e0b65c5be3cebff15693f70d76b12f568c8e5a4050558246fa3a20d71bdc4b8.jpg)


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/f57b369dd19310600be2f672550a874974374a8da15cbe0e6bd30ace21cc9ff8.jpg)


1） $A - B \geq 0$ 的情况。

2） $A { \mathrm { - } } B < \mathbf { 0 }$ 的情况。

$$
A = 0 1 0 1, B = 0 0 1 0
$$

$$
A = 0 0 0 1, B = 0 1 0 1
$$

## 舍弃

## 舍弃

当 $A - B \geq 0$ 时，舍弃的进位为1，所得结果就是差的原码，不需再求反补。

当A–B < 0时，舍弃的进位为0，所得结果是补码，要得到原码需再求补。

## 输出为原码的4位减法运算逻辑图

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/17e40c512b4bfce76dd6bb41ec86d1ca21c9c6f71685246f32af18dec5015308.jpg)


## 5 组合可编程逻辑器件

5.1 PLD的结构、表示方法及分类

5.2 组合逻辑电路的PLD实现

## 5.1 组合可编程逻辑器件

可编程逻辑器件是一种可以由用户定义和设置逻辑功能的器件。该类器件具有逻辑功能实现灵活、集成度高、处理速度快和可靠性高等特点。

## PLD的结构、表示方法及分类

## 1、PLD的基本结构

•可由或阵列直接输出，构成组合输出；

• 通过寄存器输出，构成时序方式输出。

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/6a868f3c2b5ae16d6a6fb04e321dda73d524a55ff2650d1e9d4cbdabf0538adc.jpg)


## 1、PLD的基本结构

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/2b51b80ef250f0a5e61b465710740b0830618ba0d317b7b5c5ac5ce682053cc6.jpg)


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/9c8cdd41975767f0b7b7177c3f155abf98834f8f58a766899c21db6ff4439719.jpg)


## 2. PLD的逻辑符号表示方法

(1) 连接的方式

硬线连接单元

被编程接通单

被编程擦除单元

## (2) 基本门电路的表示方式

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/3de6488eb91994eab7559967fffb95d4fb5916dcdf79923eacec326b0a80062f.jpg)


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/3c286cf985555cea7528df496f82443aa50f7b4ef01f1f0f221d98780456b3bd.jpg)


## (3) 编程连接技术

## PLD表示的与门


熔丝工艺的与门原理图


(3) 编程连接技术

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/840a240e81779d9e286cf7e81ebf9f4e70724b8010398887b10b73d6800f2ff6.jpg)


A B C有一个输入低电平0V

A B C三个都输入高电平+5V

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/55b04327bd56814fdb3bedd0acc88d09f892f71921b78d63a46ed2c3233d5459.jpg)


$$
L = A \cdot B \cdot C
$$

## (3) 编程连接技术

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/26a8a730f4a60bc4f313d8ddd774696e63dc756765594a840655f40c41a62871.jpg)


连接连接 连接断开 连接连接 断开断开

A B C 中有一个为0

A B C 都为1

输出为1。

$$
L = A B C
$$

L=AC 

器件的开关状态不同,电路实现逻辑函数也就不同

## (4) 浮栅MOS管开关

叠栅注入MOS(SIMOS)管

浮栅MOS管

浮栅隧道氧化层MOS(Flotox MOS)管

快闪(Flash)叠栅MOS管

用不同的浮栅MOS管连接的PLD，编程信息的擦除方法也不同。SIMOS管连接的PLD，采用紫外光照射擦除；Flotox MOS管和快闪叠栅MOS管，采用电擦除方法。

## a. 叠栅注入MOS(SIMOS)管

当浮栅上带有负电荷时，使得MOS管的当浮栅上没有电荷时，给控制栅加上大于 $\mathbf { V } _ { \mathbf { T 1 } }$ 电压变高，如的控制电压，果给控制栅加MOS管导通。

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/4de2d48a26ad192ce961107481b9efc2b085c92236e2c35c5123b468ac17a7ef.jpg)


若要擦除，可用紫外线或X射线，距管子2厘米处照射15-20分钟。

## a. 叠栅注入MOS(SIMOS)管

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/e9290ad1ec2323a2507d2b06c13d25eda6d73630c1728f605ef45b8003aad8d7.jpg)


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/249638b59d842ec834e0822a3768211fdec492f87ca7c451b65d89ba3c9681fd.jpg)


a. 叠栅注入MOS(SIMOS)管

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/538bdb57e0a7799329d57d4ab9a18a3b79440e8de541d2046f9e04113fa0dfe5.jpg)


断开 连接 连接 断开

## b. 浮栅隧道氧化层MOS(Flotox MOS)管

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/34456f259dae20a8e0bc410e4772d54ab04df57cc940827de28d9b5cb83b367b.jpg)


浮栅延长区与漏区N+之间的交叠处有一个厚度约为80A(埃)的薄绝缘层— 遂道区。

当遂道区的电场强度大到一定程度，使漏区与浮栅间出现导电遂道，形成电流将浮栅电荷泄放掉。

遂道MOS管是用电擦除的，擦除速度快。

## c.快闪叠栅MOS管开关 （Flash Memory) （自学）

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/4abd05c33b135d7803e331f8a88dfc91b4c03295bbbb4db0dd207f67f66bcbb3.jpg)


## 结构特点:

1.闪速存储器存储单元MOS管的源极N+区大于漏极N+区，而SIMOS管的源极N+区和漏极N+区是对称的；

2.浮栅到P型衬底间的氧化绝缘层比SIMOS管的更薄。

特点：结构简单、集成度高、

编程可靠、擦除快捷。

## 3. PLD的分类

## （1）按集成密度划分为

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/b920efdc60bfe512bf6270e80d85d9cc9f6703ba1f722464e08f690c6035ed79.jpg)


（2）按结构特点划分

简单PLD (PAL，GAL)

复杂的可编程器件(CPLD) :

CPLD的代表芯片如：Altera的MAX系列

 现场可编程门阵列(FPGA)

## （3）按PLD中的与、或阵列是否编程分

## PLD中的三种与、或阵列

与阵列固定，或阵列可编程(PROM)

与阵列、或阵列均可编程(PLA)

与阵列可编程，或阵列固定(PAL和GAL等)

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/35ffd43c25c8a0fab929fa599a7776c366cf3577db5faedd0d2bb7514836d161.jpg)


## 5.2 组合逻辑电路的PLD实现

例1 由PLA构成的逻辑电路如图所示，试写出该电路的逻辑表达式，并确定其逻辑功能。

写出该电路的逻辑表达式：

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/818be0a75f8113a9876960f4374fdb7fe8ddbe84a535fb4ec50d22dab038e58d.jpg)


## 全加器

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/27cfbb4cc48065b9ba56ad639aa79fe9bf6c95ba7c26fbc6674d02b337767153.jpg)


$$
S _ {n} = A _ {n} B _ {n} C _ {n} + A _ {n} B _ {n} C _ {n} + A _ {n} B _ {n} C _ {n} + A _ {n} B _ {n} C _ {n}
$$

$$
C _ {n + 1} = A _ {n} B _ {n} + A _ {n} C _ {n} + B _ {n} C _ {n}
$$

## 例题2

$$
L _ {1} = A \oplus B
$$

$$
L _ {0} = A \odot B
$$

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/a98a24c92aaa2102927ca6e6440a0d59ed3993ef4201e3d7cc78ab890bcf8aa2.jpg)


组合逻辑电路——总结
1、组合逻辑电路的分析
2、组合逻辑电路的设计
3、组合逻辑电路中的竞争和冒险
4、若干典型的组合逻辑电路
5、组合可编程逻辑器件
6、用Verilog HDL描述组合逻辑电路

1. 组合逻辑电路的分析方法
一、组合逻辑电路分析
根据已知逻辑电路，经分析确定电路的逻辑功能。
二、组合逻辑电路的分析步骤：
1、由逻辑图写出各输出端的逻辑表达式；
2、化简和变换逻辑表达式；
3、列出真值表；
4、根据真值表或逻辑表达式，经分析最后确定其功能。

## 2、组合逻辑电路的设计

## 2.1 组合逻辑电路的设计过程

一、组合逻辑电路的设计：根据实际逻辑问题，求出所要求逻辑功能的最简单逻辑电路。

## 二、组合逻辑电路的设计步骤

1、逻辑抽象：根据实际逻辑问题的因果关系确定输入、输出变量，并定义逻辑状态的含义；

2、根据逻辑描述列出真值表；

3、由真值表写出逻辑表达式；

4、简化和变换逻辑表达式，画出逻辑图。

3、若干典型的组合逻辑电路
4.1 编码器
4.2 译码器/数据分配器
4.3 数据选择器
4.4 数值比较器
4.5 算术运算电路

## 6、 用VerilogHDL描述组合逻辑电路

6.1组合逻辑电路的建模

6.2 分模块、分层次的电路设计

## 组合逻辑电路的建模

 结构描述建模：门级建模

数据流建模：assign

行为级建模

## 组合逻辑电路的建模

always结构

过程赋值语句

块语句: begin-end或fork-join

 条件语句: if-else, case(casex、casez)-endcase

循环语句：for

混合建模

## 数据流描述模块

## 数据流描述

根据信号（变量）之间的逻辑关系，采用连续赋值语句（assign）描述逻辑电路的方式，称为数据流描述。

狭义理解：将传统意义上的“逻辑表达式”运用Verilog HDL中的运算符，改变成连续赋值语句（assign语句）中的表达式。

## 数据流描述模块的设计模型

Verilog数据流描述模块基本结构

## module 模块名 （端口列表）;

端口定义input 输入端口；output 输出端口；

数据类型说明wire；

逻辑功能定义assign <逻辑表达式1>；assign <逻辑表达式n>；

endmodule 

## assign 语句用法— 赋值目标

●变量（标量）

wire a , b ; 

assign a = b ; 

●向量中某一位wire [7:0] a , b ;assign a[3] = b[3] ;

●向量

wire [7:0] a , b ; 

●向量中某几位

wire [7:0] a , b ; 

assign a[3:2] = b[3:2] ; 

●拼接

wire a , b ; wire [2:1] c ; assign {a , b} = c ; 

## assign 语句用法— 语句结构

```txt
wire [7:0] a, b;
assign a[0] = b[0];
assign a[1] = b[1];
assign a[2] = b[2];
assign a[3] = b[3];
assign a[4] = b[4];
assign a[5] = b[5];
assign a[6] = b[6]; 
```

$$
\mathbf {a} [ \mathbf {0} ] = \mathbf {b} [ \mathbf {0} ],
$$

$$
\mathbf {a} [ \mathbf {1} ] = \mathbf {b} [ \mathbf {1} ],
$$

$$
\mathbf {a} [ 2 ] = \mathbf {b} [ 2 ],
$$

$$
\mathbf {a} [ 3 ] = \mathbf {b} [ 3 ],
$$

$$
\mathbf {a} [ 4 ] = \mathbf {b} [ 4 ],
$$

$$
\mathbf {a} [ 5 ] = \mathbf {b} [ 5 ],
$$

$$
\mathbf {a} [ 6 ] = \mathbf {b} [ 6 ];
$$

## 实例1: 2选1数据选择器的数据流建模

module mux2to1( D1, D0, S, Y); 

input D1, D0, S; 

output wire Y; 

assign $\mathbf { Y } = ( \mathbf { - S } \mathbf { \& } \mathbf { D 0 } ) | ( \mathbf { S } \mathbf { \& } \mathbf { D 1 } ) ;$ 

endmodule 

<table><tr><td>S</td><td>D1</td><td>D0</td><td colspan="2">Y</td></tr><tr><td>0</td><td>X</td><td>0</td><td>0</td><td rowspan="2">D0</td></tr><tr><td>0</td><td>X</td><td>1</td><td>1</td></tr><tr><td>1</td><td>0</td><td>X</td><td>0</td><td rowspan="2">D1</td></tr><tr><td>1</td><td>1</td><td>X</td><td>1</td></tr></table>

$$
Y = D _ {0} \cdot \bar {S} + D _ {1} \cdot S
$$

## 实例1: 2选1数据选择器的数据流建模

```verilog
module mux2to1(
    input D1, D0, S,
    output Y
);
assign Y = (~S&D0)|(S&D1);
endmodule 
```

<table><tr><td>S</td><td><eq>D_1</eq></td><td><eq>D_0</eq></td><td colspan="2">Y</td></tr><tr><td>0</td><td>X</td><td>0</td><td>0</td><td rowspan="2"><eq>D_0</eq></td></tr><tr><td>0</td><td>X</td><td>1</td><td>1</td></tr><tr><td>1</td><td>0</td><td>X</td><td>0</td><td rowspan="2"><eq>D_1</eq></td></tr><tr><td>1</td><td>1</td><td>X</td><td>1</td></tr></table>

$$
Y = D _ {0} \cdot \overline {{S}} + D _ {1} \cdot S
$$

## 实例2: 2线-4线译码器的数据流建模

module decoder_df ( 

input A1, A0, E, 

Output[3:0] Y 

assign 

$$
\mathbf {Y} [ \mathbf {0} ] = \sim (\sim \mathbf {A 1} \& \sim \mathbf {A 0} \& \sim \mathbf {E}),
$$

$$
\mathbf {Y} [ \mathbf {1} ] = \sim (\sim \mathbf {A 1} \& \mathbf {A 0} \& \sim \mathbf {E}),
$$

$$
\mathbf {Y} [ 2 ] = \sim (\mathbf {A 1} \& \sim \mathbf {A 0} \& \sim \mathbf {E}),
$$

$$
\mathbf {Y} [ 3 ] = \sim (\mathbf {A 1} \& \mathbf {A 0} \& \sim \mathbf {E});
$$

endmodule所有assign语句并发执行，和程序中的位置无关。


功能表


<table><tr><td colspan="3">输入</td><td colspan="4">输出</td></tr><tr><td>E</td><td><eq>A_1</eq></td><td><eq>A_0</eq></td><td><eq>Y_0</eq></td><td><eq>Y_1</eq></td><td><eq>Y_2</eq></td><td><eq>Y_3</eq></td></tr><tr><td>1</td><td>×</td><td>×</td><td>1</td><td>1</td><td>1</td><td>1</td></tr><tr><td>0</td><td>0</td><td>0</td><td>0</td><td>1</td><td>1</td><td>1</td></tr><tr><td>0</td><td>0</td><td>1</td><td>1</td><td>0</td><td>1</td><td>1</td></tr><tr><td>0</td><td>1</td><td>0</td><td>1</td><td>1</td><td>0</td><td>1</td></tr><tr><td>0</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>0</td></tr></table>

## 行为级描述模块

always结构

过程赋值语句

块语句: begin-end或fork-join

条件语句: if-else, case(casex、casez)-endcase

循环语句: for

## always过程语句使用模板

always @(<敏感信号表达式event-expression>)begin

//过程赋值；

//if-else，case，casex，casez选择语句；

//while，repeat，for循环；

//task，function调用；

end 

“always”过程语句通常是带有触发条件的，触发条件写在敏感信号表达式中，只有当触发条件满足时，其后的“begin-end”块语句才能被执行。

## 敏感信号表达式

敏感信号表达式

 事件表达式或敏感信号列表

 当表达式中变量的值改变，就会引发块内语句的执行。

 应列出影响块内取值的所有信号。用“or”连接。

例如：

@(a) 

//当信号a的值发生改变

@(a or b) 

//当信号a或信号b的值发生改变

@(posedge clock) //当clock 的上升沿到来时

@(negedge clock) //当clock 的下降沿到来时

@(posedge clk or negedge reset) 

//当clk的上升沿到来或reset信号的下降沿到来例：对具有使能端 $E _ { n }$ 的4选1数据选择器的行为进行Verilog描述。当 $\scriptstyle { E _ { n } = 0 }$ 时，数据选择器工作， $E _ { n } { = } 1 \mathbb { H } \} ,$ 禁止工作，输出为0。

<table><tr><td colspan="3">选择输入</td><td>输出</td></tr><tr><td><eq>E_n</eq></td><td><eq>S_1</eq></td><td><eq>S_0</eq></td><td>Y</td></tr><tr><td>0</td><td>0</td><td>0</td><td><eq>D_0</eq></td></tr><tr><td>0</td><td>0</td><td>1</td><td><eq>D_1</eq></td></tr><tr><td>0</td><td>1</td><td>0</td><td><eq>D_2</eq></td></tr><tr><td>0</td><td>1</td><td>1</td><td><eq>D_3</eq></td></tr><tr><td>1</td><td>x</td><td>x</td><td>0</td></tr></table>

思考：如何采用数据流描述方式实现？

module mux4to1_bh (E,D, S, Y);${ \mathrm { i n p u t e } } , \quad \left\{ 3 ; 0 \right. \equiv \left. 5 ; 0 \right. \quad \mathrm { S i } ,$ output reg Y；always @(D, S, E)beginif (E==1) Y = 0; //E=1时，else $/ / \mathbf { E } { = } \mathbf { 0 }$ 时，选择case (S)$2 ^ { \mathbf { \boldsymbol { ? } } } \mathbf { \boldsymbol { \mathbf { d 0 } } } \colon \mathbf { \boldsymbol { Y } } = \mathbf { \boldsymbol { D } } [ \mathbf { \boldsymbol { 0 } } ] ;$ $2 ^ { \circ } \mathbf { d } \mathbf { 1 } \colon \mathbf { Y } = \mathbf { D } [ \mathbf { 1 } ] ;$ $2 ^ { \circ } \mathbf { d } 2 \colon \mathbf { Y } = \mathbf { D } [ 2 ] ;$ $2 ^ { \circ } \mathbf { d } 3 \colon \mathbf { Y } = \mathbf { D } [ 3 ] ;$ endcaseend

## 1、块语句（begin-end 和fork-join）

串行块语句：由关键字begin-end界定的一组语句。

并行块语句：由关键字fork-join界定的一组语句。

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/f19364c240076bf1480891940411ae8e0cd6e41bf7d6f5c61c0f57bdfa78f6ae.jpg)


●一般情况下，块内语句顺序执行，前面一条语句执行毕后，才开始执行下一条语句。

●模块运行时，遇到串行块，块内第一条语句即开始执行，最后一条执行完毕，串行块结束。

●整个串行块执行时间等于块内各条语句执行时间的总和。

## 2、条件语句（ if语句）

条件语句就是根据判断条件是否成立，确定下一步的运算。Verilog语言中有3种形式的if语句：

（1） if (condition_expr) true_statement; 

（2） if (condition_expr) true_statement; else fale_ statement; 

（3） if (condition_expr1) true_statement1; else if (condition_expr2) true_statement2; else if (condition_expr3) true_statement3; 

else default_statement; 

if 后面的条件表达式一般为逻辑表达式或关系表达式。执行if语句时，首先计算表达式的值，若结果为0、x或z，按“假”处理；若结果为1，按“真”处理，并执行相应的语句。

例：使用if-else语句对4选1数据选择器的行为进行描述

<table><tr><td><eq>S_1</eq></td><td rowspan="2" colspan="2">选择输入</td><td rowspan="2">输出</td></tr><tr><td><eq>S_0</eq></td></tr><tr><td><eq>D_0</eq></td><td><eq>S_1</eq></td><td><eq>S_0</eq></td><td>Y</td></tr><tr><td><eq>D_1</eq></td><td>0</td><td>0</td><td><eq>D_0</eq></td></tr><tr><td></td><td>0</td><td>1</td><td><eq>D_1</eq></td></tr><tr><td><eq>D_2</eq></td><td>1</td><td>0</td><td><eq>D_2</eq></td></tr><tr><td><eq>D_3</eq></td><td>1</td><td>1</td><td><eq>D_3</eq></td></tr></table>

module mux4to1_bh(D, S, Y);input [3:0] D; //输入端口input [1:0] S; //输入端口output reg Y; //输出端口及变量数据类型always @(D, S) //电路功能描述${ \mathrm { i f ~ } } ( \mathbf { S } = = 2 ^ { \circ } \mathbf { b } \mathbf { 0 } \mathbf { 0 } )$ $\mathbf { Y } = \mathbf { D } [ \mathbf { 0 } ] ;$ $\mathrm { e l s e i f } \left( \mathrm { S } = 2 ^ { 2 } \mathrm { b } 0 \mathrm { b } \right) \mathrm { Y } = \mathrm { D } \left[ \mathrm { E } ^ { - } \right] ,$ $\mathrm { e l s e i f } \left( \mathrm { S } = 2 \mathrm { \div } \mathrm { b } 1 0 \right) \mathrm { Y } = \mathrm { D } \left[ 2 \right] :$ else $\mathbf { Y } = \mathbf { D } [ 3 ] ;$ endmodule

注意，过程赋值语句只能给寄存器型变量赋值，因此，输出变量Y的数据类型定义为reg。

## 3、条件/多路分支语句（case/casex/casez语句）

case (case_expr) item_expr1: statement1; item_expr2: statement2; item_expr3: begin statement3_1; statement3_2; end 

注意：当分支项中的语句是多条语句，必须在最前面写上关键词begin，在最后写上关键词end，成为顺序语句块。另外，用关键词casex和casez表示含有无关项x和高阻z的情况。

default: default_statement; //default语句可以省略endcase

例：对基本的4线-2线优先编码器的行为进行Verilog描述。

module priority4_2(I, Y) input [3:0] I； output reg [1:0] Y; always @(I) casex (I) 4’b1xxx: Y = I[3]; 4’b01xx: Y = I[2]; 4’b001x: Y = I[1]; 4’b0001: Y =I[0]; default: begin z = 0; endcase endmodule 

<table><tr><td colspan="4">输入</td><td colspan="2">输出</td></tr><tr><td><eq>I_0</eq></td><td><eq>I_1</eq></td><td><eq>I_2</eq></td><td><eq>I_3</eq></td><td><eq>Y_1</eq></td><td><eq>Y_0</eq></td></tr><tr><td>1</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td></tr><tr><td>×</td><td>1</td><td>0</td><td>0</td><td>0</td><td>1</td></tr><tr><td>×</td><td>×</td><td>1</td><td>0</td><td>1</td><td>0</td></tr><tr><td>×</td><td>×</td><td>×</td><td>1</td><td>1</td><td>1</td></tr></table>

## 4、for循环语句

## 般形式如下

for (initial_assignment; condition; step_assignment) statement； 

initial_assignment: 循环变量的初始值。

 Condition: 循环的条件，若为真，执行过程赋值语句tatement，若不成立，循环结束，执行for后面的语句。

step_assignment: 循环变量的步长，每次迭代后，循环变量将增加或减少一个步长。

例：试用Verilog语言描述具有高电平使能的3线-8线译码器.

<table><tr><td colspan="4">输入</td><td colspan="8">输出</td></tr><tr><td><eq>E_n</eq></td><td><eq>A_2</eq></td><td><eq>A_1</eq></td><td><eq>A_0</eq></td><td><eq>Y_0</eq></td><td><eq>Y_1</eq></td><td><eq>Y_2</eq></td><td><eq>Y_3</eq></td><td><eq>Y_4</eq></td><td><eq>Y_5</eq></td><td><eq>Y_6</eq></td><td><eq>Y_7</eq></td></tr><tr><td>0</td><td>×</td><td>×</td><td>×</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td></tr><tr><td>1</td><td>0</td><td>0</td><td>0</td><td>0</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td></tr><tr><td>1</td><td>0</td><td>0</td><td>1</td><td>1</td><td>0</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td></tr><tr><td>1</td><td>0</td><td>1</td><td>0</td><td>1</td><td>1</td><td>0</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td></tr><tr><td>1</td><td>0</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>0</td><td>1</td><td>1</td><td>1</td><td>1</td></tr><tr><td>1</td><td>1</td><td>0</td><td>0</td><td>1</td><td>1</td><td>1</td><td>1</td><td>0</td><td>1</td><td>1</td><td>1</td></tr><tr><td>1</td><td>1</td><td>0</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>0</td><td>1</td><td>1</td></tr><tr><td>1</td><td>1</td><td>1</td><td>0</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>0</td><td>1</td></tr><tr><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>0</td></tr></table>


3线-8线译码器（74HC138）功能表


例：试用Verilog语言描述具有高电平使能的3线-8线译码器.

```verilog
module ecoder3to8_bh(A, En, Y);
input [2:0] A, En;
output reg [7:0]Y;
integer k; //声明一个整型变量k
always @(A, En) //
begin
    Y = 8'b1111_1111; //设译码器输出的默认值
for(k = 0; k <= 7; k = k+1) //下面的if-else语句循环8次
循环8次
    if ((En==1) && (A==k))
    Y[k] = 0; //当En=1时，根据A进行译码
    else
    Y[k] = 1; //处理使能无效或输入无效的情况
end
endmodule
```

## 5、过程赋值语句

过程赋值语句多用于对reg型变量进行赋值。

（1）非阻塞 $( \mathbf { n o n - b l o c k i n g } )$ 赋值方式

赋值符号为 $\stackrel { \prime \prime } { < } = \stackrel { \prime \prime } { }$ 1 $\pmb { \mathscr { A } } \nabla ; ~ \mathbf { b } < = \mathbf { a } ;$ 

非阻塞赋值在整个过程块结束时才完成赋值操作，即b的值并不是立刻就改变的。

（2）阻塞 $\mathbf { ( b l o c k i n g ) }$ 赋值方式

赋值符号为“=” $\left. \frac { \mathbf { \nabla } } { \mathbf { \nabla } } \right. { \left| \mathbf { \nabla } \cdot \mathbf { \nabla } \right.} \mathbf { b }  = \mathbf { \nabla } \mathbf { a } ;$ ；

阻塞赋值在该语句结束时就立即完成赋值操作，即b的值在该条语句结束后立刻改变。

## 阻塞赋值与非阻塞赋值

```verilog
非阻塞赋值
module non_block(c, b, a, clk);
output c, b;
input clk, a;
reg c, b;
always @(posedge clk)
begin
b<=a;
c<=b;
end
endmodule

阻塞赋值
module block(c, b, a, clk);
output c, b;
input clk, a;
reg c, b;
always @(posedge clk)
begin
b=a;
c=b;
end
endmodule
```

结果：b更新为a的值，c为上个时钟周期b的值。

结果：b 、c都更新为a的值。


阻塞赋值与非阻塞赋值


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/3f4bcc7c71071ba0f16093d08aa59bb407598b19af7f0b82bffc5ba0920e62f5.jpg)



非阻塞赋值仿真波形图


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/83a55964b5ffc1b36ea9bc9047462ad67484235585aa176c67887e844ed0e186.jpg)



阻塞赋值仿真波形图


## 阻塞赋值与非阻塞赋值

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/ced761b57fb586048117e7782dd0aa0751b6b125704f4b20affaeabfcafd1367.jpg)



非阻塞赋值综合结果


![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/a78017fc679d9d3924c555f2a578f016d2eed23450e034c4e6a74c317f6449b0.jpg)



阻塞赋值综合结果


```verilog
七段显示译码器代码(共阴)
    module _7seg_decoder (DY, D);
    input [3:0] D;
    output [6:0] DY;
    reg [6:0] Y;
    assign DY=Y;
    always @(D)
    begin
    case (D)
    4'd0: Y=7'b1111110; //a, b, c, d, e, f
    4'd1: Y=7'b0110000; //b, c
    4'd2: Y=7'b1101101; //a, b, d, e, g
    4'd3: Y=7'b1111001; //a, b, c, d, g
    4'd4: Y=7'b0110011; // b, c, f, g
    4'd5: Y=7'b1011011; //a, c, d, f, g
    4'd6: Y=7'b1011111; //a, c, d, e, f, g
    4'd7: Y=7'b1110000; //a, b, c
    4'd8: Y=7'b1111111; //a, b, c, d, e, f, g
    4'd9: Y=7'b1111011; //a, b, c, d, f, g
    default: Y=7'b0000000; //全灭
    endcase
    end
endmodule
```

## 6.2 分模块、分层次的电路设计

分层次的电路设计:在电路设计中，将两个或多个模块组合起来描述电路逻辑功能的设计方法。

设计方法：自顶向下和自底向上两种常用的设计方法

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/20b127d5ceff1abbb310eae46132375d1c899d78bd87f5b3aade522c1a2e0da7.jpg)


4位全加器的层次结构框图

module halfadder $( \mathbf { S } , \mathbf { C } , \mathbf { A } , \mathbf { B } ) ;$ 

input A, B; 

output S, C; 

$$
\mathbf {x o r} (\mathrm{S}, \mathrm{A}, \mathrm{B});
$$

$$
\text { and } (\mathrm{C}, \mathrm{A}, \mathrm{B});
$$

endmodule 

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/0c2bc79e211c48ce7af53412ea9b5d5aabcd6dfbebdb03cf03b71ff926e083c0.jpg)


半加器的门级描述

module fulladder (S, CO, A, B, CI); 

input A,B,CI; 

output S,CO; 

wire S1,D1,D2; //内部节点信号

halfadder HA1 (S1, D1, A, B); 

halfadder HA2 (S, D2, S1, CI); 

全加器的描述-调用半加器

or g1(CO, D2, D1); 

endmodule 

![image](https://cdn-mineru.openxlab.org.cn/result/2026-07-03/e5b1426d-ed59-4de3-9918-fde870076005/ba2fb22583954285184efc001dd63b710134731beed28de74390c73311099650.jpg)


module _4bit_adder (S, C3, A, B, C_1); 

wire C0, C1, C2; //内部进位信号
