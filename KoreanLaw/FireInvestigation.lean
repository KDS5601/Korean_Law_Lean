import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 소방의 화재조사에 관한 법률 -/

namespace KoreanLaw.FireInvestigation

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항제1호. 정의 선언. -/
def «정의».«화재» : LegalTerm .fireInvestigation :=
  ⟨"화재", "제2조제1항제1호", "\"화재\"란 사람의 의도에 반하거나 고의 또는 과실에 의하여 발생하는 연소 현상으로서 소화할 필요가 있는 현상 또는 사람의 의도에 반하여 발생하거나 확대된 화학적 폭발현상을 말한다."⟩

/-- 제2조제1항제2호. 정의 선언. -/
def «정의».«화재조사» : LegalTerm .fireInvestigation :=
  ⟨"화재조사", "제2조제1항제2호", "\"화재조사\"란 소방청장, 소방본부장 또는 소방서장이 화재원인, 피해상황, 대응활동 등을 파악하기 위하여 자료의 수집, 관계인등에 대한 질문, 현장 확인, 감식, 감정 및 실험 등을 하는 일련의 행위를 말한다."⟩

/-- 제2조제1항제3호. 정의 선언. -/
def «정의».«화재조사관» : LegalTerm .fireInvestigation :=
  ⟨"화재조사관", "제2조제1항제3호", "\"화재조사관\"이란 화재조사에 전문성을 인정받아 화재조사를 수행하는 소방공무원을 말한다."⟩

/-- 제2조제1항제4호. 정의 선언. -/
def «정의».«관계인등» : LegalTerm .fireInvestigation :=
  ⟨"관계인등", "제2조제1항제4호", "\"관계인등\"이란 화재가 발생한 소방대상물의 소유자ㆍ관리자 또는 점유자(이하 \"관계인\"이라 한다) 및 다음 각 목의 사람을 말한다.\n가. 화재 현장을 발견하고 신고한 사람\n나. 화재 현장을 목격한 사람\n다. 소화활동을 행하거나 인명구조활동(유도대피 포함)에 관계된 사람\n라. 화재를 발생시키거나 화재발생과 관계된 사람"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제8조제3항. 보존ㆍ통제 현장에서 물건의 이동ㆍ변경ㆍ훼손 금지와 허가 및 공익ㆍ긴급 예외. -/
abbrev sceneRestriction (preserved controlled fireApproval policeApproval majorPublicInterest
    emergency : Prop) : Prop :=
  (preserved ∨ controlled) ∧ ¬(fireApproval ∨ policeApproval ∨ majorPublicInterest ∨ emergency)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제17조제3항. 감정기관의 지정ㆍ운영 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제20조제2항. 연구개발사업의 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제21조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem21 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제21조. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount21 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제23조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조제1항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount23p1 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.FireInvestigation
