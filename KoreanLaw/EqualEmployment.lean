import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 남녀고용평등과 일ㆍ가정 양립 지원에 관한 법률 -/

namespace KoreanLaw.EqualEmployment

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«차별» : LegalTerm .equalEmployment :=
  ⟨"차별", "제2조제1호", "\"차별\"이란 사업주가 근로자에게 성별, 혼인, 가족 안에서의 지위, 임신 또는 출산 등의 사유로 합리적인 이유 없이 채용 또는 근로의 조건을 다르게 하거나 그 밖의 불리한 조치를 하는 경우[사업주가 채용조건이나 근로조건은 동일하게 적용하더라도 그 조건을 충족할 수 있는 남성 또는 여성이 다른 한 성(性)에 비하여 현저히 적고 그에 따라 특정 성에게 불리한 결과를 초래하며 그 조건이 정당한 것임을 증명할 수 없는 경우를 포함한다]를 말한다. 다만, 다음 각 목의 어느 하나에 해당하는 경우는 제외한다.\n가. 직무의 성격에 비추어 특정 성이 불가피하게 요구되는 경우\n나. 여성 근로자의 임신ㆍ출산ㆍ수유 등 모성보호를 위한 조치를 하는 경우\n다. 그 밖에 이 법 또는 다른 법률에 따라 적극적 고용개선조치를 하는 경우"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«직장 내 성희롱» : LegalTerm .equalEmployment :=
  ⟨"직장 내 성희롱", "제2조제2호", "\"직장 내 성희롱\"이란 사업주, 법인의 대표자, 상급자 또는 근로자가 직장 내의 지위를 이용하거나 업무와 관련하여 다른 근로자에게 성적 언동 등으로 성적 굴욕감 또는 혐오감을 느끼게 하거나 성적 언동 또는 그 밖의 요구 등에 따르지 아니하였다는 이유로 근로조건 및 고용에서 불이익을 주는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«적극적 고용개선조치» : LegalTerm .equalEmployment :=
  ⟨"적극적 고용개선조치", "제2조제3호", "\"적극적 고용개선조치\"란 현존하는 남녀 간의 고용차별을 없애거나 고용평등을 촉진하기 위하여 잠정적으로 특정 성을 우대하는 조치를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«근로자» : LegalTerm .equalEmployment :=
  ⟨"근로자", "제2조제4호", "\"근로자\"란 사업주에게 고용된 사람과 취업할 의사를 가진 사람을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조의2제1항. 기본계획 수립 중 ‘5년마다’. -/
abbrev cycle6s2p1 (years : Nat) : Prop :=
  years = 5

/-- 제6조의2제2항. 기본계획 수립 중 각 호의 결합(모두). -/
abbrev allItems6s2p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제13조제1항. 직장 내 성희롱 예방 교육 등 중 ‘매년’의 주기. -/
abbrev annual13p1 (years : Nat) : Prop :=
  years = 1

/-- 제13조의2제3항. 성희롱 예방 교육의 위탁 중 ‘1명 이상’. -/
abbrev bound13s2p3 (people : Nat) : Prop :=
  people ≥ 1

/-- 제13조의2제5항. 성희롱 예방 교육의 위탁 중 각 호의 결합(어느 하나). -/
abbrev anyItem13s2p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조의2제5항제2호. 성희롱 예방 교육의 위탁 중 ‘3개월 이상’. -/
abbrev bound13s2p5i2 (months : Nat) : Prop :=
  months ≥ 3

/-- 제14조제6항. 직장 내 성희롱 발생 시 조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p6 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제17조의3제1항. 적극적 고용개선조치 시행계획의 수립ㆍ제출 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17s3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조의3제1항. 난임치료휴가 중 ‘6일 이내’. -/
abbrev bound18s3p1 (days : Nat) : Prop :=
  days ≤ 6

/-- 제18조의4제3항. 배우자 유산ㆍ사산휴가 중 ‘20일 이내’. -/
abbrev bound18s4p3 (days : Nat) : Prop :=
  days ≤ 20

/-- 제19조제1항. 육아휴직 중 ‘8세 이하’. -/
abbrev bound19p1 (age : Nat) : Prop :=
  age ≤ 8

/-- 제19조제2항. 육아휴직 중 ‘1년 이내’. -/
abbrev bound19p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제19조제2항. 육아휴직 중 ‘6개월 이내’. -/
abbrev bound19p2n2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제19조제2항제1호. 육아휴직 중 ‘3개월 이상’. -/
abbrev bound19p2i1 (months : Nat) : Prop :=
  months ≥ 3

/-- 제19조제6항. 육아휴직 중 ‘8세 이하’. -/
abbrev bound19p6 (age : Nat) : Prop :=
  age ≤ 8

/-- 제19조의2제1항. 육아기 근로시간 단축 중 ‘12세 이하’. -/
abbrev bound19s2p1 (age : Nat) : Prop :=
  age ≤ 12

/-- 제19조의2제3항. 육아기 근로시간 단축 중 ‘15시간 이상’. -/
abbrev bound19s2p3 (hours : Nat) : Prop :=
  hours ≥ 15

/-- 제19조의2제4항. 육아기 근로시간 단축 중 ‘1년 이내’. -/
abbrev bound19s2p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제19조의3제3항. 육아기 근로시간 단축 중 근로조건 등 중 ‘12시간 이내’. -/
abbrev bound19s3p3 (hours : Nat) : Prop :=
  hours ≤ 12

/-- 제19조의4제2항. 육아휴직과 육아기 근로시간 단축의 사용형태 중 ‘1개월 이상’. -/
abbrev bound19s4p2 (months : Nat) : Prop :=
  months ≥ 1

/-- 제19조의5제1항. 육아지원을 위한 그 밖의 조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem19s5p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제19조의5제1항. 육아지원을 위한 그 밖의 조치 중 ‘8세 이하’. -/
abbrev bound19s5p1 (age : Nat) : Prop :=
  age ≤ 8

/-- 제22조의2제3항. 근로자의 가족 돌봄 등을 위한 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem22s2p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제22조의2제4항제1호. 근로자의 가족 돌봄 등을 위한 지원 중 ‘30일 이상’. -/
abbrev bound22s2p4i1 (days : Nat) : Prop :=
  days ≥ 30

/-- 제22조의2제5항. 근로자의 가족 돌봄 등을 위한 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem22s2p5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제22조의3제1항. 가족돌봄 등을 위한 근로시간 단축 중 각 호의 결합(어느 하나). -/
abbrev anyItem22s3p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제22조의3제3항. 가족돌봄 등을 위한 근로시간 단축 중 ‘15시간 이상’. -/
abbrev bound22s3p3 (hours : Nat) : Prop :=
  hours ≥ 15

/-- 제22조의3제4항. 가족돌봄 등을 위한 근로시간 단축 중 ‘1년 이내’. -/
abbrev bound22s3p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제22조의4제3항. 가족돌봄 등을 위한 근로시간 단축 중 근로조건 등 중 ‘12시간 이내’. -/
abbrev bound22s4p3 (hours : Nat) : Prop :=
  hours ≤ 12

/-- 제26조제1항. 차별적 처우등의 시정신청 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조제2항. 조정ㆍ중재 중 ‘14일 이내’. -/
abbrev bound28p2 (days : Nat) : Prop :=
  days ≤ 14

/-- 제28조제4항. 조정ㆍ중재 중 ‘60일 이내’. -/
abbrev bound28p4 (days : Nat) : Prop :=
  days ≤ 60

/-- 제29조의3제1항. 시정명령 등의 확정 중 ‘10일 이내’. -/
abbrev bound29s3p1 (days : Nat) : Prop :=
  days ≤ 10

/-- 제29조의3제2항. 시정명령 등의 확정 중 ‘15일 이내’. -/
abbrev bound29s3p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제29조의7. 차별적 처우등의 시정신청 등으로 인한 불리한 처우의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem29s7 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조의2제1항. 자료 제공의 요청 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation31s2p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제35조제2항. 경비보조 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제36조의2. 규제의 재검토 중 ‘5년마다’. -/
abbrev cycle36s2 (years : Nat) : Prop :=
  years = 5

/-- 제37조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound37p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제37조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount37p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제37조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p2 (item1 item2 item2s2 item2s3 item2s4 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item2s3 ∨ item2s4 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제37조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound37p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제37조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount37p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제37조제3항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount37p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제37조제4항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p4 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제37조제4항. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount37p4 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제38조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare38 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제39조제1항. 과태료 중 ‘1억원 이하’(원 단위). -/
abbrev amount39p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제39조제2항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount39p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제39조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p3 (item1s2 item1s3 item1s4 item1s5 item1s6 item1s7 item2 item3 item3s2 item3s3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1s2 ∨ item1s3 ∨ item1s4 ∨ item1s5 ∨ item1s6 ∨ item1s7 ∨ item2 ∨ item3 ∨ item3s2 ∨ item3s3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제39조제3항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount39p3 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제39조제4항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p4 (item1s2 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제39조제4항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount39p4 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.EqualEmployment
