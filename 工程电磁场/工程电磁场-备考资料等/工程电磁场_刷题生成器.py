"""生成工程电磁场期末小测"""
import os
import sys
sys.path.insert(0, os.path.expanduser(r'~/.claude/skills/exampass/scripts'))
from template_engine import save_test, save_knowledge_html

# ============================================================
# 题目数据
# ============================================================
questions = [
    # ===== 第零章 数学预备知识 =====
    {
        "type": "choice",
        "points": 3,
        "question": "在电磁场理论中，圆柱坐标系的坐标变量是（ ）",
        "options": ["(x, y, z)", "(r, θ, φ)", "(ρ, φ, z)", "(ρ, θ, z)"],
        "answer": 2,
        "explanation": "圆柱坐标系的三坐标为 ρ（径向距离）、φ（方位角）、z（高度）。选项A是直角坐标，B是球坐标。"
    },
    {
        "type": "choice",
        "points": 3,
        "question": "以下恒等式正确的是（ ）",
        "options": [
            "∇ × (∇φ) = 0",
            "∇ · (∇ × F) ≠ 0",
            "∇ × (∇ × F) = 0",
            "∇ · (∇φ) = 0"
        ],
        "answer": 0,
        "explanation": "梯度场的旋度恒为零，即 ∇×(∇φ) ≡ 0。同样，旋度场的散度恒为零，即 ∇·(∇×F) ≡ 0。"
    },
    {
        "type": "choice",
        "points": 3,
        "question": "矢量场的散度描述的是（ ）",
        "options": [
            "矢量场的涡旋性质",
            "矢量场的源（通量源）性质",
            "矢量场的环路积分",
            "梯度方向的变化率"
        ],
        "answer": 1,
        "explanation": "散度描述矢量场的通量源性质，散度不为零处存在通量源；旋度描述矢量场的涡旋源性质。"
    },

    # ===== 第一章 静电场 =====
    {
        "type": "choice",
        "points": 3,
        "question": "真空中的高斯定律微分形式为（ ）",
        "options": [
            "∇×E = 0",
            "∇·E = ρ/ε₀",
            "∇·D = 0",
            "∇×D = ρ"
        ],
        "answer": 1,
        "explanation": "高斯定律微分形式：∇·D = ρ（含介质）或 ∇·E = ρ/ε₀（真空）。∇×E = 0 是静电场环路定律。"
    },
    {
        "type": "choice",
        "points": 3,
        "question": "无限长均匀带电直线（线密度τ）在距离ρ处产生的电场强度大小为（ ）",
        "options": [
            "τ/(4πε₀ρ²)",
            "τ/(2πε₀ρ)",
            "τ/(πε₀ρ)",
            "τ/(2πε₀ρ²)"
        ],
        "answer": 1,
        "explanation": "无限长线电荷电场 E = τ/(2πε₀ρ)·ê_ρ，方向沿径向，大小与距离ρ成反比。"
    },
    {
        "type": "choice",
        "points": 3,
        "question": "电场强度 E 与电位 φ 的关系是（ ）",
        "options": [
            "E = ∇φ",
            "E = -∇φ",
            "E = ∇×φ",
            "E = ∇·φ"
        ],
        "answer": 1,
        "explanation": "电场强度等于负的电位梯度：E = -∇φ。负号表示电场指向电位减小的方向。"
    },
    {
        "type": "choice",
        "points": 3,
        "question": "对于静电场，以下哪个说法是<strong>错误</strong>的？",
        "options": [
            "∮E·dl = 0",
            "∇×E = 0",
            "静电场是保守力场",
            "静电场是有旋场"
        ],
        "answer": 3,
        "explanation": "静电场是无旋场（∇×E = 0），是有源场（∇·D = ρ）。说「静电场是有旋场」是错误的。"
    },
    {
        "type": "choice",
        "points": 3,
        "question": "在无自由电荷区域（ρ=0），电位满足的微分方程是（ ）",
        "options": [
            "泊松方程 ∇²φ = -ρ/ε",
            "拉普拉斯方程 ∇²φ = 0",
            "亥姆霍兹方程",
            "扩散方程"
        ],
        "answer": 1,
        "explanation": "无自由电荷时 ρ=0，泊松方程退化为拉普拉斯方程 ∇²φ = 0。"
    },
    {
        "type": "choice",
        "points": 3,
        "question": "镜像法的理论依据是（ ）",
        "options": [
            "叠加原理",
            "高斯定律",
            "静电场的唯一性定理",
            "库仑定律"
        ],
        "answer": 2,
        "explanation": "镜像法的理论依据是唯一性定理：只要边界条件不变，用镜像电荷替代感应电荷后得到的解就是原问题的唯一解。"
    },
    {
        "type": "choice",
        "points": 3,
        "question": "点电荷对无限大接地导体平面镜像时，镜像电荷的大小和位置为（ ）",
        "options": [
            "+q，对称位置",
            "-q，对称位置",
            "+q，原位置",
            "0"
        ],
        "answer": 1,
        "explanation": "镜像电荷为 -q，放置在导体平面对称位置。镜像电荷的作用是替代导体板上感应电荷的影响。"
    },
    {
        "type": "short",
        "points": 4,
        "question": "平板电容器的电容公式为 C = ______（用ε、S、d表示）。",
        "answer": "εS/d",
        "explanation": "平板电容器 C = εS/d，其中ε为介电常数，S为极板面积，d为板间距。"
    },
    {
        "type": "choice",
        "points": 3,
        "question": "静电场的能量密度表达式为（ ）",
        "options": [
            "wₑ' = ½ρφ",
            "wₑ' = ½D·E",
            "wₑ' = ½εE",
            "wₑ' = D×E"
        ],
        "answer": 1,
        "explanation": "静电场能量密度 wₑ' = ½D·E = ½εE²。注意½ρφ不是能量密度，它只在积分后表示场能。"
    },
    {
        "type": "choice",
        "points": 3,
        "question": "在常电位系统中，虚功原理求电场力的公式为（ ）",
        "options": [
            "f = -∂Wₑ/∂g|_{q=const}",
            "f = +∂Wₑ/∂g|_{φ=const}",
            "f = -∂Wₑ/∂g|_{φ=const}",
            "f = qE"
        ],
        "answer": 1,
        "explanation": "常电位系统：f = +∂Wₑ/∂g|_{φ=const}；常电荷系统：f = -∂Wₑ/∂g|_{q=const}。两者结果相同。"
    },

    # ===== 第二章 恒定电场 =====
    {
        "type": "choice",
        "points": 3,
        "question": "欧姆定律的微分形式是（ ）",
        "options": [
            "J = γE",
            "U = IR",
            "P = I²R",
            "E = ρJ"
        ],
        "answer": 0,
        "explanation": "欧姆定律微分形式：J = γE，适用于恒定和非恒定情况。U=IR 是积分形式。"
    },
    {
        "type": "choice",
        "points": 3,
        "question": "恒定电场的基本方程是（ ）",
        "options": [
            "∇×E = 0，∇·J = 0",
            "∇×E ≠ 0，∇·J = 0",
            "∇×E = 0，∇·J ≠ 0",
            "∇×E ≠ 0，∇·J ≠ 0"
        ],
        "answer": 0,
        "explanation": "恒定电场既是无旋场（∇×E = 0），又是无源场（∇·J = 0），因为电流是连续的。"
    },
    {
        "type": "choice",
        "points": 3,
        "question": "在两种导电媒质分界面上，恒定电场的边界条件是（ ）",
        "options": [
            "E₁ₜ = E₂ₜ, D₁ₙ = D₂ₙ",
            "E₁ₜ = E₂ₜ, J₁ₙ = J₂ₙ",
            "H₁ₜ = H₂ₜ, B₁ₙ = B₂ₙ",
            "D₁ₜ = D₂ₜ, E₁ₙ = E₂ₙ"
        ],
        "answer": 1,
        "explanation": "恒定电场的边界条件：切线方向 E₁ₜ = E₂ₜ（电位连续），法线方向 J₁ₙ = J₂ₙ（电流连续）。"
    },
    {
        "type": "choice",
        "points": 3,
        "question": "恒定电场与静电场的比拟关系中，电容C与电导G的关系是（ ）",
        "options": [
            "C/G = ε/γ",
            "C/G = γ/ε",
            "C·G = εγ",
            "C = G"
        ],
        "answer": 0,
        "explanation": "由静电比拟：C/G = ε/γ（将电容公式中的ε换成γ即得电导公式，反之亦然）。"
    },

    # ===== 第三章 恒定磁场 =====
    {
        "type": "choice",
        "points": 3,
        "question": "无限长直载流导线（电流I）在距离ρ处产生的磁感应强度大小为（ ）",
        "options": [
            "μ₀I/(2πρ²)",
            "μ₀I/(4πρ)",
            "μ₀I/(2πρ)",
            "μ₀I/(πρ)"
        ],
        "answer": 2,
        "explanation": "由安培环路定理：B = μ₀I/(2πρ)·ê_φ。也可由毕奥-沙伐定律取L→∞得到。"
    },
    {
        "type": "choice",
        "points": 3,
        "question": "恒定磁场的基本方程是（ ）",
        "options": [
            "∇·B = 0, ∇×H = J",
            "∇·B = ρ, ∇×H = J",
            "∇·B = 0, ∇×H = 0",
            "∇·B = ρ, ∇×H = 0"
        ],
        "answer": 0,
        "explanation": "磁场是无源场（∇·B = 0），是有旋场（∇×H = J），表明恒定磁场是有旋无源场。"
    },
    {
        "type": "choice",
        "points": 3,
        "question": "磁矢位A与磁感应强度B的关系为（ ）",
        "options": [
            "B = ∇·A",
            "B = ∇×A",
            "B = -∇A",
            "B = ∇²A"
        ],
        "answer": 1,
        "explanation": "由 ∇·B = 0 和旋度的散度恒为零，可定义 B = ∇×A。A称为磁矢位，单位 Wb/m。"
    },
    {
        "type": "choice",
        "points": 3,
        "question": "在库伦规范（∇·A = 0）下，磁矢位A满足的方程为（ ）",
        "options": [
            "∇²A = 0",
            "∇²A = -μJ",
            "∇²A = μJ",
            "∇×A = -μJ"
        ],
        "answer": 1,
        "explanation": "在库伦规范下，∇²A = -μJ，这是矢量形式的泊松方程，与静电场 ∇²φ = -ρ/ε 形式完全对应。"
    },
    {
        "type": "short",
        "points": 4,
        "question": "磁场能量密度的表达式为 wₘ' = ______。（用H和B表示）",
        "answer": "½H·B",
        "explanation": "磁场能量密度 wₘ' = ½H·B = ½μH² = ½B²/μ（各向同性线性媒质）。"
    },
    {
        "type": "choice",
        "points": 3,
        "question": "关于自感L，以下说法正确的是（ ）",
        "options": [
            "L仅与回路电流I有关",
            "L仅与回路的尺寸、几何形状及媒质有关",
            "L与电流和电压都有关",
            "L = Ψ²/I"
        ],
        "answer": 1,
        "explanation": "自感 L 仅与回路的尺寸、几何形状及媒质分布有关，与电流大小无关。L = Ψ/I。"
    },

    # ===== 第四章 时变电磁场 =====
    {
        "type": "choice",
        "points": 4,
        "question": "麦克斯韦方程组中，全电流定律的微分形式是（ ）",
        "options": [
            "∇×H = J",
            "∇×H = J + ∂D/∂t",
            "∇×E = -∂B/∂t",
            "∇·D = ρ"
        ],
        "answer": 1,
        "explanation": "全电流定律（安培-麦克斯韦定律）：∇×H = J + ∂D/∂t。其中 ∂D/∂t 为位移电流密度。"
    },
    {
        "type": "choice",
        "points": 4,
        "question": "电磁感应定律（法拉第定律）的微分形式是（ ）",
        "options": [
            "∇×E = 0",
            "∇×E = -∂B/∂t",
            "∇·E = ρ/ε",
            "∇×H = J + ∂D/∂t"
        ],
        "answer": 1,
        "explanation": "法拉第电磁感应定律微分形式：∇×E = -∂B/∂t，表示变化的磁场产生电场。"
    },
    {
        "type": "choice",
        "points": 4,
        "question": "位移电流密度的表达式为（ ）",
        "options": [
            "J_d = γE",
            "J_d = ∂D/∂t",
            "J_d = ∂B/∂t",
            "J_d = εE"
        ],
        "answer": 1,
        "explanation": "位移电流密度 J_d = ∂D/∂t = ε∂E/∂t，是麦克斯韦引入的重要概念，使得全电流定律在时变场中成立。"
    },
    {
        "type": "short",
        "points": 4,
        "question": "坡印亭矢量的定义为 S = ______。（用E和H表示）",
        "answer": "E × H",
        "explanation": "坡印亭矢量 S = E×H，表示电磁能流密度，方向为能量传播方向，单位 W/m²。"
    },
    {
        "type": "choice",
        "points": 4,
        "question": "坡印亭定理的物理意义是（ ）",
        "options": [
            "电荷守恒定律",
            "电磁场中的能量守恒和转化定律",
            "动量守恒定律",
            "电流连续性方程"
        ],
        "answer": 1,
        "explanation": "坡印亭定理是时变电磁场中的能量守恒和转化定律，揭示了电磁能量的流动、损耗和储存之间的关系。"
    },
]

# ============================================================
# 生成文件
# ============================================================
output_dir = r'E:\claude develop\vscode claude program\读书看报\电磁场'

# 1) 交互式试卷 HTML
quiz_path = output_dir + r'\工程电磁场_期末小测.html'
save_test(
    questions,
    quiz_path,
    title='工程电磁场 · 期末小测',
    subtitle='共 ' + str(len(questions)) + ' 题（选择 ' + str(sum(1 for q in questions if q['type'] == 'choice')) + ' 题 + 填空 ' + str(sum(1 for q in questions if q['type'] == 'short')) + ' 题） | 满分 100 分 | 建议用时 45 分钟',
)

# 2) 答案与解析 HTML
answers_body = '<h2>答案与解析</h2>\n'

section_map = {
    'choice': '选择题',
    'short': '填空题',
}

current_section = None
for i, q in enumerate(questions):
    sec_label = section_map.get(q['type'], q['type'])
    if current_section != sec_label:
        current_section = sec_label
        answers_body += '<h3>' + current_section + '</h3>\n'

    answers_body += '<div style="margin:16px 0;padding:12px;background:#f8f9fa;border-radius:8px;">\n'
    answers_body += '<strong>第' + str(i+1) + '题 (' + str(q['points']) + '分)</strong><br>\n'
    answers_body += '<p>' + q['question'] + '</p>\n'

    if q['type'] == 'choice':
        answers_body += '<p><strong>答案：</strong>'
        answers_body += chr(65 + q['answer']) + '. ' + q['options'][q['answer']]
        answers_body += '</p>\n'
    elif q['type'] == 'short':
        answers_body += '<p><strong>答案：</strong>' + q['answer'] + '</p>\n'

    answers_body += '<p style="color:#666;"><strong>解析：</strong>' + q['explanation'] + '</p>\n'
    answers_body += '</div>\n'

answers_path = output_dir + r'\工程电磁场_期末小测_答案.html'
save_knowledge_html(answers_body, answers_path, title='工程电磁场 · 期末小测 - 答案与解析')

print(f"试卷已生成: {quiz_path}")
print(f"答案已生成: {answers_path}")
