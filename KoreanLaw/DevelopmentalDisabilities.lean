import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 발달장애인 권리보장 및 지원에 관한 법률 -/

namespace KoreanLaw.DevelopmentalDisabilities

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«발달장애인» : LegalTerm .developmentalDisabilities :=
  ⟨"발달장애인", "제2조제1호", "“발달장애인”이란 「장애인복지법」 제2조제1항의 장애인으로서 다음 각 목의 장애인을 말한다.\n가. 지적장애인: 정신 발육이 항구적으로 지체되어 지적 능력의 발달이 불충분하거나 불완전하여 자신의 일을 처리하는 것과 사회생활에 적응하는 것이 상당히 곤란한 사람\n나. 자폐성장애인: 소아기 자폐증, 비전형적 자폐증에 따른 언어ㆍ신체표현ㆍ자기조절ㆍ사회적응 기능 및 능력의 장애로 인하여 일상생활이나 사회생활에 상당한 제약을 받아 다른 사람의 도움이 필요한 사람\n다. 그 밖에 통상적인 발달이 나타나지 아니하거나 크게 지연되어 일상생활이나 사회생활에 상당한 제약을 받는 사람으로서 대통령령으로 정하는 사람"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«보호자» : LegalTerm .developmentalDisabilities :=
  ⟨"보호자", "제2조제2호", "“보호자”란 다음 각 목의 어느 하나에 해당하는 사람을 말한다.\n가. 「아동복지법」 제3조제3호의 보호자(발달장애인이 미성년자인 경우에 한정한다)\n나. 성년인 발달장애인의 후견인\n다. 성년인 발달장애인의 후견인이 아닌 사람 중 「민법」 제779조에 따른 가족 또는 같은 법 제974조에 따른 부양의무자로서 사실상 해당 발달장애인을 보호하는 사람\n라. 성년인 발달장애인 중 나목 및 다목의 보호자가 없는 경우 지방자치단체의 장이 발달장애인의 보호자로 지명하는 사람(나목에 따른 후견인을 선임하기 전까지로 한정한다)"⟩

/-- 제24조제4항. 설치 선언. -/
def «설치».«행동발달증진센터» : Institution .developmentalDisabilities :=
  ⟨"행동발달증진센터", "제24조제4항", .qualified, "국가와 지방자치단체는 자해ㆍ공격 등 행동문제로 인하여 일상생활에 곤란을 겪는 발달장애인을 전문적으로 지원하기 위하여 대통령령으로 정하는 바에 따라 행동발달증진센터를 설치ㆍ운영할 수 있다. 다만, 시ㆍ도에는 1개소 이상의 행동발달증진센터를 설치ㆍ운영하여야 한다."⟩

/-- 제33조제1항. 설치 선언. -/
def «설치».«중앙발달장애인지원센터» : Institution .developmentalDisabilities :=
  ⟨"중앙발달장애인지원센터", "제33조제1항", .required, "보건복지부장관은 제4조에 따른 책무를 효과적으로 수행하고 발달장애인에 대한 통합적 지원체계를 마련하기 위하여 중앙발달장애인지원센터를 설치하여야 한다."⟩

/-- 제33조제5항. 설치 선언. -/
def «설치».«운영위원회» : Institution .developmentalDisabilities :=
  ⟨"운영위원회", "제33조제5항", .optional, "발달장애인지원센터는 발달장애인(보호자를 포함한다)이 참여하는 운영위원회를 구성ㆍ운영할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제8조제2항. 의사결정능력을 판단하기 전에 충분한 정보와 필요한 도움을 모두 제공할 의무. -/
abbrev capacityAssessment (judged informed assisted : Prop) : Prop :=
  judged → informed ∧ assisted

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항. 실태조사 중 ‘3년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 3

/-- 제9조제1항. 성년후견제 이용지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조제2항. 신고의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16

/-- 제17조제2항. 보호조치 등 중 ‘7일 이내’. -/
abbrev bound17p2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제35조제1항. 관계 기관의 협조 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation35p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제38조제3항. 서비스제공기관의 변경지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제38조제4항. 서비스제공기관의 변경지정 등 중 ‘2년 이내’. -/
abbrev bound38p4 (years : Nat) : Prop :=
  years ≤ 2

/-- 제42조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem42 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제42조. 벌칙 중 ‘1년 이하’. -/
abbrev bound42 (years : Nat) : Prop :=
  years ≤ 1

/-- 제42조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount42 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제43조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare43 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제44조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제44조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount44p1 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.DevelopmentalDisabilities
