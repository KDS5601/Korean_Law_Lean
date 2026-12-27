import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 어장관리법 -/

namespace KoreanLaw.FishingGrounds

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«어장» : LegalTerm .fishingGrounds :=
  ⟨"어장", "제2조제1호", "“어장”이란 「수산업법」 제7조에 따른 면허(이하 “어업면허”라 한다)나 같은 법 제40조제3항에 따른 허가(이하 “어업허가”라 한다)를 받아 어업을 하는 일정한 수면(水面)과「양식산업발전법」 제10조제1호부터 제6호에 따른 면허(이하 “양식업면허”라 한다)를 받아 양식하는 수면을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«어업» : LegalTerm .fishingGrounds :=
  ⟨"어업", "제2조제2호", "“어업”이란 어업면허 또는 어업허가를 받아 수산동식물을 포획ㆍ채취하는 사업을 말한다."⟩

/-- 제2조제2호의2. 정의 선언. -/
def «정의».«양식업» : LegalTerm .fishingGrounds :=
  ⟨"양식업", "제2조제2호의2", "“양식업”이란 「양식산업발전법」 제2조제2호에 따라 수산동식물을 양식하는 사업을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«면허ㆍ허가동시갱신» : LegalTerm .fishingGrounds :=
  ⟨"면허ㆍ허가동시갱신", "제2조제3호", "“면허ㆍ허가동시갱신”이란 행정청이 관할하고 있는 어장관리 해역별로 어장을 정화하거나 정비하기 위하여 그 어장에 관한 종전의 어업면허, 어업허가 또는 양식업면허를 취소하고 동시에 그 취소된 자에게 새로운 어업면허, 어업허가 또는 양식업면허를 하는 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«어장휴식» : LegalTerm .fishingGrounds :=
  ⟨"어장휴식", "제2조제4호", "“어장휴식”이란 환경이 심하게 오염되어 병해(病害)가 자주 생기고 생산성이 떨어진 어장에 대하여 그 어업 또는 양식업을 일정 기간 쉬게 하는 것을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«어장정화ㆍ정비» : LegalTerm .fishingGrounds :=
  ⟨"어장정화ㆍ정비", "제2조제5호", "“어장정화ㆍ정비”란 환경오염으로 인하여 생기는 어장의 피해를 막고 어장을 효율적으로 이용하며 지속가능한 어업과 양식업생산의 기반을 조성하기 위하여 하여야 하는 다음 각 목의 어느 하나에 해당하는 일 또는 그와 유사한 것을 말한다.\n가. 어장의 퇴적물이나 어장에 버려진 폐기물을 수거하거나 처리하는 일\n나. 어장의 바닥을 갈거나 어장의 바닥에 흙이나 모래를 새로 까는 일\n다. 어장에 설치된 시설물을 다시 배치하는 일"⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«어장정화ㆍ정비업» : LegalTerm .fishingGrounds :=
  ⟨"어장정화ㆍ정비업", "제2조제6호", "“어장정화ㆍ정비업”이란 어장을 정화하거나 정비하는 사업을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«어장환경» : LegalTerm .fishingGrounds :=
  ⟨"어장환경", "제2조제7호", "“어장환경”이란 어장에 서식하는 생물체와 이를 둘러싸고 있는 바닷물, 해저지형 등 비생물적 환경 및 어장에서의 인간의 행동양식을 포함하는 것으로서 어장의 자연 및 생태를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조제1항. 어장관리 기본계획. 5년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp

/-- 제22조. 어장정화ㆍ정비업의 등록을 취소하려는 경우 청문을 해야 한다. 해당 처분의 근거와 권한은 별도로 확인한다. -/
abbrev priorHearing (competentAuthority specifiedDispositionIntended hearingHeld : Prop) : Prop :=
  competentAuthority ∧ specifiedDispositionIntended → hearingHeld

/-- 제26조의2. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
제26조제3항에 따라 위탁받은 업무에 종사하는 기관 및 단체의 임직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항. 어장관리 기본계획 중 ‘5년마다’. -/
abbrev cycle3p1 (years : Nat) : Prop :=
  years = 5

/-- 제3조제2항. 어장관리 기본계획 중 각 호의 결합(모두). -/
abbrev allItems3p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제4조제1항. 어장관리 시행계획 중 ‘5년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 5

/-- 제4조제2항. 어장관리 시행계획 중 각 호의 결합(모두). -/
abbrev allItems4p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제5조제1항. 어장관리해역의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제5조제5항. 어장관리해역의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제11조제2항. 어장환경 기준의 설정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조의2제1항. 이행강제금 중 ‘250만원 이하’(원 단위). -/
abbrev amount12s2p1 (won : Nat) : Prop :=
  won ≤ 2500000

/-- 제12조의2제2항. 이행강제금 중 ‘2회 이내’. -/
abbrev bound12s2p2 (times : Nat) : Prop :=
  times ≤ 2

/-- 제14조제1항. 어장정화ㆍ정비실시계획 등 중 ‘매년’의 주기. -/
abbrev annual14p1 (years : Nat) : Prop :=
  years = 1

/-- 제14조제2항. 어장정화ㆍ정비실시계획 등 중 ‘매년’의 주기. -/
abbrev annual14p2 (years : Nat) : Prop :=
  years = 1

/-- 제18조. 등록의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem18 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제19조제2항. 영업의 승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제19조제3항. 영업의 승계 중 ‘1개월 이내’. -/
abbrev bound19p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제20조제1항. 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제20조제1항. 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound20p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제27조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제27조제1항. 벌칙 중 ‘7년 이하’. -/
abbrev bound27p1 (years : Nat) : Prop :=
  years ≤ 7

/-- 제27조제1항. 벌칙 중 ‘7천만원 이하’(원 단위). -/
abbrev amount27p1 (won : Nat) : Prop :=
  won ≤ 70000000

/-- 제27조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound27p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제27조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount27p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제28조. 벌칙 중 ‘2년 이하’. -/
abbrev bound28 (years : Nat) : Prop :=
  years ≤ 2

/-- 제28조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount28 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제29조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem29 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제29조. 벌칙 중 ‘1년 이하’. -/
abbrev bound29 (years : Nat) : Prop :=
  years ≤ 1

/-- 제29조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount29 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제32조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare32 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제33조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제33조제2항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount33p2 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.FishingGrounds
