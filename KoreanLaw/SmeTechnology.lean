import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 중소기업기술 보호 지원에 관한 법률 -/

namespace KoreanLaw.SmeTechnology

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«중소기업» : LegalTerm .smeTechnology :=
  ⟨"중소기업", "제2조제1호", "“중소기업”이란 「중소기업기본법」 제2조에 따른 중소기업을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«중소기업기술» : LegalTerm .smeTechnology :=
  ⟨"중소기업기술", "제2조제2호", "“중소기업기술”이란 중소기업 및 「중소기업 기술혁신 촉진법」 제2조제2호에 따른 중소기업자(이하 “중소기업자”라 한다)가 직접 생산하거나 생산할 예정인 제품 또는 용역의 개발ㆍ생산ㆍ보급 및 사용에 필요한 독립된 경제적 가치를 가지는 기술 또는 경영상의 정보를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«중소기업기술 침해행위» : LegalTerm .smeTechnology :=
  ⟨"중소기업기술 침해행위", "제2조제3호", "“중소기업기술 침해행위”란 다음 각 목의 어느 하나에 해당하는 행위를 말한다.\n가. 공공연히 알려져 있지 아니하고 비밀로 관리되는 중소기업기술(이하 “침해대상 중소기업기술”이라 한다)을 부정한 방법으로 취득ㆍ사용 또는 공개(비밀을 유지하면서 특정인에게 알리는 것을 포함한다. 이하 같다)하는 행위\n나. 가목에 해당하는 행위가 개입된 사실을 알고 침해대상 중소기업기술을 취득ㆍ사용 또는 공개하는 행위\n다. 가목에 해당하는 행위가 개입된 사실을 중대한 과실로 알지 못하고 침해대상 중소기업기술을 취득ㆍ사용 또는 공개하는 행위"⟩

/-- 제23조제1항. 설치 선언. -/
def «설치».«중소기업기술분쟁조정ㆍ중재위원회» : Institution .smeTechnology :=
  ⟨"중소기업기술분쟁조정ㆍ중재위원회", "제23조제1항", .required, "중소기업기술의 보호와 관련된 분쟁을 신속하게 조정ㆍ중재하기 위하여 중소벤처기업부장관 소속으로 중소기업기술분쟁조정ㆍ중재위원회(이하 “위원회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 중소벤처기업부장관의 중소기업기술 보호 지원계획 수립·시행 주기. -/
abbrev protectionPlan (established implemented : Prop) (years : Nat) : Prop :=
  established ∧ implemented ∧ years = 3

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 중소기업기술 보호에 관한 지원계획의 수립 중 ‘3년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 3

/-- 제5조제3항. 중소기업기술 보호에 관한 지원계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems5p3 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제5조제4항. 중소기업기술 보호에 관한 지원계획의 수립 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제7조제1항. 중소기업기술 보안역량 강화를 위한 실태조사 중 ‘매년’의 주기. -/
abbrev annual7p1 (years : Nat) : Prop :=
  years = 1

/-- 제7조제2항. 중소기업기술 보안역량 강화를 위한 실태조사 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation7p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제8조의3제1항. 중소기업기술 침해행위에 관한 권고 및 공표 중 ‘30일 이내’. -/
abbrev bound8s3p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제14조제3항. 중소기업기술 보호 지원 전담기관 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조제3항제3호. 중소기업기술 보호 지원 전담기관 중 ‘3개월 이상’. -/
abbrev bound14p3i3 (months : Nat) : Prop :=
  months ≥ 3

/-- 제16조제3항. 기술보호 전문인력의 양성 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조제3항제2호. 기술보호 전문인력의 양성 중 ‘3개월 이상’. -/
abbrev bound16p3i2 (months : Nat) : Prop :=
  months ≥ 3

/-- 제23조제3항. 중소기업기술분쟁조정ㆍ중재위원회의 설치 중 ‘50명 이내’. -/
abbrev bound23p3 (people : Nat) : Prop :=
  people ≤ 50

/-- 제23조제4항. 중소기업기술분쟁조정ㆍ중재위원회의 설치 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p4 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제23조제7항. 중소기업기술분쟁조정ㆍ중재위원회의 설치 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes23p7 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제24조제1항. 조정ㆍ중재위원의 제척 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제25조제1항. 분쟁의 조정 등 중 ‘5명 이내’. -/
abbrev bound25p1 (people : Nat) : Prop :=
  people ≤ 5

/-- 제26조제1항. 분쟁의 중재 등 중 ‘5명 이내’. -/
abbrev bound26p1 (people : Nat) : Prop :=
  people ≤ 5

/-- 제26조제5항. 분쟁의 중재 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제26조제5항. 분쟁의 중재 등 중 ‘15일 이내’. -/
abbrev bound26p5 (days : Nat) : Prop :=
  days ≤ 15

/-- 제26조제6항. 분쟁의 중재 등 중 ‘15일 이내’. -/
abbrev bound26p6 (days : Nat) : Prop :=
  days ≤ 15

/-- 제32조. 비밀유지 의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem32 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제34조. 벌칙 중 ‘3년 이하’. -/
abbrev bound34 (years : Nat) : Prop :=
  years ≤ 3

/-- 제34조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount34 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제35조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount35p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.SmeTechnology
