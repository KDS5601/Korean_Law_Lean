import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 환경오염시설의 통합관리에 관한 법률 -/

namespace KoreanLaw.PollutionFacilities

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«오염물질등» : LegalTerm .pollutionFacilities :=
  ⟨"오염물질등", "제2조제1호", "“오염물질등”이란 환경오염의 원인이 되는 것으로서 다음 각 목의 물질 등을 말한다.\n가. 「대기환경보전법」 제2조제1호의 대기오염물질\n나. 「대기환경보전법」 제2조제10호의 휘발성유기화합물\n다. 「대기환경보전법」 제43조제1항에 따른 비산먼지\n라. 「소음ㆍ진동관리법」 제2조제1호 및 제2호의 소음(騷音) 및 진동(振動)\n마. 「물환경보전법」 제2조제7호의 수질오염물질\n바. 「악취방지법」 제2조제1호의 악취\n사. 「잔류성유기오염물질 관리법」 제2조제1호의 잔류성유기오염물질\n아. 「토양환경보전법」 제2조제2호의 토양오염물질\n자. 「폐기물관리법」 제2조제1호의 폐기물"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«배출시설등» : LegalTerm .pollutionFacilities :=
  ⟨"배출시설등", "제2조제2호", "“배출시설등”이란 오염물질등을 배출하는 시설물, 기계 또는 기구 등으로서 다음 각 목의 것을 말한다.\n가. 「대기환경보전법」 제2조제10호의 휘발성유기화합물을 배출하는 시설\n나. 「대기환경보전법」 제2조제11호의 대기오염물질배출시설\n다. 「대기환경보전법」 제38조의2제1항의 대기오염물질을 비산배출하는 배출시설\n라. 「대기환경보전법」 제43조제1항에 따른 비산먼지를 발생시키는 사업\n마. 「소음ㆍ진동관리법」 제2조제3호의 소음ㆍ진동배출시설\n바. 「물환경보전법」 제2조제2호의 비점오염원(非點汚染源)\n사. 「물환경보전법」 제2조제10호의 폐수배출시설\n아. 「악취방지법」 제2조제3호의 악취배출시설\n자. 「잔류성유기오염물질 관리법」 제2조제2호의 배출시설\n차. 「토양환경보전법」 제2조제4호의 특정토양오염관리대상시설\n카. 「폐기물관리법」 제2조제8호의 폐기물처리시설 중 기후에너지환경부령으로 정하는 시설"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«방지시설» : LegalTerm .pollutionFacilities :=
  ⟨"방지시설", "제2조제3호", "“방지시설”이란 배출시설등으로부터 나오는 오염물질등을 없애거나 줄이는 시설로서 기후에너지환경부령으로 정하는 시설을 말한다."⟩

/-- 제27조제3항. 설치 선언. -/
def «설치».«통합환경관리정보공개심의위원회» : Institution .pollutionFacilities :=
  ⟨"통합환경관리정보공개심의위원회", "제27조제3항", .required, "제1항 및 제2항에 따라 정보의 공개 여부를 심의하기 위하여 통합환경관리정보공개심의위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제11조의5제2항. 통합허가대행업 승계 사실 신고. -/
abbrev report (rightsAndDutiesSucceeded prescribedForm toMinister withinOneMonth : Prop) : Prop :=
  rightsAndDutiesSucceeded → prescribedForm ∧ toMinister ∧ withinOneMonth

/-- 제21조의3제3항. 통합환경관리인의 업무. 해당 요청을 받은 자의 이행 의무와 정당한 사유의 예외. -/
abbrev responseRequired (withinScope requestReceived validExcuse complied : Prop) : Prop :=
  withinScope ∧ requestReceived ∧ ¬validExcuse → complied

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항. 통합허가 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제6조제3항. 통합허가 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제6조제4항. 통합허가 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p4 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제7조제3항. 허가기준 등 중 ‘30일 이내’. -/
abbrev bound7p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제7조제4항. 허가기준 등 중 ‘10일 이내’. -/
abbrev bound7p4 (days : Nat) : Prop :=
  days ≤ 10

/-- 제7조제4항. 허가기준 등 중 ‘10일 이내’. -/
abbrev bound7p4n2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제7조제5항. 허가기준 등 중 각 호의 결합(모두). -/
abbrev allItems7p5 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제9조제1항. 허가조건 및 허가배출기준의 변경 중 ‘5년마다’. -/
abbrev cycle9p1 (years : Nat) : Prop :=
  years = 5

/-- 제9조제2항. 허가조건 및 허가배출기준의 변경 중 ‘5년마다’. -/
abbrev cycle9p2 (years : Nat) : Prop :=
  years = 5

/-- 제11조제2항. 권리ㆍ의무의 승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제11조의3. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem11s3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제11조의5제2항. 통합허가대행업자의 권리ㆍ의무 승계 중 ‘1개월 이내’. -/
abbrev bound11s5p2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제11조의6. 업무의 폐업ㆍ휴업 중 ‘30일 이상’. -/
abbrev bound11s6 (days : Nat) : Prop :=
  days ≥ 30

/-- 제11조의7제1항. 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11s7p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제11조의7제1항. 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound11s7p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제11조의7제1항제3호. 등록의 취소 등 중 ‘2년 이내’. -/
abbrev bound11s7p1i3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제11조의7제1항제3호. 등록의 취소 등 중 ‘2년 이상’. -/
abbrev bound11s7p1i3n2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제11조의7제1항제7호. 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound11s7p1i7 (months : Nat) : Prop :=
  months ≤ 6

/-- 제14조제2항. 개선명령 등 중 ‘6개월 이내’. -/
abbrev bound14p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제15조제1항. 배출부과금의 부과ㆍ징수 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조제1항. 배출부과금의 감면 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제16조제2항. 배출부과금의 감면 등 중 ‘3천원 미만’(원 단위). -/
abbrev amount16p2 (won : Nat) : Prop :=
  won < 3000

/-- 제18조제1항. 배출부과금의 징수유예ㆍ분할납부 및 징수절차 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조제2항. 배출부과금의 징수유예ㆍ분할납부 및 징수절차 중 ‘2배 이상’. -/
abbrev bound18p2 (multiple : Nat) : Prop :=
  multiple ≥ 2

/-- 제18조제4항. 배출부과금의 징수유예ㆍ분할납부 및 징수절차 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제20조제4항. 측정기기의 운영ㆍ관리 등 중 ‘6개월 이내’. -/
abbrev bound20p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제21조제3항. 배출시설등 및 방지시설의 운영ㆍ관리 등 중 ‘6개월 이내’. -/
abbrev bound21p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제21조의2제4항. 통합환경관리인의 선임 등 중 ‘30일 이내’. -/
abbrev bound21s2p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제21조의3제3항. 통합환경관리인의 업무 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation21s3p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제21조의4제1항제1호. 보수교육 중 ‘6개월 이내’. -/
abbrev bound21s4p1i1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제21조의4제1항제2호. 보수교육 중 ‘6개월 이내’. -/
abbrev bound21s4p1i2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제21조의4제2항. 보수교육 중 ‘1년 이내’. -/
abbrev bound21s4p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제21조의5제4항. 교육의 위탁 중 ‘1회 이상’. -/
abbrev bound21s5p4 (times : Nat) : Prop :=
  times ≥ 1

/-- 제21조의5제4항. 교육의 위탁 중 ‘매년’의 주기. -/
abbrev annual21s5p4 (years : Nat) : Prop :=
  years = 1

/-- 제22조제1항. 허가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15

/-- 제22조제1항. 허가의 취소 등 중 ‘6개월 이내’. -/
abbrev bound22p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제22조제1항제3호. 허가의 취소 등 중 ‘5년 이내’. -/
abbrev bound22p1i3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제22조제2항. 허가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제22조제2항. 허가의 취소 등 중 ‘6개월 이내’. -/
abbrev bound22p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제22조제3항. 허가의 취소 등 중 ‘6개월 이내’. -/
abbrev bound22p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제23조제1항. 과징금 중 ‘3억원 이하’(원 단위). -/
abbrev amount23p1 (won : Nat) : Prop :=
  won ≤ 300000000

/-- 제23조제1항제2호. 과징금 중 ‘30일 이상’. -/
abbrev bound23p1i2 (days : Nat) : Prop :=
  days ≥ 30

/-- 제23조제2항. 과징금 중 ‘10억원 이하’(원 단위). -/
abbrev amount23p2 (won : Nat) : Prop :=
  won ≤ 1000000000

/-- 제25조제3항. 실태조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation25p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제27조제2항. 정보 공개 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제34조. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem34 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제36조. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem36 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제37조. 규제의 재검토 중 ‘2년마다’. -/
abbrev cycle37 (years : Nat) : Prop :=
  years = 2

/-- 제38조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem38 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제38조. 벌칙 중 ‘7년 이하’. -/
abbrev bound38 (years : Nat) : Prop :=
  years ≤ 7

/-- 제38조. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount38 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제39조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem39 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제39조. 벌칙 중 ‘5년 이하’. -/
abbrev bound39 (years : Nat) : Prop :=
  years ≤ 5

/-- 제39조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount39 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제40조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem40 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제40조. 벌칙 중 ‘3년 이하’. -/
abbrev bound40 (years : Nat) : Prop :=
  years ≤ 3

/-- 제40조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount40 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제41조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem41 (item1 item1s2 item1s3 item1s4 item1s5 item1s6 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item1s4 ∨ item1s5 ∨ item1s6

/-- 제41조. 벌칙 중 ‘2년 이하’. -/
abbrev bound41 (years : Nat) : Prop :=
  years ≤ 2

/-- 제41조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount41 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제42조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem42 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제42조. 벌칙 중 ‘1년 이하’. -/
abbrev bound42 (years : Nat) : Prop :=
  years ≤ 1

/-- 제42조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount42 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제43조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem43 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제43조. 벌칙 중 ‘5백만원 이하’(원 단위). -/
abbrev amount43 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제44조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem44 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제44조. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount44 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제45조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem45 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제45조. 벌칙 중 ‘1백만원 이하’(원 단위). -/
abbrev amount45 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제46조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare46 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제47조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem47p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제47조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem47p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제47조제2항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount47p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제47조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem47p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제47조제3항. 과태료 중 ‘7백만원 이하’(원 단위). -/
abbrev amount47p3 (won : Nat) : Prop :=
  won ≤ 7000000

/-- 제47조제4항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem47p4 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제47조제4항. 과태료 중 ‘5백만원 이하’(원 단위). -/
abbrev amount47p4 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제47조제5항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem47p5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제47조제5항. 과태료 중 ‘3백만원 이하’(원 단위). -/
abbrev amount47p5 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제47조제6항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem47p6 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제47조제6항. 과태료 중 ‘2백만원 이하’(원 단위). -/
abbrev amount47p6 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.PollutionFacilities
