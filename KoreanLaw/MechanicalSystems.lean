import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 기계설비법 -/

namespace KoreanLaw.MechanicalSystems

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«기계설비» : LegalTerm .mechanicalSystems :=
  ⟨"기계설비", "제2조제1호", "“기계설비”란 건축물, 시설물 등(이하 “건축물등”이라 한다)에 설치된 기계ㆍ기구ㆍ배관 및 그 밖에 건축물등의 성능을 유지하기 위한 설비로서 대통령령으로 정하는 설비를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«기계설비산업» : LegalTerm .mechanicalSystems :=
  ⟨"기계설비산업", "제2조제2호", "“기계설비산업”이란 기계설비 관련 연구개발, 계획, 설계, 시공, 감리, 유지관리, 기술진단, 안전관리 등의 경제활동을 하는 산업을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«기계설비사업» : LegalTerm .mechanicalSystems :=
  ⟨"기계설비사업", "제2조제3호", "“기계설비사업”이란 기계설비 관련 활동을 수행하는 사업을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«기계설비사업자» : LegalTerm .mechanicalSystems :=
  ⟨"기계설비사업자", "제2조제4호", "“기계설비사업자”란 기계설비사업을 경영하는 자를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«기계설비기술자» : LegalTerm .mechanicalSystems :=
  ⟨"기계설비기술자", "제2조제5호", "“기계설비기술자”란 「국가기술자격법」, 「건설기술 진흥법」 등 관계 법률에 따라 기계설비 관련 분야의 기술자격을 취득하거나 기계설비에 관한 기술 또는 기능을 인정받은 사람으로서 대통령령으로 정하는 사람을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«기계설비유지관리자» : LegalTerm .mechanicalSystems :=
  ⟨"기계설비유지관리자", "제2조제6호", "“기계설비유지관리자”란 기계설비 유지관리(기계설비의 점검 및 관리를 실시하고 운전ㆍ운용하는 모든 행위를 말한다)를 수행하는 자를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 기계설비 발전 기본계획의 수립. 5년 단위의 수립 및 시행 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp implemented : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp ∧ implemented

/-- 제23조제2항. 등록을 취소하려는 경우 청문을 해야 한다. 해당 처분의 근거와 권한은 별도로 확인한다. -/
abbrev priorHearing (competentAuthority specifiedDispositionIntended hearingHeld : Prop) : Prop :=
  competentAuthority ∧ specifiedDispositionIntended → hearingHeld

/-- 제27조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
제7조제3항, 제9조제3항 및 제20조제3항에 따라 위탁받은 업무에 종사하는 사람. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 기계설비 발전 기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제6조제2항. 실태조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제19조제5항. 기계설비유지관리자 선임 등 중 ‘30일 이내’. -/
abbrev bound19p5 (days : Nat) : Prop :=
  days ≤ 30

/-- 제21조제2항. 기계설비성능점검업의 등록 등 중 ‘30일 이내’. -/
abbrev bound21p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제21조제4항. 기계설비성능점검업의 등록 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조의2제1항. 기계설비성능점검업자의 지위승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem21s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조의2제2항. 기계설비성능점검업자의 지위승계 중 ‘30일 이내’. -/
abbrev bound21s2p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제21조의2제3항. 기계설비성능점검업자의 지위승계 중 ‘10일 이내’. -/
abbrev bound21s2p3 (days : Nat) : Prop :=
  days ≤ 10

/-- 제21조의2제5항. 기계설비성능점검업자의 지위승계 중 ‘6개월 이내’. -/
abbrev bound21s2p5 (months : Nat) : Prop :=
  months ≤ 6

/-- 제22조제1항. 등록의 결격사유 및 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제22조제2항. 등록의 결격사유 및 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제22조제2항. 등록의 결격사유 및 취소 등 중 ‘1년 이내’. -/
abbrev bound22p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제22조제2항제2호. 등록의 결격사유 및 취소 등 중 ‘3회 이상’. -/
abbrev bound22p2i2 (times : Nat) : Prop :=
  times ≥ 3

/-- 제22조제2항제4호. 등록의 결격사유 및 취소 등 중 ‘6개월 이내’. -/
abbrev bound22p2i4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제25조제1항. 수수료 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제28조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem28 (item1 item1s2 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4

/-- 제28조. 벌칙 중 ‘1년 이하’. -/
abbrev bound28 (years : Nat) : Prop :=
  years ≤ 1

/-- 제28조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount28 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제29조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare29 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제30조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제30조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount30p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제30조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제30조제2항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount30p2 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.MechanicalSystems
