import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 선박 및 해상구조물에 대한 위해행위의 처벌 등에 관한 법률 -/

namespace KoreanLaw.MaritimeCrimes

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«선박» : LegalTerm .maritimeCrimes :=
  ⟨"선박", "제2조제1호", "“선박”이란 기선(機船), 범선(帆船), 부선(艀船) 및 잠수선(潛水船) 등 해저(海底)에 항상 고착되어 있지 아니한 모든 형태의 배를 말한다. 다만, 군함, 국가가 소유하거나 운영하는 해군보조함 및 세관ㆍ경찰용 선박은 제외한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«운항» : LegalTerm .maritimeCrimes :=
  ⟨"운항", "제2조제2호", "“운항”이란 항해, 정박(碇泊), 계류(繫留), 대기(待機) 등 해양에서의 선박의 모든 사용 상태를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«대한민국 선박» : LegalTerm .maritimeCrimes :=
  ⟨"대한민국 선박", "제2조제3호", "“대한민국 선박”이란 「선박법」 및 「어선법」 등 관계 법령에 따라 대한민국에 등록된 선박을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«외국선박» : LegalTerm .maritimeCrimes :=
  ⟨"외국선박", "제2조제4호", "“외국선박”이란 외국에 등록된 선박을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«해상구조물» : LegalTerm .maritimeCrimes :=
  ⟨"해상구조물", "제2조제5호", "“해상구조물”이란 자원의 탐사ㆍ개발, 해양과학조사, 그 밖의 경제적 목적 등을 위하여 「해양법에 관한 국제연합 협약」에 따른 대륙붕에 항상 고착된 인공섬, 시설 또는 구조물을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«외국인» : LegalTerm .maritimeCrimes :=
  ⟨"외국인", "제2조제6호", "“외국인”이란 대한민국의 국적을 가지지 아니한 사람을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제10조. 허위정보 전달로 인한 안전운항 위험의 선택형 상한. -/
abbrev misinformation (falseInformationEndangersNavigation prison fine : Prop) (years won : Nat) :
    Prop :=
  falseInformationEndangersNavigation → (prison ∧ years ≤ 7) ∨ (fine ∧ won ≤ 50000000)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조. 외국인에 대한 적용 범위 중 각 호의 결합(어느 하나). -/
abbrev anyItem3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제5조제1항. 폭행ㆍ협박ㆍ상해ㆍ살인죄 중 ‘7년 이상’. -/
abbrev bound5p1 (years : Nat) : Prop :=
  years ≥ 7

/-- 제5조제2항. 폭행ㆍ협박ㆍ상해ㆍ살인죄 중 ‘3년 이상’. -/
abbrev bound5p2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제5조제3항. 폭행ㆍ협박ㆍ상해ㆍ살인죄 중 ‘10년 이하’. -/
abbrev bound5p3 (years : Nat) : Prop :=
  years ≤ 10

/-- 제6조제1항. 선박 납치죄 중 ‘5년 이상’. -/
abbrev bound6p1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제6조제2항. 선박 납치죄 중 ‘5년 이하’. -/
abbrev bound6p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제7조. 선박 등의 손괴죄 중 ‘3년 이상’. -/
abbrev bound7 (years : Nat) : Prop :=
  years ≥ 3

/-- 제8조. 선박 운항 관련 기기ㆍ시설의 손괴죄 등 중 ‘10년 이하’. -/
abbrev bound8 (years : Nat) : Prop :=
  years ≤ 10

/-- 제9조. 위험 물건 설치ㆍ탑재죄 중 ‘7년 이하’. -/
abbrev bound9 (years : Nat) : Prop :=
  years ≤ 7

/-- 제10조. 거짓 정보 전달죄 중 ‘7년 이하’. -/
abbrev bound10 (years : Nat) : Prop :=
  years ≤ 7

/-- 제10조. 거짓 정보 전달죄 중 ‘5천만원 이하’(원 단위). -/
abbrev amount10 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제12조제1항. 선박 납치 등 살인ㆍ치사죄, 상해ㆍ치상죄 중 ‘10년 이상’. -/
abbrev bound12p1 (years : Nat) : Prop :=
  years ≥ 10

/-- 제12조제1항. 선박 납치 등 살인ㆍ치사죄, 상해ㆍ치상죄 중 ‘7년 이상’. -/
abbrev bound12p1n2 (years : Nat) : Prop :=
  years ≥ 7

/-- 제12조제2항. 선박 납치 등 살인ㆍ치사죄, 상해ㆍ치상죄 중 ‘7년 이상’. -/
abbrev bound12p2 (years : Nat) : Prop :=
  years ≥ 7

/-- 제12조제2항. 선박 납치 등 살인ㆍ치사죄, 상해ㆍ치상죄 중 ‘5년 이상’. -/
abbrev bound12p2n2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제12조제3항. 선박 납치 등 살인ㆍ치사죄, 상해ㆍ치상죄 중 ‘5년 이상’. -/
abbrev bound12p3 (years : Nat) : Prop :=
  years ≥ 5

/-- 제12조제3항. 선박 납치 등 살인ㆍ치사죄, 상해ㆍ치상죄 중 ‘3년 이상’. -/
abbrev bound12p3n2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제13조. 협박죄 중 ‘5년 이하’. -/
abbrev bound13 (years : Nat) : Prop :=
  years ≤ 5

/-- 제13조. 협박죄 중 ‘3천만원 이하’(원 단위). -/
abbrev amount13 (won : Nat) : Prop :=
  won ≤ 30000000

end KoreanLaw.MaritimeCrimes
