import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 노후준비 지원법 -/

namespace KoreanLaw.RetirementPlanning

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«노후준비» : LegalTerm .retirementPlanning :=
  ⟨"노후준비", "제2조제1호", "“노후준비”란 노년기에 발생할 수 있는 빈곤ㆍ질병ㆍ무위ㆍ고독 등에 대하여 사전에 대처하는 것을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«노후준비서비스» : LegalTerm .retirementPlanning :=
  ⟨"노후준비서비스", "제2조제2호", "“노후준비서비스”란 개인이 신체적ㆍ정신적ㆍ사회적ㆍ경제적인 영역 등 모든 영역에서 적절한 노후준비를 할 수 있도록 재무ㆍ건강ㆍ여가ㆍ대인관계 등 분야별로 노후준비 진단, 상담, 교육, 관계기관 연계 및 사후관리 등을 제공하는 것을 말한다."⟩

/-- 제9조의2제2항. 설치 선언. -/
def «설치».«광역노후준비협의체» : Institution .retirementPlanning :=
  ⟨"광역노후준비협의체", "제9조의2제2항", .optional, "시ㆍ도지사는 노후준비서비스 지원을 위한 관련 기관 간의 협력을 위하여 광역노후준비협의체를 구성ㆍ운영할 수 있다."⟩

/-- 제10조제2항. 설치 선언. -/
def «설치».«지역노후준비협의체» : Institution .retirementPlanning :=
  ⟨"지역노후준비협의체", "제10조제2항", .optional, "시장ㆍ군수ㆍ구청장은 노후준비서비스 지원을 위한 관련 기관 간의 협력을 위하여 지역노후준비협의체를 구성ㆍ운영할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제20조제4항. 취소일부터 광역ㆍ지역센터 지정 금지. -/
abbrev barred (designationRevoked withinTwoYears regionalCenter localCenter : Prop) : Prop :=
  designationRevoked ∧ withinTwoYears → ¬regionalCenter ∧ ¬localCenter

/-- 제12조제2항. 결격사유. 해당 자료요청을 받은 자의 이행 의무와 특별한 사유의 예외. -/
abbrev responseRequired (withinScope requestReceived validExcuse complied : Prop) : Prop :=
  withinScope ∧ requestReceived ∧ ¬validExcuse → complied

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 노후준비 지원 계획의 수립 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제1항. 노후준비 지원 계획의 수립 중 ‘5년마다’. -/
abbrev cycle5p1n2 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 노후준비 지원 계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제5조제4항. 노후준비 지원 계획의 수립 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제9조제2항. 중앙노후준비지원센터 중 ‘매년’의 주기. -/
abbrev annual9p2 (years : Nat) : Prop :=
  years = 1

/-- 제12조제1항. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제12조제2항. 결격사유 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation12p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제13조. 금지행위 중 각 호의 결합(어느 하나). -/
abbrev anyItem13 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제15조제2항. 노후준비 종합정보시스템 구축ㆍ운영 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation15p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제19조. 시정명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem19 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제20조제1항. 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제20조제1항. 지정취소 등 중 ‘6개월 이내’. -/
abbrev bound20p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제20조제1항제2호. 지정취소 등 중 ‘1개월 이상’. -/
abbrev bound20p1i2 (months : Nat) : Prop :=
  months ≥ 1

/-- 제20조제4항. 지정취소 등 중 ‘2년 이내’. -/
abbrev bound20p4 (years : Nat) : Prop :=
  years ≤ 2

/-- 제22조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem22 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제22조. 벌칙 중 ‘5년 이하’. -/
abbrev bound22 (years : Nat) : Prop :=
  years ≤ 5

/-- 제22조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount22 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제23조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount23p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.RetirementPlanning
