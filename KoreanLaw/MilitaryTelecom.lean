import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 군용전기통신법 -/

namespace KoreanLaw.MilitaryTelecom

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«군용전기통신» : LegalTerm .militaryTelecom :=
  ⟨"군용전기통신", "제2조제1호", "“군용전기통신”이란 군사적 목적에 사용하기 위하여 유선, 무선, 광선이나 그 밖의 전자적 방식으로 모든 종류의 부호ㆍ문언ㆍ음향 또는 영상을 송신하거나 수신하는 것을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«군용전기통신설비» : LegalTerm .militaryTelecom :=
  ⟨"군용전기통신설비", "제2조제2호", "“군용전기통신설비”란 군용전기통신(이하 “군용통신”이라 한다)을 하기 위한 기계, 기구, 선로(線路)와 그 밖에 군용통신에 관련된 설비를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제23조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제20조 또는 제21조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제11조제1항. 손실보상 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제12조. 손실보상 청구기간 중 ‘1년 이내’. -/
abbrev bound12 (years : Nat) : Prop :=
  years ≤ 1

/-- 제13조제1항. 보상금액의 결정 통지 및 이의신청 중 ‘3개월 이내’. -/
abbrev bound13p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제16조. 통신방해죄 중 ‘10년 이하’. -/
abbrev bound16 (years : Nat) : Prop :=
  years ≤ 10

/-- 제16조. 통신방해죄 중 ‘5천만원 이하’(원 단위). -/
abbrev amount16 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제17조제1항. 비밀침해죄 중 ‘5년 이하’. -/
abbrev bound17p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제17조제1항. 비밀침해죄 중 ‘3천만원 이하’(원 단위). -/
abbrev amount17p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제17조제2항. 비밀침해죄 중 ‘3년 이하’. -/
abbrev bound17p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제17조제2항. 비밀침해죄 중 ‘2천만원 이하’(원 단위). -/
abbrev amount17p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제18조. 전보의 개봉ㆍ훼손ㆍ은닉ㆍ방기죄 중 ‘3년 이하’. -/
abbrev bound18 (years : Nat) : Prop :=
  years ≤ 3

/-- 제18조. 전보의 개봉ㆍ훼손ㆍ은닉ㆍ방기죄 중 ‘2천만원 이하’(원 단위). -/
abbrev amount18 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제19조. 통신역무의 제공거부 및 허위통신죄 중 ‘3년 이하’. -/
abbrev bound19 (years : Nat) : Prop :=
  years ≤ 3

/-- 제19조. 통신역무의 제공거부 및 허위통신죄 중 ‘2천만원 이하’(원 단위). -/
abbrev amount19 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제20조. 통신선로의 설치, 보수 및 측량 방해죄 중 ‘3년 이하’. -/
abbrev bound20 (years : Nat) : Prop :=
  years ≤ 3

/-- 제20조. 통신선로의 설치, 보수 및 측량 방해죄 중 ‘2천만원 이하’(원 단위). -/
abbrev amount20 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제21조. 그 밖의 죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem21 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조. 그 밖의 죄 중 ‘300만원 이하’(원 단위). -/
abbrev amount21 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제23조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare23 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

end KoreanLaw.MilitaryTelecom
