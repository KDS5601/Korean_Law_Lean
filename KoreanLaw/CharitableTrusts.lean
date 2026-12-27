import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 공익신탁법 -/

namespace KoreanLaw.CharitableTrusts

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«공익사업» : LegalTerm .charitableTrusts :=
  ⟨"공익사업", "제2조제1호", "\"공익사업\"이란 다음 각 목의 사업을 말한다.\n가. 학문ㆍ과학기술ㆍ문화ㆍ예술의 증진을 목적으로 하는 사업\n나. 장애인ㆍ노인, 재정이나 건강 문제로 생활이 어려운 사람의 지원 또는 복지 증진을 목적으로 하는 사업\n다. 아동ㆍ청소년의 건전한 육성을 목적으로 하는 사업\n라. 근로자의 고용 촉진 및 생활 향상을 목적으로 하는 사업\n마. 사고ㆍ재해 또는 범죄 예방을 목적으로 하거나 이로 인한 피해자 지원을 목적으로 하는 사업\n바. 수용자 교육과 교화(敎化)를 목적으로 하는 사업\n사. 교육ㆍ스포츠 등을 통한 심신의 건전한 발달 및 풍부한 인성 함양을 목적으로 하는 사업\n아. 인종ㆍ성별, 그 밖의 사유로 인한 부당한 차별 및 편견 예방과 평등사회의 증진을 목적으로 하는 사업\n자. 사상ㆍ양심ㆍ종교ㆍ표현의 자유 증진 및 옹호를 목적으로 하는 사업\n차. 남북통일, 평화구축, 국제 상호이해 증진 또는 개발도상국에 대한 경제협력을 목적으로 하는 사업\n카. 환경 보호와 정비를 목적으로 하거나 공중 위생 또는 안전의 증진을 목적으로 하는 사업\n타. 지역사회의 건전한 발전을 목적으로 하는 사업\n파. 공정하고 자유로운 경제활동이나 소비자의 이익 증진을 목적으로 하는 사업\n하. 그 밖에 공익 증진을 목적으로 하는 사업으로서 대통령령으로 정하는 사업"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«공익신탁» : LegalTerm .charitableTrusts :=
  ⟨"공익신탁", "제2조제2호", "\"공익신탁\"이란 공익사업을 목적으로 하는 「신탁법」에 따른 신탁으로서 제3조에 따라 법무부장관의 인가를 받은 신탁을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«수익사업» : LegalTerm .charitableTrusts :=
  ⟨"수익사업", "제2조제3호", "\"수익사업\"이란 공익신탁의 수탁자(受託者)가 신탁재산의 계산으로 신탁의 목적 달성을 위하여 필요한 범위에서 수행하는 공익사업 외의 사업을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«보수등» : LegalTerm .charitableTrusts :=
  ⟨"보수등", "제2조제4호", "\"보수등\"이란 보수, 상여금, 각종 수당, 급여 등 어떠한 명칭으로든지 업무 수행의 대가로 지급되는 재산상 이익을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조. 인가 요건 중 각 호의 결합(모두). -/
abbrev allItems4 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제5조제1항. 인가 절차 중 ‘3개월 이내’. -/
abbrev bound5p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제6조제2항. 인가 조건 중 ‘2개월 이내’. -/
abbrev bound6p2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제8조제1항. 변경신고 중 ‘14일 이내’. -/
abbrev bound8p1 (days : Nat) : Prop :=
  days ≤ 14

/-- 제11조제5항. 신탁재산의 운용 중 ‘3년 이내’. -/
abbrev bound11p5 (years : Nat) : Prop :=
  years ≤ 3

/-- 제12조제1항. 운용소득의 사용 중 ‘100분의 70 이상’. -/
abbrev ratio12p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 70 * base

/-- 제14조제1항. 신탁사무의 위임 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조제2항. 사업계획서 등의 제출 중 ‘2개월 이내’. -/
abbrev bound16p2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제22조제1항. 공익신탁 인가의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제30조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem30 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제30조. 벌칙 중 ‘3년 이하’. -/
abbrev bound30 (years : Nat) : Prop :=
  years ≤ 3

/-- 제30조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount30 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제31조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem31 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제31조. 벌칙 중 ‘1년 이하’. -/
abbrev bound31 (years : Nat) : Prop :=
  years ≤ 1

/-- 제31조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount31 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제32조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare32 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제33조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제33조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount33p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제33조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제33조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount33p2 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.CharitableTrusts
