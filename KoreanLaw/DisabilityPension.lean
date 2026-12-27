import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 장애인연금법 -/

namespace KoreanLaw.DisabilityPension

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«중증장애인» : LegalTerm .disabilityPension :=
  ⟨"중증장애인", "제2조제1호", "“중증장애인”이란 「장애인복지법」 제32조에 따라 등록한 장애인 중 근로능력이 상실되거나 현저하게 감소되는 등 장애 정도가 중증인 사람으로서 대통령령으로 정하는 사람을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«수급권» : LegalTerm .disabilityPension :=
  ⟨"수급권", "제2조제2호", "“수급권”이란 이 법에 따라 장애인연금을 받을 수 있는 자격을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«수급권자» : LegalTerm .disabilityPension :=
  ⟨"수급권자", "제2조제3호", "“수급권자”란 수급권을 가진 사람을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«수급자» : LegalTerm .disabilityPension :=
  ⟨"수급자", "제2조제4호", "“수급자”란 이 법에 따라 장애인연금을 받는 사람을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«소득인정액» : LegalTerm .disabilityPension :=
  ⟨"소득인정액", "제2조제5호", "“소득인정액”이란 수급권자와 그 배우자의 소득평가액과 재산의 소득환산액을 합산한 금액을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«수급권자와 그 배우자의 소득평가액» : LegalTerm .disabilityPension :=
  ⟨"수급권자와 그 배우자의 소득평가액", "제2조제6호", "“수급권자와 그 배우자의 소득평가액”이란 수급권자와 그 배우자의 실제 소득에도 불구하고 장애인연금의 지급 결정 및 실시 등에 사용하기 위하여 산출한 금액을 말한다. 이 경우 소득평가액 산출의 기초가 되는 소득의 범위는 대통령령으로 정하고, 구체적인 산정방식은 보건복지부령으로 정한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«재산의 소득환산액» : LegalTerm .disabilityPension :=
  ⟨"재산의 소득환산액", "제2조제7호", "“재산의 소득환산액”이란 수급권자와 그 배우자의 재산가액에 재산의 소득환산율을 곱하여 산출한 금액을 말한다. 이 경우 수급권자와 그 배우자의 재산 범위, 재산가액의 산정기준, 재산의 소득환산율, 그 밖에 재산의 소득환산액 산정방식에 필요한 사항은 보건복지부령으로 정한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제18조제2항. 서면 이의신청의 일반 기한과 정당한 사유가 소멸한 후의 기한. -/
abbrev objection (written provedInability : Prop) (sinceKnown sinceReasonEnded : Nat) : Prop :=
  written ∧ (sinceKnown ≤ 90 ∨ (provedInability ∧ sinceReasonEnded ≤ 60))

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항. 국가 및 지방자치단체의 책무 중 ‘매년’의 주기. -/
abbrev annual3p1 (years : Nat) : Prop :=
  years = 1

/-- 제4조제1항. 수급권자의 범위 등 중 ‘18세 이상’. -/
abbrev bound4p1 (age : Nat) : Prop :=
  age ≥ 18

/-- 제4조제2항. 수급권자의 범위 등 중 ‘18세 이상’. -/
abbrev bound4p2 (age : Nat) : Prop :=
  age ≥ 18

/-- 제4조제3항. 수급권자의 범위 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제4조제3항제4호. 수급권자의 범위 등 중 ‘10년 이상’. -/
abbrev bound4p3i4 (years : Nat) : Prop :=
  years ≥ 10

/-- 제6조제1항. 기초급여액 중 ‘매년’의 주기. -/
abbrev annual6p1 (years : Nat) : Prop :=
  years = 1

/-- 제9조제4항. 신청에 따른 조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation9p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제10조제3항. 장애인연금 지급의 결정 등 중 ‘30일 이내’. -/
abbrev bound10p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제10조제4항. 장애인연금 지급의 결정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제10조제4항. 장애인연금 지급의 결정 등 중 ‘60일 이내’. -/
abbrev bound10p4 (days : Nat) : Prop :=
  days ≤ 60

/-- 제11조제1항. 수급자에 대한 사후관리 중 ‘매년’의 주기. -/
abbrev annual11p1 (years : Nat) : Prop :=
  years = 1

/-- 제15조제1항. 수급권의 소멸과 지급정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제15조제2항. 수급권의 소멸과 지급정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조제2항제3호. 수급권의 소멸과 지급정지 중 ‘60일 이상’. -/
abbrev bound15p2i3 (days : Nat) : Prop :=
  days ≥ 60

/-- 제16조. 신고의 의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem16 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조. 신고의 의무 중 ‘30일 이내’. -/
abbrev bound16 (days : Nat) : Prop :=
  days ≤ 30

/-- 제17조제1항. 장애인연금의 환수 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조제2항. 이의신청 중 ‘90일 이내’. -/
abbrev bound18p2 (days : Nat) : Prop :=
  days ≤ 90

/-- 제18조제2항. 이의신청 중 ‘60일 이내’. -/
abbrev bound18p2n2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제20조의2. 끝수의 처리 중 ‘10원 미만’(원 단위). -/
abbrev amount20s2 (won : Nat) : Prop :=
  won < 10

/-- 제25조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound25p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제25조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount25p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제25조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound25p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제25조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount25p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제25조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound25p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제25조제3항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount25p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제26조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare26 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제27조제1항. 과태료 중 ‘20만원 이하’(원 단위). -/
abbrev amount27p1 (won : Nat) : Prop :=
  won ≤ 200000

/-- 제27조제2항. 과태료 중 ‘10만원 이하’(원 단위). -/
abbrev amount27p2 (won : Nat) : Prop :=
  won ≤ 100000

end KoreanLaw.DisabilityPension
