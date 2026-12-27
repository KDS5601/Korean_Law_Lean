import KoreanLaw.Core

/-! 정신건강증진 및 정신질환자 복지서비스 지원에 관한 법률 -/

namespace KoreanLaw.MentalHealth

/-- 제42조제2항. 동의입원 환자가 퇴원등을 신청한 경우 거부할 수 있는 사유와 최장 기간(시간). -/
abbrev mayDelayDischarge (guardianAgrees specialistFindsNeed : Prop) (delayHours : Nat) : Prop :=
  ¬guardianAgrees ∧ specialistFindsNeed ∧ delayHours ≤ 72

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제1항. 국가계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle7p1 (years : Nat) : Prop :=
  years = 5

/-- 제7조제3항. 국가계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems7p3 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12 ∧ item13 ∧ item14 ∧ item15 ∧ item16

/-- 제7조제4항. 국가계획의 수립 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation7p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제7조제6항. 국가계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle7p6 (years : Nat) : Prop :=
  years = 5

/-- 제8조제1항. 시행계획의 수립ㆍ시행 등 중 ‘매년’의 주기. -/
abbrev annual8p1 (years : Nat) : Prop :=
  years = 1

/-- 제10조제1항. 실태조사 중 ‘5년마다’. -/
abbrev cycle10p1 (years : Nat) : Prop :=
  years = 5

/-- 제10조제3항. 실태조사 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation10p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제13조제1항제3호. 학교 등에서의 정신건강증진사업 실시 중 ‘300명 이상’. -/
abbrev bound13p1i3 (people : Nat) : Prop :=
  people ≥ 300

/-- 제14조제1항. 정신건강의 날 중 ‘매년’의 주기. -/
abbrev annual14p1 (years : Nat) : Prop :=
  years = 1

/-- 제15조의2제1항. 국가트라우마센터의 설치ㆍ운영 중 각 호의 결합(어느 하나). -/
abbrev anyItem15s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제17조제7항. 정신건강전문요원의 자격 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p7 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제17조제7항. 정신건강전문요원의 자격 등 중 ‘6개월 이내’. -/
abbrev bound17p7 (months : Nat) : Prop :=
  months ≤ 6

/-- 제17조의2제1항. 수련기관의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem17s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제17조의2제1항제3호. 수련기관의 지정 중 ‘100분의 10 이상’. -/
abbrev ratio17s2p1i3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제17조의3제2항. 수련기관평가 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation17s3p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제17조의4제1항. 수련기관 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17s4p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제17조의4제1항제1호. 수련기관 지정취소 등 중 ‘1년 이상’. -/
abbrev bound17s4p1i1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제17조의4제2항. 수련기관 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17s4p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제17조의4제2항제3호. 수련기관 지정취소 등 중 ‘2회 이상’. -/
abbrev bound17s4p2i3 (times : Nat) : Prop :=
  times ≥ 2

/-- 제18조. 정신건강전문요원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem18 (item1 item2 item2s2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4

/-- 제19조제2항. 정신의료기관의 개설ㆍ운영 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제19조제3항. 정신의료기관의 개설ㆍ운영 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조제4항. 정신의료기관의 개설ㆍ운영 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p4 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제19조의2제2항. 급성기 정신질환 집중치료병원의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19s2p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제20조제1항. 과징금처분 중 ‘1억원 이하’(원 단위). -/
abbrev amount20p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제21조의2제6항. 공립 정신병원의 운영 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21s2p6 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제22조제3항. 정신요양시설의 설치ㆍ운영 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제25조제1항. 정신요양시설 사업의 정지, 설치허가 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제29조제1항. 정신재활시설의 폐쇄 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제38조의3제1항. 성년후견제 이용지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem38s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제39조제2항. 보호의무자 중 ‘2명 이상’. -/
abbrev bound39p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제41조제3항. 자의입원등 중 ‘2개월마다’. -/
abbrev cycle41p3 (months : Nat) : Prop :=
  months = 2

/-- 제42조제4항. 동의입원등 중 ‘2개월마다’. -/
abbrev cycle42p4 (months : Nat) : Prop :=
  months = 2

/-- 제43조제1항. 보호의무자에 의한 입원등 중 ‘2명 이상’. -/
abbrev bound43p1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제43조제1항. 보호의무자에 의한 입원등 중 ‘2명 이상’. -/
abbrev bound43p1n2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제43조제4항. 보호의무자에 의한 입원등 중 ‘2명 이상’. -/
abbrev bound43p4 (people : Nat) : Prop :=
  people ≥ 2

/-- 제43조제4항. 보호의무자에 의한 입원등 중 ‘1명 이상’. -/
abbrev bound43p4n2 (people : Nat) : Prop :=
  people ≥ 1

/-- 제43조제5항. 보호의무자에 의한 입원등 중 ‘3개월 이내’. -/
abbrev bound43p5 (months : Nat) : Prop :=
  months ≤ 3

/-- 제43조제5항제1호. 보호의무자에 의한 입원등 중 ‘3개월 이내’. -/
abbrev bound43p5i1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제43조제5항제2호. 보호의무자에 의한 입원등 중 ‘6개월 이내’. -/
abbrev bound43p5i2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제43조제6항제1호. 보호의무자에 의한 입원등 중 ‘2명 이상’. -/
abbrev bound43p6i1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제43조제6항제1호. 보호의무자에 의한 입원등 중 ‘1명 이상’. -/
abbrev bound43p6i1n2 (people : Nat) : Prop :=
  people ≥ 1

/-- 제43조제6항제2호. 보호의무자에 의한 입원등 중 ‘2명 이상’. -/
abbrev bound43p6i2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제43조제11항. 보호의무자에 의한 입원등 중 ‘2명 이상’. -/
abbrev bound43p11 (people : Nat) : Prop :=
  people ≥ 2

/-- 제44조제6항. 특별자치시장ㆍ특별자치도지사ㆍ시장ㆍ군수ㆍ구청장에 의한 입원 중 ‘2명 이상’. -/
abbrev bound44p6 (people : Nat) : Prop :=
  people ≥ 2

/-- 제44조제7항. 특별자치시장ㆍ특별자치도지사ㆍ시장ㆍ군수ㆍ구청장에 의한 입원 중 ‘2명 이상’. -/
abbrev bound44p7 (people : Nat) : Prop :=
  people ≥ 2

/-- 제45조제2항. 입원등의 입원적합성심사위원회 신고 등 중 ‘3일 이내’. -/
abbrev bound45p2 (days : Nat) : Prop :=
  days ≤ 3

/-- 제46조제3항. 입원적합성심사위원회의 설치 및 운영 등 중 ‘10명 이상 30명 이내’. -/
abbrev bound46p3 (people : Nat) : Prop :=
  people ≥ 10 ∧ people ≤ 30

/-- 제46조제3항. 입원적합성심사위원회의 설치 및 운영 등 중 ‘1명 이상’. -/
abbrev bound46p3n2 (people : Nat) : Prop :=
  people ≥ 1

/-- 제46조제4항. 입원적합성심사위원회의 설치 및 운영 등 중 ‘5명 이상 15명 이내’. -/
abbrev bound46p4 (people : Nat) : Prop :=
  people ≥ 5 ∧ people ≤ 15

/-- 제46조제5항. 입원적합성심사위원회의 설치 및 운영 등 중 ‘1회 이상’. -/
abbrev bound46p5 (times : Nat) : Prop :=
  times ≥ 1

/-- 제47조제3항. 입원적합성심사위원회의 심사 및 심사결과 통지 등 중 ‘1개월 이내’. -/
abbrev bound47p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제53조제4항. 정신건강심의위원회의 설치ㆍ운영 중 ‘10명 이상 20명 이내’. -/
abbrev bound53p4 (people : Nat) : Prop :=
  people ≥ 10 ∧ people ≤ 20

/-- 제53조제4항. 정신건강심의위원회의 설치ㆍ운영 중 ‘6명 이상 12명 이내’. -/
abbrev bound53p4n2 (people : Nat) : Prop :=
  people ≥ 6 ∧ people ≤ 12

/-- 제53조제5항. 정신건강심의위원회의 설치ㆍ운영 중 ‘1명 이상’. -/
abbrev bound53p5 (people : Nat) : Prop :=
  people ≥ 1

/-- 제53조제5항. 정신건강심의위원회의 설치ㆍ운영 중 ‘3명 이상’. -/
abbrev bound53p5n2 (people : Nat) : Prop :=
  people ≥ 3

/-- 제53조제5항. 정신건강심의위원회의 설치ㆍ운영 중 ‘2명 이상’. -/
abbrev bound53p5n3 (people : Nat) : Prop :=
  people ≥ 2

/-- 제53조제7항. 정신건강심의위원회의 설치ㆍ운영 중 ‘1회 이상’. -/
abbrev bound53p7 (times : Nat) : Prop :=
  times ≥ 1

/-- 제54조제2항. 정신건강심사위원회의 설치ㆍ운영 중 ‘5명 이상 9명 이내’. -/
abbrev bound54p2 (people : Nat) : Prop :=
  people ≥ 5 ∧ people ≤ 9

/-- 제54조제2항. 정신건강심사위원회의 설치ㆍ운영 중 ‘1명 이상’. -/
abbrev bound54p2n2 (people : Nat) : Prop :=
  people ≥ 1

/-- 제54조제2항. 정신건강심사위원회의 설치ㆍ운영 중 ‘2명 이상’. -/
abbrev bound54p2n3 (people : Nat) : Prop :=
  people ≥ 2

/-- 제54조제3항. 정신건강심사위원회의 설치ㆍ운영 중 ‘1회 이상’. -/
abbrev bound54p3 (times : Nat) : Prop :=
  times ≥ 1

/-- 제59조제1항. 퇴원등 명령의 통지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem59p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제59조제1항. 퇴원등 명령의 통지 등 중 ‘15일 이내’. -/
abbrev bound59p1 (days : Nat) : Prop :=
  days ≤ 15

/-- 제60조제1항. 재심사의 청구 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem60p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제62조제1항. 특별자치시장ㆍ특별자치도지사ㆍ시장ㆍ군수ㆍ구청장에 의한 입원의 해제 중 ‘3개월 이내’. -/
abbrev bound62p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제62조제2항. 특별자치시장ㆍ특별자치도지사ㆍ시장ㆍ군수ㆍ구청장에 의한 입원의 해제 중 ‘2명 이상’. -/
abbrev bound62p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제62조제2항제1호. 특별자치시장ㆍ특별자치도지사ㆍ시장ㆍ군수ㆍ구청장에 의한 입원의 해제 중 ‘3개월 이내’. -/
abbrev bound62p2i1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제62조제2항제2호. 특별자치시장ㆍ특별자치도지사ㆍ시장ㆍ군수ㆍ구청장에 의한 입원의 해제 중 ‘6개월 이내’. -/
abbrev bound62p2i2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제63조제1항. 임시 퇴원등 중 ‘2명 이상’. -/
abbrev bound63p1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제64조제5항. 외래치료 지원 등 중 ‘14일 이내’. -/
abbrev bound64p5 (days : Nat) : Prop :=
  days ≤ 14

/-- 제64조제7항. 외래치료 지원 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem64p7 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제66조제1항. 보고ㆍ검사 등 중 ‘1회 이상’. -/
abbrev bound66p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제70조제4항. 인권교육 중 각 호의 결합(어느 하나). -/
abbrev anyItem70p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제70조제4항. 인권교육 중 ‘6개월 이내’. -/
abbrev bound70p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제73조제2항. 특수치료의 제한 중 ‘2명 이상’. -/
abbrev bound73p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제81조의2제2항. 상속인 없는 재산의 처리 중 ‘3개월 이상’. -/
abbrev bound81s2p2 (months : Nat) : Prop :=
  months ≥ 3

/-- 제84조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem84 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12

/-- 제84조. 벌칙 중 ‘5년 이하’. -/
abbrev bound84 (years : Nat) : Prop :=
  years ≤ 5

/-- 제84조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount84 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제85조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem85 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제85조. 벌칙 중 ‘3년 이하’. -/
abbrev bound85 (years : Nat) : Prop :=
  years ≤ 3

/-- 제85조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount85 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제86조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem86 (item1 item1s2 item1s3 item1s4 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item1s4 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제86조. 벌칙 중 ‘1년 이하’. -/
abbrev bound86 (years : Nat) : Prop :=
  years ≤ 1

/-- 제86조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount86 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제87조. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount87 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제88조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare88 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제89조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem89p1 (item1 item1s2 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제89조제1항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount89p1 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.MentalHealth
