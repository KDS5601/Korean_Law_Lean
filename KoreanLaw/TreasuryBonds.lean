import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국채법 -/

namespace KoreanLaw.TreasuryBonds

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«국채» : LegalTerm .treasuryBonds :=
  ⟨"국채", "제2조제1호", "\"국채\"란 정부가 이 법과 다른 법률에 따라 공공목적에 필요한 자금의 확보 등을 위하여 발행하는 채권(債券)을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«회계» : LegalTerm .treasuryBonds :=
  ⟨"회계", "제2조제2호", "\"회계\"란 「국가재정법」 제4조에 따른 일반회계와 특별회계를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«다른 기금» : LegalTerm .treasuryBonds :=
  ⟨"다른 기금", "제2조제3호", "\"다른 기금\"이란 「국가재정법」 제5조에 따른 기금을 말한다. 다만, 「공공자금관리기금법」 제2조에 따른 공공자금관리기금은 제외한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제14조. 국채 원리금 청구권의 소멸시효. 1년 이내 주기로 지급되는 이자는 단기시효가 적용된다. -/
abbrev limitation (interest periodicWithinYear : Bool) (years : Nat) : Prop :=
  years = (if interest && periodicWithinYear then 3 else 5)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제1항. 국고채권의 통합발행 중 ‘3년 이내’. -/
abbrev bound7p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제10조제1항. 국채 등록의 정지 중 ‘1개월 이내’. -/
abbrev bound10p1 (months : Nat) : Prop :=
  months ≤ 1

/-- 제14조. 국채의 소멸시효 중 ‘1년 이내’. -/
abbrev bound14 (years : Nat) : Prop :=
  years ≤ 1

end KoreanLaw.TreasuryBonds
