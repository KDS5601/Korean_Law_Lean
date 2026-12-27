import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 가정폭력방지 및 피해자보호 등에 관한 법률 -/

namespace KoreanLaw.DomesticViolencePrevention

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«가정폭력» : LegalTerm .domesticViolencePrevention :=
  ⟨"가정폭력", "제2조제1호", "\"가정폭력\"이란 「가정폭력범죄의 처벌 등에 관한 특례법」 제2조제1호의 행위를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«가정폭력행위자» : LegalTerm .domesticViolencePrevention :=
  ⟨"가정폭력행위자", "제2조제2호", "\"가정폭력행위자\"란 「가정폭력범죄의 처벌 등에 관한 특례법」 제2조제4호의 자를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«피해자» : LegalTerm .domesticViolencePrevention :=
  ⟨"피해자", "제2조제3호", "\"피해자\"란 가정폭력으로 인하여 직접적으로 피해를 입은 자를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«아동» : LegalTerm .domesticViolencePrevention :=
  ⟨"아동", "제2조제4호", "\"아동\"이란 18세 미만인 자를 말한다."⟩

/-- 제4조의6제1항. 설치 선언. -/
def «설치».«긴급전화센터» : Institution .domesticViolencePrevention :=
  ⟨"긴급전화센터", "제4조의6제1항", .required, "성평등가족부장관 또는 시ㆍ도지사는 다음 각 호의 업무 등을 수행하기 위하여 긴급전화센터를 설치ㆍ운영하여야 한다. 이 경우 외국어 서비스를 제공하는 긴급전화센터를 따로 설치ㆍ운영할 수 있다.\n1. 피해자의 신고접수 및 상담\n2. 관련 기관ㆍ시설과의 연계\n3. 피해자에 대한 긴급한 구조의 지원\n4. 경찰관서 등으로부터 인도받은 피해자 및 피해자가 동반한 가정구성원(이하 \"피해자등\"이라 한다)의 임시 보호"⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제4호. ‘아동’의 정의 중 ‘18세 미만’. -/
abbrev bound2i4 (age : Nat) : Prop :=
  age < 18

/-- 제4조의2제1항. 가정폭력 실태조사 중 ‘3년마다’. -/
abbrev cycle4s2p1 (years : Nat) : Prop :=
  years = 3

/-- 제4조의3제5항. 가정폭력 예방교육의 실시 중 ‘매년’의 주기. -/
abbrev annual4s3p5 (years : Nat) : Prop :=
  years = 1

/-- 제5조제3항. 상담소의 설치ㆍ운영 중 ‘10일 이내’. -/
abbrev bound5p3 (days : Nat) : Prop :=
  days ≤ 10

/-- 제5조제3항. 상담소의 설치ㆍ운영 중 ‘5일 이내’. -/
abbrev bound5p3n2 (days : Nat) : Prop :=
  days ≤ 5

/-- 제7조의3제1항. 보호시설의 입소대상 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem7s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제7조의4. 보호시설의 퇴소 중 각 호의 결합(어느 하나). -/
abbrev anyItem7s4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제8조제1항제3호. 보호시설의 업무 중 ‘1개월 이내’. -/
abbrev bound8p1i3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제8조의2제1항. 긴급전화센터, 상담소 및 보호시설 종사자의 자격기준 중 각 호의 결합(어느 하나). -/
abbrev anyItem8s2p1 (item1 item3 item4 : Prop) : Prop :=
  item1 ∨ item3 ∨ item4

/-- 제8조의3제3항. 가정폭력 관련 상담원 교육훈련시설 중 ‘10일 이내’. -/
abbrev bound8s3p3 (days : Nat) : Prop :=
  days ≤ 10

/-- 제8조의3제3항. 가정폭력 관련 상담원 교육훈련시설 중 ‘5일 이내’. -/
abbrev bound8s3p3n2 (days : Nat) : Prop :=
  days ≤ 5

/-- 제9조의2. 수사기관의 협조 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation9s2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제12조제1항. 인가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제13조의2제1항. 긴급전화센터 등의 평가 중 ‘3년마다’. -/
abbrev cycle13s2p1 (years : Nat) : Prop :=
  years = 3

/-- 제20조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound20p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제20조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount20p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제20조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p2 (item1 item1s2 item2 item3 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3

/-- 제20조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound20p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제20조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount20p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제21조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare21 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제22조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제22조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount22p2 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.DomesticViolencePrevention
