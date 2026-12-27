import KoreanLaw.Core

/-! 학원의 설립ㆍ운영 및 과외교습에 관한 법률 -/

namespace KoreanLaw.PrivateAcademies

/-- 제3조. 학교 소속 교원의 과외교습 금지 및 고등교육법상 강사의 예외. -/
abbrev privateTutoring (schoolTeacher excludedLecturer tutorsPrivately : Prop) : Prop :=
  schoolTeacher ∧ ¬excludedLecturer → ¬tutorsPrivately

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제1호. ‘학원’의 정의 중 ‘30일 이상’. -/
abbrev bound2i1 (days : Nat) : Prop :=
  days ≥ 30

/-- 제2조제1호. ‘학원’의 정의 중 ‘30일 이상’. -/
abbrev bound2i1n2 (days : Nat) : Prop :=
  days ≥ 30

/-- 제2조제1호. ‘학원’의 정의 중 ‘30일 이상’. -/
abbrev bound2i1n3 (days : Nat) : Prop :=
  days ≥ 30

/-- 제6조제6항. 학원 설립ㆍ운영의 등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제6조제6항제1호. 학원 설립ㆍ운영의 등록 중 ‘1년 이내’. -/
abbrev bound6p6i1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제9조제1항. 결격사유 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 item3 item4 item5 item6 item6s2 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item6s2 ∨ item7

/-- 제9조제2항제2호. 결격사유 등 중 ‘3개월 이내’. -/
abbrev bound9p2i2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제10조제1항. 휴원 및 폐원 등의 신고 중 ‘1개월 이상’. -/
abbrev bound10p1 (months : Nat) : Prop :=
  months ≥ 1

/-- 제13조의2제2호. 외국인강사의 채용 중 ‘1개월 이내’. -/
abbrev bound13s2i2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제14조제2항. 교습소 설립ㆍ운영의 신고 등 중 ‘8일 이내’. -/
abbrev bound14p2 (days : Nat) : Prop :=
  days ≤ 8

/-- 제14조제9항. 교습소 설립ㆍ운영의 신고 등 중 ‘1개월 이상’. -/
abbrev bound14p9 (months : Nat) : Prop :=
  months ≥ 1

/-- 제14조제10항. 교습소 설립ㆍ운영의 신고 등 중 ‘1년 이내’. -/
abbrev bound14p10 (years : Nat) : Prop :=
  years ≤ 1

/-- 제14조의2제2항. 개인과외교습자의 신고 등 중 ‘5일 이내’. -/
abbrev bound14s2p2 (days : Nat) : Prop :=
  days ≤ 5

/-- 제17조제1항. 행정처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 item4 item5 item6 item6s2 item7 item8 item8s2 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item6s2 ∨ item7 ∨ item8 ∨ item8s2 ∨ item9 ∨ item10 ∨ item11 ∨ item12

/-- 제17조제1항. 행정처분 중 ‘1년 이내’. -/
abbrev bound17p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제17조제1항제5호. 행정처분 중 ‘2개월 이상’. -/
abbrev bound17p1i5 (months : Nat) : Prop :=
  months ≥ 2

/-- 제17조제2항. 행정처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p2 (item1 item1s2 item2 item3 item4 item4s2 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5 ∨ item6 ∨ item7

/-- 제17조제2항. 행정처분 중 ‘6개월 이내’. -/
abbrev bound17p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제17조제3항. 행정처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p3 (item1 item1s2 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제17조제3항. 행정처분 중 ‘1년 이내’. -/
abbrev bound17p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제19조제1항. 학원 등에 대한 폐쇄 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제20조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem20 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제22조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제22조제1항. 벌칙 중 ‘1년 이하’. -/
abbrev bound22p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제22조제1항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount22p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제22조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound22p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제22조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount22p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제22조제3항. 벌칙 중 ‘200만원 이하’(원 단위). -/
abbrev amount22p3 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제23조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item1s2 item2 item2s2 item3 item3s2 item4 item5 item6s2 item6s3 item7 item7s2 item7s3 item7s4 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item2s2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item5 ∨ item6s2 ∨ item6s3 ∨ item7 ∨ item7s2 ∨ item7s3 ∨ item7s4 ∨ item8 ∨ item9 ∨ item10

/-- 제23조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount23p1 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제23조제1항제5호. 과태료 중 ‘1개월 이내’. -/
abbrev bound23p1i5 (months : Nat) : Prop :=
  months ≤ 1

end KoreanLaw.PrivateAcademies
