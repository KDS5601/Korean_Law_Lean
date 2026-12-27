import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 증권거래세법 -/

namespace KoreanLaw.SecuritiesTax

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제1조의2제1항. 정의 선언. -/
def «정의».«주권» : LegalTerm .securitiesTax :=
  ⟨"주권", "제1조의2제1항", "이 법에서 “주권”이란 다음 각 호의 어느 하나에 해당하는 것을 말한다.\n1. 「상법」 또는 특별한 법률에 따라 설립된 법인의 주권\n2. 외국법인이 발행한 주권으로서 「자본시장과 금융투자업에 관한 법률」 제8조의2제4항제1호에 따른 증권시장(이하 “증권시장”이라 한다)에 상장된 것"⟩

/-- 제1조의2제2항. 정의 선언. -/
def «정의».«지분» : LegalTerm .securitiesTax :=
  ⟨"지분", "제1조의2제2항", "이 법에서 “지분”이란 「상법」에 따라 설립된 합명회사ㆍ합자회사ㆍ유한책임회사 및 유한회사의 사원 지분을 말한다."⟩

/-- 제1조의2제3항. 정의 선언. -/
def «정의».«양도» : LegalTerm .securitiesTax :=
  ⟨"양도", "제1조의2제3항", "이 법에서 “양도”(讓渡)란 계약상 또는 법률상의 원인에 의하여 유상(有償)으로 소유권이 이전되는 것을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제8조제1항. 제2항에 따른 종목별 인하 전 기본세율과 2021·2022년 한시세율을 만분율로 표시. -/
abbrev basicRate (year perTenThousand : Nat) : Prop :=
  (2021 ≤ year ∧ year ≤ 2022 → perTenThousand = 43) ∧ (¬(2021 ≤ year ∧ year ≤ 2022) →
    perTenThousand = 35)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제1조의2제1항. 정의 중 각 호의 결합(어느 하나). -/
abbrev anyItem1s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제3조. 납세의무자 중 각 호의 결합(어느 하나). -/
abbrev anyItem3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제6조. 비과세양도 중 각 호의 결합(어느 하나). -/
abbrev anyItem6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조의2. 증권계좌 간 이체내용 등 제출 중 ‘2개월 이내’. -/
abbrev bound9s2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제10조제1항제2호. 신고ㆍ납부 및 환급 중 ‘2개월 이내’. -/
abbrev bound10p1i2 (months : Nat) : Prop :=
  months ≤ 2

end KoreanLaw.SecuritiesTax
