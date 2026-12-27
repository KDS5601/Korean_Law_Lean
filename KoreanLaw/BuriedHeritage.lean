import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 매장유산 보호 및 조사에 관한 법률 -/

namespace KoreanLaw.BuriedHeritage

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«매장유산» : LegalTerm .buriedHeritage :=
  ⟨"매장유산", "제2조", "이 법에서 “매장유산”이란 다음 각 호의 것을 말한다.\n1. 토지 또는 수중에 매장되거나 분포되어 있는 문화유산\n2. 건조물 등의 부지에 매장되어 있는 문화유산\n3. 지표ㆍ지중ㆍ수중(바다ㆍ호수ㆍ하천을 포함한다) 등에 생성ㆍ퇴적되어 있는 천연동굴ㆍ화석, 그 밖에 대통령령으로 정하는 지질학적인 가치가 큰 것"⟩

/-- 제3조. 정의 선언. -/
def «정의».«수중에 매장되거나 분포되어 있는 문화유산» : LegalTerm .buriedHeritage :=
  ⟨"수중에 매장되거나 분포되어 있는 문화유산", "제3조", "제2조제1호에서 “수중에 매장되거나 분포되어 있는 문화유산”이란 다음 각 호의 어느 하나에 해당하는 것을 말한다.\n1. 「내수면어업법」 제2조제1호에 따른 내수면, 「영해 및 접속수역법」 제1조에 따른 영해와 「배타적 경제수역 및 대륙붕에 관한 법률」 제2조에 따른 배타적 경제수역에 존재하는 문화유산\n2. 공해에 존재하는 대한민국 기원 문화유산"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제12조의2제2항. 허가일부터 1년의 발굴 착수기간 연장 요건과 적용 기한 내 미착수 시 국가유산청장의 허가취소 재량. -/
abbrev excavation (goodReason startedByDeadline mayRevoke : Prop) (extensionMonths : Nat) : Prop :=
  (extensionMonths > 0 → goodReason ∧ extensionMonths ≤ 12) ∧ (¬startedByDeadline → mayRevoke)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조. 수중에 매장되거나 분포되어 있는 문화유산 범위 중 각 호의 결합(어느 하나). -/
abbrev anyItem3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조제2항. 발굴허가의 신청 중 ‘10일 이내’. -/
abbrev bound12p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제12조제2항. 발굴허가의 신청 중 ‘7일 이내’. -/
abbrev bound12p2n2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제12조의2제2항. 매장유산 발굴의 착수ㆍ완료 신고 등 중 ‘1년 이내’. -/
abbrev bound12s2p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제12조의2제3항. 매장유산 발굴의 착수ㆍ완료 신고 등 중 ‘20일 이내’. -/
abbrev bound12s2p3 (days : Nat) : Prop :=
  days ≤ 20

/-- 제13조제3항. 국가에 의한 매장유산 발굴 중 ‘30일 이내’. -/
abbrev bound13p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제14조의2제4항. 중요출토자료의 연구 및 보관 등 중 ‘2인 이상’. -/
abbrev bound14s2p4 (people : Nat) : Prop :=
  people ≥ 2

/-- 제15조제1항. 발굴조사 보고서 중 ‘2년 이내’. -/
abbrev bound15p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제19조제1항. 경찰서장 등에 신고된 국가유산의 처리 방법 중 ‘20일 이내’. -/
abbrev bound19p1 (days : Nat) : Prop :=
  days ≤ 20

/-- 제20조제1항. 발견신고된 국가유산의 소유권 판정 및 국가귀속 중 ‘90일 이내’. -/
abbrev bound20p1 (days : Nat) : Prop :=
  days ≤ 90

/-- 제23조. 국가유산조사로 발견 또는 발굴된 국가유산의 소유권 판정과 국가귀속 중 ‘90일 이내’. -/
abbrev bound23 (days : Nat) : Prop :=
  days ≤ 90

/-- 제24조제1항. 매장유산 조사기관의 등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제25조제1항. 조사기관의 등록취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제25조제1항. 조사기관의 등록취소 등 중 ‘2년 이내’. -/
abbrev bound25p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제31조제1항. 도굴 등의 죄 중 ‘5년 이상 15년 이하’. -/
abbrev bound31p1 (years : Nat) : Prop :=
  years ≥ 5 ∧ years ≤ 15

/-- 제31조제2항. 도굴 등의 죄 중 ‘10년 이하’. -/
abbrev bound31p2 (years : Nat) : Prop :=
  years ≤ 10

/-- 제31조제2항. 도굴 등의 죄 중 ‘1억원 이하’(원 단위). -/
abbrev amount31p2 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제31조제3항. 도굴 등의 죄 중 ‘7년 이하’. -/
abbrev bound31p3 (years : Nat) : Prop :=
  years ≤ 7

/-- 제31조제3항. 도굴 등의 죄 중 ‘7천만원 이하’(원 단위). -/
abbrev amount31p3 (won : Nat) : Prop :=
  won ≤ 70000000

/-- 제31조제6항. 도굴 등의 죄 중 ‘3년 이하’. -/
abbrev bound31p6 (years : Nat) : Prop :=
  years ≤ 3

/-- 제31조제6항. 도굴 등의 죄 중 ‘3천만원 이하’(원 단위). -/
abbrev amount31p6 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제31조제8항. 도굴 등의 죄 중 ‘2년 이하’. -/
abbrev bound31p8 (years : Nat) : Prop :=
  years ≤ 2

/-- 제31조제8항. 도굴 등의 죄 중 ‘2천만원 이하’(원 단위). -/
abbrev amount31p8 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제32조제3항. 가중죄 중 ‘5년 이상’. -/
abbrev bound32p3 (years : Nat) : Prop :=
  years ≥ 5

/-- 제32조제3항. 가중죄 중 ‘5년 이상’. -/
abbrev bound32p3n2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제33조제2항. 미수범 중 ‘2년 이하’. -/
abbrev bound33p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제33조제2항. 미수범 중 ‘2천만원 이하’(원 단위). -/
abbrev amount33p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제34조. 과실범 중 ‘3년 이하’. -/
abbrev bound34 (years : Nat) : Prop :=
  years ≤ 3

/-- 제34조. 과실범 중 ‘3천만원 이하’(원 단위). -/
abbrev amount34 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제35조제1항. 매장유산 조사 방해죄 중 ‘5년 이하’. -/
abbrev bound35p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제35조제1항. 매장유산 조사 방해죄 중 ‘5천만원 이하’(원 단위). -/
abbrev amount35p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제35조제2항. 매장유산 조사 방해죄 중 ‘2년 이하’. -/
abbrev bound35p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제35조제2항. 매장유산 조사 방해죄 중 ‘2천만원 이하’(원 단위). -/
abbrev amount35p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제36조. 행정명령 위반 등의 죄 중 ‘3년 이하’. -/
abbrev bound36 (years : Nat) : Prop :=
  years ≤ 3

/-- 제36조. 행정명령 위반 등의 죄 중 ‘3천만원 이하’(원 단위). -/
abbrev amount36 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제37조. 양벌규정 중 ‘3억원 이하’(원 단위). -/
abbrev amount37 (won : Nat) : Prop :=
  won ≤ 300000000

/-- 제37조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare37 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제38조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p1 (item2 item3 item4 item5 item6 : Prop) : Prop :=
  item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제38조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount38p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.BuriedHeritage
