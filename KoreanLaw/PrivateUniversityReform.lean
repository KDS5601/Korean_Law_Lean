import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 사립대학의 구조개선 지원에 관한 법률 -/

namespace KoreanLaw.PrivateUniversityReform

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«학교법인» : LegalTerm .privateUniversityReform :=
  ⟨"학교법인", "제2조제1호", "“학교법인”이란 「사립학교법」 제2조제2호의 학교법인으로서 「고등교육법」 제2조 각 호의 어느 하나에 해당하는 학교 또는 「평생교육법」 제31조제4항에 따른 전공대학(이하 “대학”이라 한다)을 하나 이상 설립ㆍ경영하는 법인을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«사립대학» : LegalTerm .privateUniversityReform :=
  ⟨"사립대학", "제2조제2호", "“사립대학”이란 학교법인이 설립ㆍ경영하는 대학을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«경영위기대학» : LegalTerm .privateUniversityReform :=
  ⟨"경영위기대학", "제2조제3호", "“경영위기대학”이란 학생 충원율 감소 등의 사유로 재정결손이 발생하여 제8조에 따른 재정진단 결과 구조개선이 필요하다고 인정하여 제9조에 따라 전담기관의 장이 지정한 대학을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«교육사업양도» : LegalTerm .privateUniversityReform :=
  ⟨"교육사업양도", "제2조제4호", "“교육사업양도”란 학교법인이 설립ㆍ경영하는 대학의 전부 또는 일부를 유상 또는 무상으로 다른 학교법인(「사립학교법」 제10조에 따라 학교법인을 설립하려는 자를 포함한다)이나 「고등교육법」 제3조에 따른 국립학교 또는 공립학교로 이전하는 것(신설하는 경우를 포함한다)을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«사립대학의 통폐합» : LegalTerm .privateUniversityReform :=
  ⟨"사립대학의 통폐합", "제2조제5호", "“사립대학의 통폐합”이란 사립대학의 전부 또는 일부가 합병, 교육사업양도, 그 밖에 대통령령으로 정하는 사유로 다른 학교법인ㆍ사립대학이나 「고등교육법」 제3조에 따른 국립학교 또는 공립학교에 흡수되거나 서로 통합하여 새로운 대학이 신설되는 것을 말한다."⟩

/-- 제5조. 설치 선언. -/
def «설치».«사학구조개선심의위원회» : Institution .privateUniversityReform :=
  ⟨"사학구조개선심의위원회", "제5조", .required, "학교법인과 사립대학의 구조개선을 위하여 교육부장관 소속으로 사학구조개선심의위원회(이하 “위원회”라 한다)를 두고, 다음 각 호의 사항을 심의하도록 한다.\n1. 제8조에 따른 재정진단에 관한 사항\n2. 제9조에 따른 경영위기대학의 지정 및 지정 해제에 관한 사항\n3. 제10조에 따른 구조개선이행계획의 승인 및 변경 승인에 관한 사항\n4. 제12조에 따른 구조개선명령에 관한 사항\n5. 제13조에 따른 자율 개선 조치의 권고에 관한 사항\n6. 제18조에 따른 폐교 또는 해산의 인가에 관한 사항\n7. 제19조에 따른 잔여재산 귀속 특례에 관한 사항\n8. 제21조에 따른 학생 및 교직원 보호에 관한 사항\n9. 그 밖에 사립대학 구조개선의 추진을 위하여 위원장이 회의에 부치는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조제1항. 위원장 포함 정원과 국회 추천 인원. -/
abbrev composition (total assemblyNominated : Nat) (chairIncluded : Prop) : Prop :=
  total = 12 ∧ assemblyNominated = 6 ∧ chairIncluded

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제2항. 대학 구조개선 기본계획의 수립ㆍ추진 등 중 ‘3년마다’. -/
abbrev cycle3p2 (years : Nat) : Prop :=
  years = 3

/-- 제6조제2항. 위원회의 구성 및 운영 중 ‘1명 이상’. -/
abbrev bound6p2 (people : Nat) : Prop :=
  people ≥ 1

/-- 제6조제2항제1호. 위원회의 구성 및 운영 중 ‘10년 이상’. -/
abbrev bound6p2i1 (years : Nat) : Prop :=
  years ≥ 10

/-- 제6조제2항제2호. 위원회의 구성 및 운영 중 ‘10년 이상’. -/
abbrev bound6p2i2 (years : Nat) : Prop :=
  years ≥ 10

/-- 제6조제2항제3호. 위원회의 구성 및 운영 중 ‘10년 이상’. -/
abbrev bound6p2i3 (years : Nat) : Prop :=
  years ≥ 10

/-- 제6조제2항제4호. 위원회의 구성 및 운영 중 ‘10년 이상’. -/
abbrev bound6p2i4 (years : Nat) : Prop :=
  years ≥ 10

/-- 제6조제2항제5호. 위원회의 구성 및 운영 중 ‘10년 이상’. -/
abbrev bound6p2i5 (years : Nat) : Prop :=
  years ≥ 10

/-- 제6조제2항제6호. 위원회의 구성 및 운영 중 ‘10년 이상’. -/
abbrev bound6p2i6 (years : Nat) : Prop :=
  years ≥ 10

/-- 제6조제4항. 위원회의 구성 및 운영 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes6p4 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제6조제7항. 위원회의 구성 및 운영 중 ‘10일 이내’. -/
abbrev bound6p7 (days : Nat) : Prop :=
  days ≤ 10

/-- 제8조제1항. 재정진단의 실시 중 ‘매년’의 주기. -/
abbrev annual8p1 (years : Nat) : Prop :=
  years = 1

/-- 제9조제3항. 경영위기대학의 지정 및 지정 해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제10조제1항. 구조개선 조치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제10조제4항. 구조개선 조치 등 중 ‘2회 이상’. -/
abbrev bound10p4 (times : Nat) : Prop :=
  times ≥ 2

/-- 제11조. 국회 보고 중 ‘6개월마다’. -/
abbrev cycle11 (months : Nat) : Prop :=
  months = 6

/-- 제12조제1항. 구조개선명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제12조제1항제2호. 구조개선명령 중 ‘2회 이상’. -/
abbrev bound12p1i2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제12조제1항제3호. 구조개선명령 중 ‘3분의 2 이상’. -/
abbrev ratio12p1i3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제12조제2항. 구조개선명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제18조제1항. 폐교ㆍ해산의 절차 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조제1항. 폐교ㆍ해산의 절차 등 중 ‘3분의 2 이상’. -/
abbrev ratio18p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제18조제1항제2호. 폐교ㆍ해산의 절차 등 중 ‘3분의 2 이상’. -/
abbrev ratio18p1i2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제20조. 국회 보고 중 ‘6개월마다’. -/
abbrev cycle20 (months : Nat) : Prop :=
  months = 6

/-- 제25조제1항. 벌칙 중 ‘2년 이하’. -/
abbrev bound25p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제25조제1항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount25p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제25조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound25p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제25조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount25p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제26조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제26조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount26p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.PrivateUniversityReform
