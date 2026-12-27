import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 스포츠클럽법 -/

namespace KoreanLaw.SportsClubs

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«스포츠클럽» : LegalTerm .sportsClubs :=
  ⟨"스포츠클럽", "제2조제1호", "“스포츠클럽”이란 회원의 정기적인 체육활동을 위하여 제6조에 따라 등록을 하고 지역사회의 체육활동 진흥을 위하여 운영되는 법인 또는 단체를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«지정스포츠클럽» : LegalTerm .sportsClubs :=
  ⟨"지정스포츠클럽", "제2조제2호", "“지정스포츠클럽”이란 스포츠클럽 중에서 제9조에 따라 문화체육관광부장관이 지정한 스포츠클럽을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«스포츠클럽회원» : LegalTerm .sportsClubs :=
  ⟨"스포츠클럽회원", "제2조제3호", "“스포츠클럽회원”이란 스포츠클럽의 시설이나 프로그램을 이용하기 위하여 스포츠클럽에 가입하여 정기적으로 회비를 납부하고 활동하는 사람을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조제3항. 법인 또는 단체의 스포츠클럽 등록 신청일부터 심사·결정 기한. -/
abbrev registration (reviewed decided : Prop) (days : Nat) : Prop :=
  reviewed ∧ decided ∧ days ≤ 14

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 스포츠클럽 진흥 기본계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 스포츠클럽 진흥 기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제6조제3항. 스포츠클럽의 등록 중 ‘14일 이내’. -/
abbrev bound6p3 (days : Nat) : Prop :=
  days ≤ 14

/-- 제7조제2항. 스포츠클럽 등록의 취소 중 ‘3개월 이내’. -/
abbrev bound7p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제8조제2항. 스포츠클럽의 체육단체 가입 의제 중 ‘매년’의 주기. -/
abbrev annual8p2 (years : Nat) : Prop :=
  years = 1

/-- 제11조제1항. 지정스포츠클럽의 지정 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제17조제2항. 실태조사 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation17p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제18조제2항. 스포츠클럽 종합정보시스템의 구축ㆍ운영 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation18p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제23조제1항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount23p1 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.SportsClubs
