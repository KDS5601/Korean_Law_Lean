import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 경제자유구역 및 제주국제자유도시의 외국교육기관 설립ㆍ운영에 관한 특별법 -/

namespace KoreanLaw.ForeignSchools

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«외국학교법인» : LegalTerm .foreignSchools :=
  ⟨"외국학교법인", "제2조제1호", "“외국학교법인”이라 함은 외국에서 외국법령에 따라 유아ㆍ초등ㆍ중등ㆍ고등교육기관을 설립ㆍ운영하고 있는 국가ㆍ지방자치단체 또는 영리를 목적으로 하지 아니하는 법인을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«외국교육기관» : LegalTerm .foreignSchools :=
  ⟨"외국교육기관", "제2조제2호", "“외국교육기관”이라 함은 「경제자유구역의 지정 및 운영에 관한 특별법」 제22조에 따라 경제자유구역 안에 설립ㆍ운영하는 외국교육기관과 「제주특별자치도 설치 및 국제자유도시 조성을 위한 특별법」 제220조에 따라 제주특별자치도 안에 설립ㆍ운영하는 외국교육기관을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제18조제3항. 제2항제2호 사유 발생일부터 보고. -/
abbrev report (specifiedEvent reportedToApprover : Prop) (elapsedDays : Nat) : Prop :=
  specifiedEvent → reportedToApprover ∧ elapsedDays ≤ 7

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제2항. 설치등기 등 중 각 호의 결합(모두). -/
abbrev allItems6p2 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제15조제2항. 지원에 따른 조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조제1항제4호. 시정명령 등 중 ‘3개월 이상’. -/
abbrev bound17p1i4 (months : Nat) : Prop :=
  months ≥ 3

/-- 제17조제2항. 시정명령 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조제1항. 외국교육기관의 설립승인 변경 또는 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조제1항제2호. 외국교육기관의 설립승인 변경 또는 취소 중 ‘1년 이상’. -/
abbrev bound18p1i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제18조제2항. 외국교육기관의 설립승인 변경 또는 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조제3항. 외국교육기관의 설립승인 변경 또는 취소 중 ‘7일 이내’. -/
abbrev bound18p3 (days : Nat) : Prop :=
  days ≤ 7

/-- 제22조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem22 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제22조. 벌칙 중 ‘3년 이하’. -/
abbrev bound22 (years : Nat) : Prop :=
  years ≤ 3

/-- 제22조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount22 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제23조. 벌칙 중 ‘1년 이하’. -/
abbrev bound23 (years : Nat) : Prop :=
  years ≤ 1

/-- 제23조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount23 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제24조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount24p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제24조제3항. 과태료 중 ‘60일 이내’. -/
abbrev bound24p3 (days : Nat) : Prop :=
  days ≤ 60

end KoreanLaw.ForeignSchools
