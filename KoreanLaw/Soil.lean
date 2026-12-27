import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 토양환경보전법 -/

namespace KoreanLaw.Soil

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«토양오염» : LegalTerm .soil :=
  ⟨"토양오염", "제2조제1호", "“토양오염”이란 사업활동이나 그 밖의 사람의 활동에 의하여 토양이 오염되는 것으로서 사람의 건강ㆍ재산이나 환경에 피해를 주는 상태를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«토양오염물질» : LegalTerm .soil :=
  ⟨"토양오염물질", "제2조제2호", "“토양오염물질”이란 토양오염의 원인이 되는 물질로서 기후에너지환경부령으로 정하는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«토양오염관리대상시설» : LegalTerm .soil :=
  ⟨"토양오염관리대상시설", "제2조제3호", "“토양오염관리대상시설”이란 토양오염물질의 생산ㆍ운반ㆍ저장ㆍ취급ㆍ가공 또는 처리 등으로 토양을 오염시킬 우려가 있는 시설ㆍ장치ㆍ건물ㆍ구축물(構築物) 및 그 밖에 기후에너지환경부령으로 정하는 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«특정토양오염관리대상시설» : LegalTerm .soil :=
  ⟨"특정토양오염관리대상시설", "제2조제4호", "“특정토양오염관리대상시설”이란 토양을 현저하게 오염시킬 우려가 있는 토양오염관리대상시설로서 기후에너지환경부령으로 정하는 것을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«토양정화» : LegalTerm .soil :=
  ⟨"토양정화", "제2조제5호", "“토양정화”란 생물학적 또는 물리적ㆍ화학적 처리 등의 방법으로 토양 중의 오염물질을 감소ㆍ제거하거나 토양 중의 오염물질에 의한 위해를 완화하는 것을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«토양정밀조사» : LegalTerm .soil :=
  ⟨"토양정밀조사", "제2조제6호", "“토양정밀조사”란 제4조의2에 따른 우려기준을 넘거나 넘을 가능성이 크다고 판단되는 지역에 대하여 오염물질의 종류, 오염의 정도 및 범위 등을 기후에너지환경부령으로 정하는 바에 따라 조사하는 것을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«토양정화업» : LegalTerm .soil :=
  ⟨"토양정화업", "제2조제7호", "“토양정화업”이란 토양정화를 수행하는 업(業)을 말한다."⟩

/-- 제10조의5제1항. 설치 선언. -/
def «설치».«토양정화 공제조합» : Institution .soil :=
  ⟨"토양정화 공제조합", "제10조의5제1항", .optional, "특정토양오염관리대상시설의 설치자ㆍ운영자 및 제23조의7제1항에 따라 토양정화업의 등록을 한 자(이하 “토양정화업자”라 한다)는 제11조제3항에 따른 오염토양의 정화를 보증하고 토양정화에 드는 재원을 확보하기 위하여 기후에너지환경부장관의 허가를 받아 토양정화 공제조합(이하 “조합”이라 한다)을 설립할 수 있다."⟩

/-- 제10조의9제1항. 설치 선언. -/
def «설치».«토양정화자문위원회» : Institution .soil :=
  ⟨"토양정화자문위원회", "제10조의9제1항", .required, "제10조의4제3항에 따른 시ㆍ도지사 또는 시장ㆍ군수ㆍ구청장의 자문에 응하기 위하여 기후에너지환경부에 토양정화자문위원회(이하 “위원회”라 한다)를 둔다."⟩

/-- 제10조의10제1항. 설치 선언. -/
def «설치».«토양환경센터» : Institution .soil :=
  ⟨"토양환경센터", "제10조의10제1항", .optional, "기후에너지환경부장관은 토양보전과 관련된 다음 각 호의 업무를 효율적으로 추진하기 위하여 토양환경센터를 설치ㆍ운영할 수 있다.\n1. 토양환경산업과 관련된 연구 및 기술의 개발ㆍ활용에 관한 사항\n2. 토양보전과 관련된 기술의 보급, 실용화 촉진 및 해외시장 진출 지원\n3. 토양환경산업과 관련된 정보의 수집ㆍ활용ㆍ교육ㆍ홍보 및 국제협력에 관한 사항\n4. 토양환경산업 활성화에 관한 사항\n5. 제1호부터 제4호까지의 업무와 관련하여 국가, 지방자치단체, 「공공기관의 운영에 관한 법률」 제4조에 따른 공공기관으로부터 위탁받은 업무"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제1항. 토양보전기본계획의 수립 등. 10년 단위의 수립 및 시행 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp implemented : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 10 ∧ drawnUp ∧ implemented

/-- 제10조의5제3항. 조합의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 토양보전기본계획의 수립 등 중 ‘10년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 10

/-- 제4조제3항. 토양보전기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems4p3 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제4조의4제2항. 토양오염관리대상시설 등 조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation4s4p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제5조제4항. 토양오염도 측정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제6조의2제1항. 표토의 침식 현황 조사 중 각 호의 결합(어느 하나). -/
abbrev anyItem6s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제6조의3제1항. 국유재산 등에 대한 토양정화 중 각 호의 결합(어느 하나). -/
abbrev anyItem6s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제7조제1항. 토지 등의 수용 및 사용 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제9조제5항. 손실보상 중 ‘1개월 이내’. -/
abbrev bound9p5 (months : Nat) : Prop :=
  months ≤ 1

/-- 제10조의2제1항. 토양환경평가 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조의4제1항. 오염토양의 정화책임 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s4p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제10조의4제2항. 오염토양의 정화책임 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s4p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제10조의4제5항. 오염토양의 정화책임 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s4p5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제10조의9제2항. 토양정화자문위원회 중 ‘5명 이상’. -/
abbrev bound10s9p2 (people : Nat) : Prop :=
  people ≥ 5

/-- 제11조제1항. 토양오염의 신고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제12조제2항. 특정토양오염관리대상시설의 신고 등 중 ‘10일 이내’. -/
abbrev bound12p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제12조제2항. 특정토양오염관리대상시설의 신고 등 중 ‘7일 이내’. -/
abbrev bound12p2n2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제14조제1항. 특정토양오염관리대상시설의 설치자에 대한 명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조제3항. 토양오염방지 조치명령 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조의4. 오염토양의 투기 금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15s4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조의5제2항. 위해성평가 중 각 호의 결합(어느 하나). -/
abbrev anyItem15s5p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제18조제2항. 대책계획의 수립ㆍ시행 중 각 호의 결합(모두). -/
abbrev allItems18p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제22조제1항. 대책지역의 지정해제 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조의2제3항. 토양관련전문기관의 종류 및 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23s2p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제23조의3. 토양관련전문기관의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem23s3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제23조의6제1항. 토양관련전문기관의 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23s6p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조의6제1항제2호. 토양관련전문기관의 지정취소 등 중 ‘3개월 이내’. -/
abbrev bound23s6p1i2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제23조의6제2항. 토양관련전문기관의 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23s6p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제23조의6제2항. 토양관련전문기관의 지정취소 등 중 ‘6개월 이내’. -/
abbrev bound23s6p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제23조의6제3항. 토양관련전문기관의 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23s6p3 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제23조의6제3항. 토양관련전문기관의 지정취소 등 중 ‘6개월 이내’. -/
abbrev bound23s6p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제23조의6제3항제2호. 토양관련전문기관의 지정취소 등 중 ‘2년 이내’. -/
abbrev bound23s6p3i2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제23조의6제3항제2호. 토양관련전문기관의 지정취소 등 중 ‘2년 이상’. -/
abbrev bound23s6p3i2n2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제23조의10제1항. 토양정화업의 등록취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23s10p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조의10제1항제2호. 토양정화업의 등록취소 등 중 ‘3개월 이내’. -/
abbrev bound23s10p1i2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제23조의10제2항. 토양정화업의 등록취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23s10p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제23조의10제2항. 토양정화업의 등록취소 등 중 ‘6개월 이내’. -/
abbrev bound23s10p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제23조의10제3항. 토양정화업의 등록취소 등 중 ‘2년 이내’. -/
abbrev bound23s10p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제23조의10제3항. 토양정화업의 등록취소 등 중 ‘2년 이상’. -/
abbrev bound23s10p3n2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제23조의10제3항. 토양정화업의 등록취소 등 중 ‘6개월 이내’. -/
abbrev bound23s10p3n3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제23조의11제3항. 등록취소 또는 영업정지된 토양정화업자의 계속공사 등 중 ‘30일 이내’. -/
abbrev bound23s11p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제23조의12제1항. 권리ㆍ의무의 승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem23s12p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조의12제1항. 권리ㆍ의무의 승계 중 ‘3개월 이내’. -/
abbrev bound23s12p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제23조의12제2항. 권리ㆍ의무의 승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem23s12p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제23조의12제3항. 권리ㆍ의무의 승계 중 ‘1개월 이내’. -/
abbrev bound23s12p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제24조. 대집행 중 각 호의 결합(어느 하나). -/
abbrev anyItem24 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제26조의2제1항. 보고 및 검사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem26s2p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제26조의2제2항. 보고 및 검사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem26s2p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제26조의2제3항. 보고 및 검사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem26s2p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제26조의3제1항. 특정토양오염관리대상시설 설치현황 등의 보고 중 ‘매년’의 주기. -/
abbrev annual26s3p1 (years : Nat) : Prop :=
  years = 1

/-- 제26조의3제2항. 특정토양오염관리대상시설 설치현황 등의 보고 중 ‘매년’의 주기. -/
abbrev annual26s3p2 (years : Nat) : Prop :=
  years = 1

/-- 제26조의5. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem26s5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조. 벌칙 중 ‘5년 이하’. -/
abbrev bound28 (years : Nat) : Prop :=
  years ≤ 5

/-- 제28조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount28 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제29조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem29 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제29조. 벌칙 중 ‘2년 이하’. -/
abbrev bound29 (years : Nat) : Prop :=
  years ≤ 2

/-- 제29조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount29 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제30조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem30 (item1 item1s2 item1s3 item2 item3 item4 item5 item6 item7 item8 item8s2 item9 item10 item11 item12 item13 item14 item15 item16 item17 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item8s2 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16 ∨ item17

/-- 제30조. 벌칙 중 ‘1년 이하’. -/
abbrev bound30 (years : Nat) : Prop :=
  years ≤ 1

/-- 제30조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount30 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제31조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare31 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제32조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제32조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount32p1 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제32조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p2 (item1 item1s2 item2 item3 item4 item5 item5s2 item5s3 item5s4 item6 item7 item8 item9 item10 item11 item11s2 item12 item13 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item5s2 ∨ item5s3 ∨ item5s4 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item11s2 ∨ item12 ∨ item13

/-- 제32조제2항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount32p2 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.Soil
