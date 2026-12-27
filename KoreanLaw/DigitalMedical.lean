import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 디지털의료제품법 -/

namespace KoreanLaw.DigitalMedical

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«디지털의료제품» : LegalTerm .digitalMedical :=
  ⟨"디지털의료제품", "제2조제1호", "“디지털의료제품”이란 디지털의료기기, 디지털융합의약품 및 디지털의료ㆍ건강지원기기를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«디지털의료기기» : LegalTerm .digitalMedical :=
  ⟨"디지털의료기기", "제2조제2호", "“디지털의료기기”란 지능정보기술, 로봇기술, 정보통신기술 등 총리령으로 정하는 첨단 기술(이하 “디지털기술”이라 한다)이 적용된 「의료기기법」 제2조제1항에 따른 의료기기(「체외진단의료기기법」 제2조제1호에 따른 체외진단의료기기를 포함한다) 또는 이와 디지털의료ㆍ건강지원기기가 조합된 제품으로서 다음 각 목의 어느 하나에 해당하는 제품을 말한다.\n가. 질병의 진단ㆍ치료 또는 예후를 관찰하기 위한 목적으로 사용되는 제품\n나. 질병의 치료 반응 및 치료 결과를 예측하기 위한 목적으로 사용되는 제품\n다. 질병의 치료 효과 또는 부작용을 모니터링하기 위한 목적으로 사용되는 제품\n라. 그 밖에 재활을 보조하는 목적으로 사용되는 제품으로서 식품의약품안전처장이 지정하는 제품"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«디지털융합의약품» : LegalTerm .digitalMedical :=
  ⟨"디지털융합의약품", "제2조제3호", "“디지털융합의약품”이란 「약사법」 제2조제4호에 따른 의약품(「첨단재생의료 및 첨단바이오의약품 안전 및 지원에 관한 법률」 제2조제7호에 따른 첨단바이오의약품을 포함한다. 이하 “의약품”이라 한다)과 디지털의료기기 또는 디지털의료ㆍ건강지원기기가 조합된 의약품을 말한다. 다만, 주된 기능이 디지털의료기기에 해당하는 경우는 제외한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«디지털의료ㆍ건강지원기기» : LegalTerm .digitalMedical :=
  ⟨"디지털의료ㆍ건강지원기기", "제2조제4호", "“디지털의료ㆍ건강지원기기”란 디지털의료기기에 해당하지 아니하나 의료의 지원 또는 건강의 유지ㆍ향상을 목적으로 생체신호를 모니터링ㆍ측정ㆍ수집 및 분석하거나, 생활습관을 기록ㆍ분석하여 식이ㆍ운동 등 건강관리 정보를 제공하는 목적으로 사용되는 디지털기술이 적용된 기구ㆍ기계ㆍ장치ㆍ소프트웨어 또는 이와 유사한 제품으로서 식품의약품안전처장이 지정하는 제품을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«임상시험» : LegalTerm .digitalMedical :=
  ⟨"임상시험", "제2조제5호", "“임상시험”이란 디지털의료기기 및 디지털융합의약품의 안전성과 유효성을 증명하기 위하여 사람을 대상으로 수행하는 시험ㆍ연구를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«임상적 성능시험» : LegalTerm .digitalMedical :=
  ⟨"임상적 성능시험", "제2조제6호", "“임상적 성능시험”이란 디지털의료기기의 성능을 증명하기 위하여 검체(「체외진단의료기기법」 제2조제2호에 따른 검체를 말한다. 이하 같다)를 분석하여 임상적ㆍ생리적ㆍ병리학적 상태를 예측하거나 그 결과를 확인하는 시험ㆍ연구를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«디지털의료기기소프트웨어» : LegalTerm .digitalMedical :=
  ⟨"디지털의료기기소프트웨어", "제2조제7호", "“디지털의료기기소프트웨어”란 디지털의료기기의 일부를 구성하거나 그 자체로 디지털의료기기인 소프트웨어로서 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 내장형 디지털의료기기소프트웨어: 디지털의료기기에 설치 또는 유ㆍ무선으로 연결되어 그 디지털의료기기를 제어ㆍ구동하거나 그 디지털의료기기로부터 생성된 데이터의 저장, 신호ㆍ영상의 처리 등을 목적으로 사용되는 소프트웨어\n나. 독립형 디지털의료기기소프트웨어: 전자ㆍ기계장치 등 하드웨어에 결합되지 아니하고 범용 컴퓨터 등과 동등한 환경에서 운영되며 그 자체로 디지털의료기기에 해당하는 독립적인 형태의 소프트웨어\n다. 가목 또는 나목과 유사한 소프트웨어로서 식품의약품안전처장이 지정하는 소프트웨어"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제8조제8항. 디지털의료기기 제조업허가 신청 수령일부터 최초 통지 기한. -/
abbrev notice (days : Nat) : Prop :=
  days ≤ 25

/-- 제8조제9항. 유효한 처리기간의 마지막 날까지 허가 여부 또는 연장을 통지하지 않았을 때의 허가 간주일. -/
abbrev deemedPermit (notified extensionNotified : Prop) (lastDay permitDay : Nat) : Prop :=
  ¬notified ∧ ¬extensionNotified → permitDay = lastDay + 1

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항. 디지털의료제품 안전관리종합계획 등 중 ‘3년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 3

/-- 제6조제2항. 디지털의료제품 안전관리종합계획 등 중 각 호의 결합(모두). -/
abbrev allItems6p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제6조제7항. 디지털의료제품 안전관리종합계획 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6p7 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제8조제2항. 디지털의료기기 제조업허가 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제8조제8항. 디지털의료기기 제조업허가 등 중 ‘25일 이내’. -/
abbrev bound8p8 (days : Nat) : Prop :=
  days ≤ 25

/-- 제9조제2항. 임상시험계획의 승인 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조제5항. 임상시험계획의 승인 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조제7항. 임상시험계획의 승인 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p7 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제10조제4항. 임상적 성능시험계획의 승인 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조제3항. 변경허가 등 중 ‘15일 이내’. -/
abbrev bound11p3 (days : Nat) : Prop :=
  days ≤ 15

/-- 제16조제2항. 우수 관리체계 인증 중 각 호의 결합(모두). -/
abbrev allItems16p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제19조제1항. 우수 관리체계 인증의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제25조제3항. 적합판정 확인ㆍ조사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제29조제5항. 디지털융합의약품 제조업허가 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p5 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제30조제4항. 디지털융합의약품 수입허가 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제39조제1항. 허가ㆍ신고 등의 사전 검토 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제43조제3항. 전문인력의 양성 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제43조제3항제2호. 전문인력의 양성 중 ‘3개월 이상’. -/
abbrev bound43p3i2 (months : Nat) : Prop :=
  months ≥ 3

/-- 제50조제1항. 업무의 정지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 item17 item18 item19 item20 item21 item22 item23 item24 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16 ∨ item17 ∨ item18 ∨ item19 ∨ item20 ∨ item21 ∨ item22 ∨ item23 ∨ item24

/-- 제50조제1항제2호. 업무의 정지 등 중 ‘6개월 이내’. -/
abbrev bound50p1i2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제50조제1항제17호. 업무의 정지 등 중 ‘6개월 이내’. -/
abbrev bound50p1i17 (months : Nat) : Prop :=
  months ≤ 6

/-- 제50조제1항제18호. 업무의 정지 등 중 ‘6개월 이내’. -/
abbrev bound50p1i18 (months : Nat) : Prop :=
  months ≤ 6

/-- 제52조제1항. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem52p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제55조. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem55 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제56조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem56p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제56조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound56p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제56조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount56p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제57조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem57p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제57조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound57p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제57조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount57p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제58조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem58 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제58조. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount58 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제59조. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount59 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제60조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare60 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제61조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem61p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제61조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount61p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.DigitalMedical
