import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 해양재난구조대의 설치 및 운영에 관한 법률 -/

namespace KoreanLaw.MarineRescue

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«해수면» : LegalTerm .marineRescue :=
  ⟨"해수면", "제2조제1호", "“해수면”이란 「수상레저안전법」 제2조제7호에 따른 바다의 수류나 수면을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«수난구호» : LegalTerm .marineRescue :=
  ⟨"수난구호", "제2조제2호", "“수난구호”란 「수상에서의 수색ㆍ구조 등에 관한 법률」 제2조제4호에 따른 수난구호를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«조난사고» : LegalTerm .marineRescue :=
  ⟨"조난사고", "제2조제3호", "“조난사고”란 「수상에서의 수색ㆍ구조 등에 관한 법률」 제2조제5호에 따른 조난사고를 말한다."⟩

/-- 제3조제1항. 설치 선언. -/
def «설치».«해양재난구조대» : Institution .marineRescue :=
  ⟨"해양재난구조대", "제3조제1항", .optional, "해양경찰청장은 해수면에서 해양경찰의 수난구호 및 조난사고의 대응과 예방 활동에 관한 업무를 지원하기 위하여 해양재난구조대를 설치할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 해양재난구조대의 날. -/
abbrev rescueDay (month day : Nat) : Prop :=
  month = 12 ∧ day = 23

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조. 다른 법률과의 관계 중 다른 법률의 특별 규정이 없는 경우. -/
abbrev application4 (withinScope specialRule applies : Prop) : Prop :=
  withinScope ∧ ¬specialRule → applies

/-- 제5조제1항. 해양재난구조대의 날 제정과 운영 중 ‘매년’의 주기. -/
abbrev annual5p1 (years : Nat) : Prop :=
  years = 1

/-- 제6조제1항. 해양재난구조대원의 위촉 및 해촉 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제6조제2항. 해양재난구조대원의 위촉 및 해촉 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제11조. 행위의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem11 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

end KoreanLaw.MarineRescue
