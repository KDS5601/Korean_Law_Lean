import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 장애인고용촉진 및 직업재활법 -/

namespace KoreanLaw.DisabilityEmployment

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«장애인» : LegalTerm .disabilityEmployment :=
  ⟨"장애인", "제2조제1호", "“장애인”이란 신체 또는 정신상의 장애로 장기간에 걸쳐 직업생활에 상당한 제약을 받는 사람으로서 대통령령으로 정하는 기준에 해당하는 사람을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«중증장애인» : LegalTerm .disabilityEmployment :=
  ⟨"중증장애인", "제2조제2호", "“중증장애인”이란 장애인 중 근로 능력이 현저하게 상실된 사람으로서 대통령령으로 정하는 기준에 해당하는 사람을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«고용촉진 및 직업재활» : LegalTerm .disabilityEmployment :=
  ⟨"고용촉진 및 직업재활", "제2조제3호", "“고용촉진 및 직업재활”이란 장애인의 직업지도, 직업적응훈련, 직업능력개발훈련, 취업알선, 취업, 취업 후 적응지도 등에 대하여 이 법에서 정하는 조치를 강구하여 장애인이 직업생활을 통하여 자립할 수 있도록 하는 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«사업주» : LegalTerm .disabilityEmployment :=
  ⟨"사업주", "제2조제4호", "“사업주”란 근로자를 사용하여 사업을 행하거나 하려는 자를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«근로자» : LegalTerm .disabilityEmployment :=
  ⟨"근로자", "제2조제5호", "“근로자”란 「근로기준법」 제2조제1항제1호에 따른 근로자를 말한다. 다만, 소정근로시간이 대통령령으로 정하는 시간 미만인 사람(중증장애인은 제외한다)은 제외한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«직업능력개발훈련» : LegalTerm .disabilityEmployment :=
  ⟨"직업능력개발훈련", "제2조제6호", "“직업능력개발훈련”이란 「국민 평생 직업능력 개발법」 제2조제1호에 따른 훈련을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«직업능력개발훈련시설» : LegalTerm .disabilityEmployment :=
  ⟨"직업능력개발훈련시설", "제2조제7호", "“직업능력개발훈련시설”이란 「국민 평생 직업능력 개발법」 제2조제3호에 따른 직업능력개발훈련시설을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«장애인 표준사업장» : LegalTerm .disabilityEmployment :=
  ⟨"장애인 표준사업장", "제2조제8호", "“장애인 표준사업장”이란 장애인 고용 인원ㆍ고용비율 및 시설ㆍ임금에 관하여 고용노동부령으로 정하는 기준에 해당하는 사업장(「장애인복지법」 제58조제1항제3호에 따른 장애인 직업재활시설은 제외한다)을 말한다."⟩

/-- 제43조제1항. 설치 선언. -/
def «설치».«한국장애인고용공단» : Institution .disabilityEmployment :=
  ⟨"한국장애인고용공단", "제43조제1항", .required, "장애인이 직업생활을 통하여 자립할 수 있도록 지원하고, 사업주의 장애인 고용을 전문적으로 지원하기 위하여 한국장애인고용공단(이하 “공단”이라 한다)을 설립한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제31조제3항. 부정수급 또는 시도에 대한 1년간 지급 제한. 수령일부터 3년 경과 시 제외. -/
abbrev oneYearBar (fraudulentReceipt attempt threeYearsSinceReceipt : Prop) : Prop :=
  (fraudulentReceipt ∨ attempt) ∧ ¬threeYearsSinceReceipt

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 국고의 부담 중 ‘매년’의 주기. -/
abbrev annual4p1 (years : Nat) : Prop :=
  years = 1

/-- 제4조제2항. 국고의 부담 중 ‘매년’의 주기. -/
abbrev annual4p2 (years : Nat) : Prop :=
  years = 1

/-- 제5조의2제6항. 직장 내 장애인 인식개선 교육 중 ‘50명 이상’. -/
abbrev bound5s2p6 (people : Nat) : Prop :=
  people ≥ 50

/-- 제5조의3제3항. 장애인 인식개선 교육의 위탁 등 중 ‘1명 이상’. -/
abbrev bound5s3p3 (people : Nat) : Prop :=
  people ≥ 1

/-- 제5조의3제4항. 장애인 인식개선 교육의 위탁 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem5s3p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제5조의3제4항제2호. 장애인 인식개선 교육의 위탁 등 중 ‘6개월 이상’. -/
abbrev bound5s3p4i2 (months : Nat) : Prop :=
  months ≥ 6

/-- 제7조제1항. 장애인 고용촉진 및 직업재활 기본계획 등 중 ‘5년마다’. -/
abbrev cycle7p1 (years : Nat) : Prop :=
  years = 5

/-- 제7조제2항. 장애인 고용촉진 및 직업재활 기본계획 등 중 각 호의 결합(모두). -/
abbrev allItems7p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제9조제2항. 장애인 직업재활 실시 기관 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제22조의2. 지주회사 등의 행위제한 등에 대한 특례 중 각 호의 결합(모두). -/
abbrev allItems22s2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제22조의2제3호. 지주회사 등의 행위제한 등에 대한 특례 중 ‘100분의 50 이상’. -/
abbrev ratio22s2i3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제22조의5제2항. 장애인 표준사업장의 인증 및 인증취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem22s5p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조제1항. 부당 융자 또는 지원금 등의 징수 및 지급제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제23조제1항. 부당 융자 또는 지원금 등의 징수 및 지급제한 등 중 ‘5배 이하’. -/
abbrev bound23p1 (multiple : Nat) : Prop :=
  multiple ≤ 5

/-- 제23조제1항제3호. 부당 융자 또는 지원금 등의 징수 및 지급제한 등 중 ‘2회 이상’. -/
abbrev bound23p1i3 (times : Nat) : Prop :=
  times ≥ 2

/-- 제23조제2항. 부당 융자 또는 지원금 등의 징수 및 지급제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제26조제1항. 장애인 실태조사 중 ‘1회 이상’. -/
abbrev bound26p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제26조제1항. 장애인 실태조사 중 ‘매년’의 주기. -/
abbrev annual26p1 (years : Nat) : Prop :=
  years = 1

/-- 제27조제6항. 국가와 지방자치단체의 장애인 고용 의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조제1항. 사업주의 장애인 고용 의무 중 ‘50명 이상’. -/
abbrev bound28p1 (people : Nat) : Prop :=
  people ≥ 50

/-- 제28조제3항. 사업주의 장애인 고용 의무 중 ‘5년마다’. -/
abbrev cycle28p3 (years : Nat) : Prop :=
  years = 5

/-- 제31조제1항. 부당이득금의 징수 및 지급 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조제2항. 부당이득금의 징수 및 지급 제한 중 ‘3개월 이내’. -/
abbrev bound31p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제32조의2제1항. 국가와 지방자치단체 등의 장애인 고용부담금의 납부 등 중 ‘매년’의 주기. -/
abbrev annual32s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제33조제1항. 사업주의 부담금 납부 등 중 ‘100명 미만’. -/
abbrev bound33p1 (people : Nat) : Prop :=
  people < 100

/-- 제33조제1항. 사업주의 부담금 납부 등 중 ‘매년’의 주기. -/
abbrev annual33p1 (years : Nat) : Prop :=
  years = 1

/-- 제33조제3항. 사업주의 부담금 납부 등 중 ‘1명 이상’. -/
abbrev bound33p3 (people : Nat) : Prop :=
  people ≥ 1

/-- 제33조제3항. 사업주의 부담금 납부 등 중 ‘100분의 60 이상’. -/
abbrev ratio33p3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 60 * base

/-- 제33조제3항. 사업주의 부담금 납부 등 중 ‘2분의 1 이내’. -/
abbrev ratio33p3n2 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≤ 1 * base

/-- 제33조제7항. 사업주의 부담금 납부 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p7 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제33조제10항. 사업주의 부담금 납부 등 중 ‘100분의 5 이내’. -/
abbrev ratio33p10 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 5 * base

/-- 제36조의2제1항. 부담금 징수에 대한 이의신청 중 ‘30일 이내’. -/
abbrev bound36s2p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제37조제2항. 독촉 및 체납처분 중 ‘10일 이상’. -/
abbrev bound37p2 (days : Nat) : Prop :=
  days ≥ 10

/-- 제41조제1항. 시효의 중단 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제41조제2항. 시효의 중단 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제42조. 결손처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem42 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제48조제1항. 임원의 임면 중 ‘10명 이상 15명 이하’. -/
abbrev bound48p1 (people : Nat) : Prop :=
  people ≥ 10 ∧ people ≤ 15

/-- 제48조제3항. 임원의 임면 중 ‘3분의 1 이상’. -/
abbrev ratio48p3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제51조. 임원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem51 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제53조제4항. 이사회 중 ‘3분의 1 이상’. -/
abbrev ratio53p4 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제60조제2항. 예산의 편성 등 중 ‘2개월 이내’. -/
abbrev bound60p2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제61조. 결산서의 제출 중 ‘2개월 이내’. -/
abbrev bound61 (months : Nat) : Prop :=
  months ≤ 2

/-- 제72조제3항. 기금의 운용ㆍ관리 중 각 호의 결합(어느 하나). -/
abbrev anyItem72p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제79조제1항. 국가와 지방자치단체의 의무고용률 등에 대한 특례 중 ‘50명 이상’. -/
abbrev bound79p1 (people : Nat) : Prop :=
  people ≥ 50

/-- 제79조제3항. 국가와 지방자치단체의 의무고용률 등에 대한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem79p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제81조제4항. 자료 제공의 요청 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation81p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제84조. 벌칙 중 ‘5년 이하’. -/
abbrev bound84 (years : Nat) : Prop :=
  years ≤ 5

/-- 제84조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount84 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제84조의2. 벌칙 중 ‘2년 이하’. -/
abbrev bound84s2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제84조의2. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount84s2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제85조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare85 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제86조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem86p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제86조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount86p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제86조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem86p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제86조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount86p2 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제86조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem86p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제86조제3항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount86p3 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제86조제4항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem86p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제86조제4항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount86p4 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.DisabilityEmployment
