import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 남북협력기금법 -/

namespace KoreanLaw.InterKoreanFund

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«교역» : LegalTerm .interKoreanFund :=
  ⟨"교역", "제2조제1호", "“교역” 및 “협력사업”이란 「남북교류협력에 관한 법률」 제2조제2호 및 제4호에 규정된 교역 및 협력사업을 말한다."⟩

/-- 제2조제1호. 정의 선언. -/
def «정의».«협력사업» : LegalTerm .interKoreanFund :=
  ⟨"협력사업", "제2조제1호", "“교역” 및 “협력사업”이란 「남북교류협력에 관한 법률」 제2조제2호 및 제4호에 규정된 교역 및 협력사업을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«금융기관» : LegalTerm .interKoreanFund :=
  ⟨"금융기관", "제2조제2호", "“금융기관”이란 「은행법」과 그 밖의 법률에 따른 은행을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제13조제1항. 결산 이익금이 생긴 경우 전액 적립. -/
abbrev profit (profitWon reserveWon : Nat) : Prop :=
  reserveWon = profitWon

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제8조. 기금의 용도 중 각 호의 결합(어느 하나). -/
abbrev anyItem8 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

end KoreanLaw.InterKoreanFund
