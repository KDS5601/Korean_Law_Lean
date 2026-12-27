import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 북한이탈주민의 보호 및 정착지원에 관한 법률 -/

namespace KoreanLaw.DefectorSettlement

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«북한이탈주민» : LegalTerm .defectorSettlement :=
  ⟨"북한이탈주민", "제2조제1호", "\"북한이탈주민\"이란 군사분계선 이북지역(이하 \"북한\"이라 한다)에 주소, 직계가족, 배우자, 직장 등을 두고 있는 사람으로서 북한을 벗어난 후 외국 국적을 취득하지 아니한 사람을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«보호대상자» : LegalTerm .defectorSettlement :=
  ⟨"보호대상자", "제2조제2호", "\"보호대상자\"란 이 법에 따라 보호 및 지원을 받는 북한이탈주민을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«정착지원시설» : LegalTerm .defectorSettlement :=
  ⟨"정착지원시설", "제2조제3호", "\"정착지원시설\"이란 보호대상자의 보호 및 정착지원을 위하여 제10조제1항에 따라 설치ㆍ운영하는 시설을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«보호금품» : LegalTerm .defectorSettlement :=
  ⟨"보호금품", "제2조제4호", "\"보호금품\"이란 이 법에 따라 보호대상자에게 지급하거나 빌려주는 금전 또는 물품을 말한다."⟩

/-- 제6조제1항. 설치 선언. -/
def «설치».«북한이탈주민 보호 및 정착지원협의회» : Institution .defectorSettlement :=
  ⟨"북한이탈주민 보호 및 정착지원협의회", "제6조제1항", .required, "북한이탈주민에 관한 정책을 협의ㆍ조정하고 보호대상자의 보호 및 정착지원에 관한 다음 각 호의 사항을 심의하기 위하여 통일부에 북한이탈주민 보호 및 정착지원협의회(이하 \"협의회\"라 한다)를 둔다.\n1. 제5조제3항 단서에 따른 보호 및 정착지원 기간의 단축 또는 연장에 관한 사항\n1의2. 제4조의3에 따른 기본계획 및 시행계획의 수립ㆍ시행에 관한 사항\n2. 제8조제1항 본문에 따른 보호 여부의 결정에 관한 사항\n2의2. 제9조제3항에 따른 수사의뢰 및 그 밖의 필요한 조치에 관한 사항\n3. 제17조의2제2항에 따른 취업보호의 중지 또는 종료에 관한 사항\n3의2. 제22조의2제3항에 따른 신변보호기간 및 같은 조 제4항에 따른 신변보호기간의 연장ㆍ종료에 관한 사항\n3의3. 제22조의2제5항 및 제6항에 따른 거주지에서의 신변보호 재실시 및 신변보호 재실시 기간의 연장ㆍ종료에 관한 사항\n4. 제27조제1항에 따른 보호 및 정착지원의 중지 또는 종료에 관한 사항\n5. 제32조제2항 전단에 따른 시정 등의 조치에 관한 사항\n6. 그 밖에 보호대상자의 보호 및 정착지원에 관하여 대통령령으로 정하는 사항"⟩

/-- 제30조제1항. 설치 선언. -/
def «설치».«북한이탈주민지원재단» : Institution .defectorSettlement :=
  ⟨"북한이탈주민지원재단", "제30조제1항", .required, "정부는 북한이탈주민에 대한 보호 및 정착지원을 위하여 북한이탈주민지원재단(이하 \"재단\"이라 한다)을 설립한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제3항. 정착지원시설ㆍ거주지 보호기간 원칙과 기간 변경의 전제. -/
abbrev protection (facilityMonths residenceMonths : Nat) (special councilReview varied : Prop) :
    Prop :=
  (¬varied → facilityMonths ≤ 12 ∧ residenceMonths = 60) ∧
    (varied → special ∧ councilReview)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조의3제1항. 기본계획 및 시행계획 중 ‘3년마다’. -/
abbrev cycle4s3p1 (years : Nat) : Prop :=
  years = 3

/-- 제4조의3제2항. 기본계획 및 시행계획 중 각 호의 결합(모두). -/
abbrev allItems4s3p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제4조의3제5항. 기본계획 및 시행계획 중 ‘매년’의 주기. -/
abbrev annual4s3p5 (years : Nat) : Prop :=
  years = 1

/-- 제4조의4제1항. 북한이탈주민의 날 중 ‘매년’의 주기. -/
abbrev annual4s4p1 (years : Nat) : Prop :=
  years = 1

/-- 제5조제3항. 보호기준 등 중 ‘1년 이내’. -/
abbrev bound5p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제6조제2항. 북한이탈주민 보호 및 정착지원협의회 중 ‘40명 이내’. -/
abbrev bound6p2 (people : Nat) : Prop :=
  people ≤ 40

/-- 제9조제1항. 보호 결정의 기준 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 item3 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item5 ∨ item6

/-- 제9조제4항. 보호 결정의 기준 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조의2제1항. 무연고청소년 보호 중 ‘24세 이하’. -/
abbrev bound11s2p1 (age : Nat) : Prop :=
  age ≤ 24

/-- 제11조의2제5항. 무연고청소년 보호 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation11s2p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제11조의2제7항. 무연고청소년 보호 중 ‘매년’의 주기. -/
abbrev annual11s2p7 (years : Nat) : Prop :=
  years = 1

/-- 제15조제2항. 사회적응교육 등 중 각 호의 결합(모두). -/
abbrev allItems15p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제16조제3항. 직업훈련 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation16p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제16조제5항. 직업훈련 중 ‘3개월 이상’. -/
abbrev bound16p5 (months : Nat) : Prop :=
  months ≥ 3

/-- 제17조의2제1항. 취업보호의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem17s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조의5제1항. 우선 구매 등 중 각 호의 결합(모두). -/
abbrev allItems17s5p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제17조의5제1항제1호. 우선 구매 등 중 ‘3명 이상’. -/
abbrev bound17s5p1i1 (people : Nat) : Prop :=
  people ≥ 3

/-- 제19조제1항. 가족관계 등록 창설의 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제22조제3항. 거주지 보호 중 각 호의 결합(모두). -/
abbrev allItems22p3 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제22조제4항. 거주지 보호 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation22p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제22조의4제1항. 보호 및 정착지원 업무 종사자 교육 실시 중 각 호의 결합(어느 하나). -/
abbrev anyItem22s4p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제24조의3제2항. 공유재산의 대부ㆍ매각 및 사용 등에 관한 특례 중 ‘10년 이내’. -/
abbrev bound24s3p2 (years : Nat) : Prop :=
  years ≤ 10

/-- 제26조의2제1항. 국민연금에 대한 특례 중 ‘50세 이상 60세 미만’. -/
abbrev bound26s2p1 (age : Nat) : Prop :=
  age ≥ 50 ∧ age < 60

/-- 제26조의2제1항제1호. 국민연금에 대한 특례 중 ‘5년 이상 10년 미만’. -/
abbrev bound26s2p1i1 (years : Nat) : Prop :=
  years ≥ 5 ∧ years < 10

/-- 제26조의2제1항제2호. 국민연금에 대한 특례 중 ‘5년 이상’. -/
abbrev bound26s2p1i2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제26조의2제2항. 국민연금에 대한 특례 중 ‘1년 미만’. -/
abbrev bound26s2p2 (years : Nat) : Prop :=
  years < 1

/-- 제27조제1항. 보호의 변경 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제27조제5항. 보호의 변경 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation27p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제29조제2항. 비용 부담 중 ‘매년’의 주기. -/
abbrev annual29p2 (years : Nat) : Prop :=
  years = 1

/-- 제30조제5항. 북한이탈주민지원재단 중 ‘10명 이내’. -/
abbrev bound30p5 (people : Nat) : Prop :=
  people ≤ 10

/-- 제32조제1항. 이의신청 중 ‘90일 이내’. -/
abbrev bound32p1 (days : Nat) : Prop :=
  days ≤ 90

/-- 제33조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound33p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제33조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount33p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제33조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound33p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제33조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount33p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제34조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount34p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.DefectorSettlement
