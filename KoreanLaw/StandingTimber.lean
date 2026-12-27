import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 입목에 관한 법률 -/

namespace KoreanLaw.StandingTimber

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항제1호. 정의 선언. -/
def «정의».«입목» : LegalTerm .standingTimber :=
  ⟨"입목", "제2조제1항제1호", "“입목”이란 토지에 부착된 수목의 집단으로서 그 소유자가 이 법에 따라 소유권보존의 등기를 받은 것을 말한다."⟩

/-- 제2조제1항제2호. 정의 선언. -/
def «정의».«입목등기부» : LegalTerm .standingTimber :=
  ⟨"입목등기부", "제2조제1항제2호", "“입목등기부”란 전산정보처리조직에 의하여 입력ㆍ처리된 입목에 관한 등기정보자료를 대법원규칙으로 정하는 바에 따라 편성한 것을 말한다."⟩

/-- 제2조제1항제3호. 정의 선언. -/
def «정의».«입목등기기록» : LegalTerm .standingTimber :=
  ⟨"입목등기기록", "제2조제1항제3호", "“입목등기기록”이란 1개의 입목에 관한 등기정보자료를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제9조제3항. 등록 말소 시 취지 기재와 용지 폐쇄 및 폐쇄일부터의 보존기간. -/
abbrev afterRemoval (recorded closed : Prop) (years : Nat) : Prop :=
  recorded ∧ closed ∧ years = 10

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제16조제1항. 소유권보존등기의 신청인 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

end KoreanLaw.StandingTimber
