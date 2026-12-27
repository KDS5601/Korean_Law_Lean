import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 가족친화 사회환경의 조성 촉진에 관한 법률 -/

namespace KoreanLaw.FamilyFriendly

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«가족친화 사회환경» : LegalTerm .familyFriendly :=
  ⟨"가족친화 사회환경", "제2조제1호", "\"가족친화 사회환경\"이란 일과 가정생활을 조화롭게 병행할 수 있고, 아동양육 및 가족부양 등에 대한 책임을 사회적으로 분담할 수 있는 제반 환경을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«가족친화 직장환경» : LegalTerm .familyFriendly :=
  ⟨"가족친화 직장환경", "제2조제2호", "\"가족친화 직장환경\"이란 근로자가 일과 가정생활을 조화롭게 병행할 수 있도록 가족친화제도가 운영되고 있는 직장환경을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«가족친화제도» : LegalTerm .familyFriendly :=
  ⟨"가족친화제도", "제2조제3호", "\"가족친화제도\"란 다음 각 목의 제도를 말한다.\n가. 탄력적 근무제도 : 시차출퇴근제, 재택근무제, 시간제 근무 등\n나. 자녀의 출산ㆍ양육 및 교육 지원 제도 : 배우자 출산휴가제, 육아휴직제, 직장보육 지원, 자녀 교육지원 프로그램 등\n다. 부양가족 지원제도 : 부모 돌봄 서비스, 가족간호휴직제 등\n라. 근로자 지원제도 : 근로자 건강ㆍ교육ㆍ상담프로그램 등\n마. 그 밖에 성평등가족부령으로 정하는 제도"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«가족친화 마을환경» : LegalTerm .familyFriendly :=
  ⟨"가족친화 마을환경", "제2조제4호", "\"가족친화 마을환경\"이란 노인부양이나 아동양육 등 가족 돌봄을 지역사회차원에서 분담할 수 있는 환경 및 다양한 가족구성원이 필요로 하는 시설과 공간을 충족시킬 수 있는 가족생활 여건이 갖추어진 마을환경을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 가족친화 사회환경 조성 기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 가족친화 사회환경 조성 기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제6조제1항. 연도별 시행계획의 수립ㆍ시행 중 ‘매년’의 주기. -/
abbrev annual6p1 (years : Nat) : Prop :=
  years = 1

/-- 제6조제2항. 연도별 시행계획의 수립ㆍ시행 중 ‘매년’의 주기. -/
abbrev annual6p2 (years : Nat) : Prop :=
  years = 1

/-- 제7조제2항. 계획수립의 협조 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation7p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제8조제1항. 실태조사 등 중 ‘3년마다’. -/
abbrev cycle8p1 (years : Nat) : Prop :=
  years = 3

/-- 제8조제2항. 실태조사 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation8p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제16조제3항. 가족친화 인증기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제16조제3항. 가족친화 인증기관의 지정 등 중 ‘6개월 이내’. -/
abbrev bound16p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제17조제2항. 인증의 유효기간 중 ‘2년 이내’. -/
abbrev bound17p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제17조의2. 인증의 사후관리 중 ‘1회 이상’. -/
abbrev bound17s2 (times : Nat) : Prop :=
  times ≥ 1

/-- 제18조제1항. 인증의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제19조제4항. 가족친화지원센터의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조제4항제2호. 가족친화지원센터의 지정 등 중 ‘3개월 이상’. -/
abbrev bound19p4i2 (months : Nat) : Prop :=
  months ≥ 3

/-- 제21조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem21 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제25조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount25p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제25조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount25p2 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.FamilyFriendly
