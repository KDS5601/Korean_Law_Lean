import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 여성의 경제활동 촉진과 경력단절 예방법 -/

namespace KoreanLaw.WomenCareers

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«경력보유여성등» : LegalTerm .womenCareers :=
  ⟨"경력보유여성등", "제2조제1호", "\"경력보유여성등\"이란 다음 각 목의 어느 하나에 해당하는 사람을 말한다.\n가. 혼인ㆍ임신ㆍ출산ㆍ육아와 가족구성원의 돌봄 또는 근로조건 등을 이유로 경제활동을 중단한 여성 중에서 취업을 희망하는 여성\n나. 경제활동을 한 적이 없는 여성 중에서 취업을 희망하는 여성"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«경제활동 촉진» : LegalTerm .womenCareers :=
  ⟨"경제활동 촉진", "제2조제2호", "\"경제활동 촉진\"이란 국가ㆍ지방자치단체ㆍ교육기관ㆍ기업 등이 여성의 경제활동 참여를 지원하기 위하여 행하는 제반 활동을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«경력단절 예방» : LegalTerm .womenCareers :=
  ⟨"경력단절 예방", "제2조제3호", "\"경력단절 예방\"이란 여성이 혼인ㆍ임신ㆍ출산ㆍ육아와 가족구성원의 돌봄 또는 근로조건 등을 이유로 경제활동을 중단하는 것을 방지하기 위하여 행하는 제반 활동을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제7조제2항. 제1항에 따라 요청받은 기관ㆍ법인ㆍ단체의 협조의무. -/
abbrev dutyToCooperate (requested specialReason cooperated : Prop) : Prop :=
  requested ∧ ¬specialReason → cooperated

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 여성의 경제활동 촉진과 경력단절 예방 기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 여성의 경제활동 촉진과 경력단절 예방 기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item3s2 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item3s2 ∧ item4 ∧ item5

/-- 제6조제3항. 연도별 시행계획 등 중 ‘매년’의 주기. -/
abbrev annual6p3 (years : Nat) : Prop :=
  years = 1

/-- 제9조. 여성경제활동백서 중 ‘매년’의 주기. -/
abbrev annual9 (years : Nat) : Prop :=
  years = 1

/-- 제18조제1항. 지정취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제18조제1항제2호. 지정취소 중 ‘1개월 이상’. -/
abbrev bound18p1i2 (months : Nat) : Prop :=
  months ≥ 1

end KoreanLaw.WomenCareers
