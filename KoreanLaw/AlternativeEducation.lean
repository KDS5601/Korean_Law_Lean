import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 대안교육기관에 관한 법률 -/

namespace KoreanLaw.AlternativeEducation

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«대안교육» : LegalTerm .alternativeEducation :=
  ⟨"대안교육", "제2조제1호", "\"대안교육\"이란 개인적 특성과 필요에 맞는 다양한 교육내용 및 교육방법을 통하여 개개인의 소질과 적성 개발을 목적으로 하는 학습자 중심의 교육을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«대안교육기관» : LegalTerm .alternativeEducation :=
  ⟨"대안교육기관", "제2조제2호", "\"대안교육기관\"이란 「초ㆍ중등교육법」 제4조에 따른 인가를 받지 아니하고 이 법 제5조에 따라 등록하여 대안교육을 실시하는 시설ㆍ법인 또는 단체(이하 \"시설등\"이라 한다)를 말한다."⟩

/-- 제9조제1항. 설치 선언. -/
def «설치».«대안교육기관등록운영위원회» : Institution .alternativeEducation :=
  ⟨"대안교육기관등록운영위원회", "제9조제1항", .required, "교육감은 대안교육기관의 등록ㆍ운영 및 지원 등에 관한 사항을 심의하기 위하여 대안교육기관등록운영위원회(이하 \"위원회\"라 한다)를 둔다."⟩

/-- 제14조제1항. 설치 선언. -/
def «설치».«대안교육기관 운영위원회» : Institution .alternativeEducation :=
  ⟨"대안교육기관 운영위원회", "제14조제1항", .required, "대안교육기관 운영의 자율성을 높이고 특성에 맞는 교육을 실시하기 위하여 대안교육기관에 대안교육기관 운영위원회(이하 \"운영위원회\"라 한다)를 구성ㆍ운영하여야 한다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제2항. 대안교육기관의 설립ㆍ운영의 등록 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제5조제3항. 대안교육기관의 설립ㆍ운영의 등록 등 중 ‘1개월 이내’. -/
abbrev bound5p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제6조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem6 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제7조제1항. 대안교육기관의 등록 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제9조제3항. 대안교육기관 등록운영위원회 중 ‘7명 이상 9명 이내’. -/
abbrev bound9p3 (people : Nat) : Prop :=
  people ≥ 7 ∧ people ≤ 9

/-- 제9조제5항. 대안교육기관 등록운영위원회 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes9p5 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제9조제6항. 대안교육기관 등록운영위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조제1항. 대안교육기관의 실태조사 중 ‘5년마다’. -/
abbrev cycle12p1 (years : Nat) : Prop :=
  years = 5

/-- 제12조제2항. 대안교육기관의 실태조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation12p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제17조제2항. 교원의 자격 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제17조제2항제7호. 교원의 자격 중 ‘100만원 이상’(원 단위). -/
abbrev amount17p2i7 (won : Nat) : Prop :=
  won ≥ 1000000

/-- 제24조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제24조제1항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount24p1 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.AlternativeEducation
