import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 어음법 -/

namespace KoreanLaw.BillsOfExchange

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제36조제4항. 정의 선언. -/
def «정의».«8일» : LegalTerm .billsOfExchange :=
  ⟨"8일", "제36조제4항", "“8일” 또는 “15일”이란 1주 또는 2주가 아닌 만 8일 또는 만 15일을 말한다."⟩

/-- 제36조제4항. 정의 선언. -/
def «정의».«15일» : LegalTerm .billsOfExchange :=
  ⟨"15일", "제36조제4항", "“8일” 또는 “15일”이란 1주 또는 2주가 아닌 만 8일 또는 만 15일을 말한다."⟩

/-- 제36조제5항. 정의 선언. -/
def «정의».«반월» : LegalTerm .billsOfExchange :=
  ⟨"반월", "제36조제5항", "“반월”(半月)이란 만 15일을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제23조제1항. 일람 후 정기출급 환어음의 발행일부터 인수 제시기간 원칙. -/
abbrev acceptance (afterSight presented : Prop) (monthsFromIssue : Nat) : Prop :=
  afterSight → presented ∧ monthsFromIssue ≤ 12

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조. 어음채무의 독립성 중 각 호의 결합(어느 하나). -/
abbrev anyItem7 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제18조제1항. 추심위임배서 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제19조제1항. 입질배서 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제33조제1항. 만기의 종류 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제43조. 상환청구의 실질적 요건 중 각 호의 결합(어느 하나). -/
abbrev anyItem43 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제45조제1항. 인수거절 및 지급거절의 통지 중 각 호의 결합(어느 하나). -/
abbrev anyItem45p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제46조제1항. 거절증서 작성 면제 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제68조제3항. 등본 보유자의 권리 중 각 호의 결합(어느 하나). -/
abbrev anyItem68p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

end KoreanLaw.BillsOfExchange
