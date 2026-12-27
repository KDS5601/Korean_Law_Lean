import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국고금 관리법 -/

namespace KoreanLaw.Treasury

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«국고금» : LegalTerm .treasury :=
  ⟨"국고금", "제2조제1호", "“국고금”이란 다음 각 목의 자산을 말한다.\n가. 법령 또는 계약 등에 따라 국가의 세입으로 납입되거나 기금(제3조제1항제2호에 따른 기금을 말한다. 이하 같다)에 납입된 모든 현금 및 현금과 같은 가치를 가지는 것으로서 대통령령으로 정하는 것(이하 “현금등”이라 한다)\n나. 「지방세법」 제68조에 따라 국가가 징수한 지방소비세를 같은 법 제71조에 따라 지방세입으로 납입하기 전까지 일시적으로 보유한 현금등\n다. 제32조에 따라 조달하는 현금등\n라. 제34조에 따라 국고금의 운용 목적으로 취득한 금융자산"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«수입» : LegalTerm .treasury :=
  ⟨"수입", "제2조제2호", "“수입”이란 조세 등 제1호가목에 따른 국고금이 세입으로 납입되거나 기금에 납입되는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«지출» : LegalTerm .treasury :=
  ⟨"지출", "제2조제3호", "“지출”이란 세출예산 및 「국가재정법」에 따른 기금운용계획(이하 “기금운용계획”이라 한다)의 집행에 따라 국고에서 현금등이 지급되는 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«중앙관서의 장» : LegalTerm .treasury :=
  ⟨"중앙관서의 장", "제2조제4호", "“중앙관서의 장”이란 「국가재정법」 제6조에 따른 중앙관서의 장을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제47조제2항. 국세 과세표준의 원 미만 버림. 원 단위 정수부와 백분의 원 단위 나머지. -/
abbrev taxableBase (subWonHundredths wonPart result : Nat) : Prop :=
  subWonHundredths < 100 ∧ result = wonPart

/-- 제11조제6항. 전자송달대행기관의 지정을 취소하려는 경우 청문을 해야 한다. 해당 처분의 근거와 권한은 별도로 확인한다. -/
abbrev priorHearing (competentAuthority specifiedDispositionIntended hearingHeld : Prop) : Prop :=
  competentAuthority ∧ specifiedDispositionIntended → hearingHeld

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제34조제1항. 국고금의 운용 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제34조제8항. 국고금의 운용 중 ‘매년’의 주기. -/
abbrev annual34p8 (years : Nat) : Prop :=
  years = 1

/-- 제47조제1항. 국고금의 끝수 계산 중 ‘10원 미만’(원 단위). -/
abbrev amount47p1 (won : Nat) : Prop :=
  won < 10

/-- 제47조제1항. 국고금의 끝수 계산 중 ‘10원 미만’(원 단위). -/
abbrev amount47p1n2 (won : Nat) : Prop :=
  won < 10

/-- 제47조제2항. 국고금의 끝수 계산 중 ‘1원 미만’(원 단위). -/
abbrev amount47p2 (won : Nat) : Prop :=
  won < 1

end KoreanLaw.Treasury
