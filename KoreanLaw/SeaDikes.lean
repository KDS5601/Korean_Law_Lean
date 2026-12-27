import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 방조제 관리법 -/

namespace KoreanLaw.SeaDikes

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«방조제» : LegalTerm .seaDikes :=
  ⟨"방조제", "제2조제1호", "“방조제”란 농업을 목적으로 해안에 설치된 제방(堤防)을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«관리방조제» : LegalTerm .seaDikes :=
  ⟨"관리방조제", "제2조제2호", "“관리방조제”란 국가 또는 지방자치단체에서 관리하는 방조제를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«방조제의 부속물» : LegalTerm .seaDikes :=
  ⟨"방조제의 부속물", "제2조제3호", "“방조제의 부속물”이란 방조제에 부속된 조유지(潮遊地: 방조제 안쪽의 유수나 방조제 바깥쪽에서 유입된 바닷물을 임시 저장하는 곳), 수위표, 수제공(水制工)과 그 밖의 인공구조물을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«포용조수량» : LegalTerm .seaDikes :=
  ⟨"포용조수량", "제2조제4호", "“포용조수량”이란 최고 만조(滿潮) 시에 간척지에 유입될 조수(潮水)의 양을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제11조제1항. 제10조 행위로 발생한 손실 보상. -/
abbrev compensation (lossFromArticleTen ministerCompensates localHeadCompensates justAmount : Prop)
    : Prop :=
  lossFromArticleTen → (ministerCompensates ∨ localHeadCompensates) ∧ justAmount

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항. 국가 관리방조제의 결정 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

end KoreanLaw.SeaDikes
