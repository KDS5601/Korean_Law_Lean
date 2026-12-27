import KoreanLaw.Core

/-! 어린이제품 안전 특별법 -/

namespace KoreanLaw.ChildProducts

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제1호. ‘어린이제품’의 정의 중 ‘13세 이하’. -/
abbrev bound2i1 (age : Nat) : Prop :=
  age ≤ 13

/-- 제2조제1호. ‘어린이제품’의 정의 중 ‘13세 이하’. -/
abbrev bound2i1n2 (age : Nat) : Prop :=
  age ≤ 13

/-- 제5조제1항. 어린이제품안전관리 기본계획 중 ‘3년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 3

/-- 제5조제2항. 어린이제품안전관리 기본계획 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제6조제1항. 안전성조사 및 위해성평가 정보의 반영 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제6조의2제1항. 직접구매 해외어린이제품의 안전성조사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem6s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제6조의2제2항. 직접구매 해외어린이제품의 안전성조사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem6s2p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제7조제1항. 보고와 검사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조의2제1항. 직접구매 해외어린이제품 정보 등의 삭제등의 권고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제10조제1항. 어린이제품의 수거등의 명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제11조제1항. 권고 등의 해제 신청 등 중 ‘30일 이내’. -/
abbrev bound11p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제11조제2항. 권고 등의 해제 신청 등 중 ‘30일 이내’. -/
abbrev bound11p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제12조제1항. 사업자 보고의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제12조제1항. 사업자 보고의무 중 ‘48시간 이내’. -/
abbrev bound12p1 (hours : Nat) : Prop :=
  hours ≤ 48

/-- 제12조제5항. 사업자 보고의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조제1항. 어린이제품사고 관련 자료제출 요청 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation14p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제14조의2제1항. 교구 안전기준에 관한 특례 중 ‘13세 이하’. -/
abbrev bound14s2p1 (age : Nat) : Prop :=
  age ≤ 13

/-- 제14조의2제1항. 교구 안전기준에 관한 특례 중 ‘13세 이하’. -/
abbrev bound14s2p1n2 (age : Nat) : Prop :=
  age ≤ 13

/-- 제16조제1항. 안전인증기관의 지정 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제16조제1항. 안전인증기관의 지정 취소 등 중 ‘1년 이내’. -/
abbrev bound16p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제18조제1항. 안전인증의 면제 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제21조제1항. 안전인증의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제21조제1항. 안전인증의 취소 등 중 ‘6개월 이내’. -/
abbrev bound21p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제21조제3항. 안전인증의 취소 등 중 ‘1년 이내’. -/
abbrev bound21p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제22조제8항. 안전확인 신고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p8 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제22조제10항. 안전확인 신고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p10 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제22조제10항. 안전확인 신고 등 중 ‘1년 이내’. -/
abbrev bound22p10 (years : Nat) : Prop :=
  years ≤ 1

/-- 제24조의2제1항. 안전확인 신고의 효력상실 처분 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제24조의2제1항. 안전확인 신고의 효력상실 처분 등 중 ‘6개월 이내’. -/
abbrev bound24s2p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제24조의2제3항. 안전확인 신고의 효력상실 처분 등 중 ‘1년 이내’. -/
abbrev bound24s2p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제27조제2항. 어린이제품등 관련 시장감시업무의 수행과 안전정보의 제공요청 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation27p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제32조제4항. 어린이제품 안전친화기업 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제32조제4항. 어린이제품 안전친화기업 지정 등 중 ‘1년 이내’. -/
abbrev bound32p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제34조제1항. 판매중지등의 명령 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제34조제2항. 판매중지등의 명령 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제34조제3항. 판매중지등의 명령 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제36조제1항. 비밀유지의 의무 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제39조. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem39 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제40조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem40 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제41조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 item17 item18 item19 item20 item21 item22 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16 ∨ item17 ∨ item18 ∨ item19 ∨ item20 ∨ item21 ∨ item22

/-- 제41조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound41p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제41조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount41p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제41조제1항제11호. 벌칙 중 ‘1년 이내’. -/
abbrev bound41p1i11 (years : Nat) : Prop :=
  years ≤ 1

/-- 제41조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제41조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound41p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제41조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount41p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제42조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare42 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제43조제1항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount43p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제43조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제43조제2항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount43p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제43조제3항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount43p3 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.ChildProducts
