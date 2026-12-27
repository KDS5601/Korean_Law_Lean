import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국제민사사법공조법 -/

namespace KoreanLaw.CivilAssistance

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«사법공조» : LegalTerm .civilAssistance :=
  ⟨"사법공조", "제2조제1호", "\"사법공조\"라 함은 재판상 서류의 송달 또는 증거조사에 관한 국내절차의 외국에서의 수행 또는 외국절차의 국내에서의 수행을 위하여 행하는 법원 기타 공무소등의 협조를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«외국으로의 촉탁» : LegalTerm .civilAssistance :=
  ⟨"외국으로의 촉탁", "제2조제2호", "\"외국으로의 촉탁\"이라 함은 대한민국 법원이 외국법원 기타 공무소 또는 외국에 주재하는 대한민국의 대사ㆍ공사 또는 영사에 대하여 하는 사법공조촉탁을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«외국으로부터의 촉탁» : LegalTerm .civilAssistance :=
  ⟨"외국으로부터의 촉탁", "제2조제3호", "\"외국으로부터의 촉탁\"이라 함은 외국법원이 대한민국의 법원에 대하여 하는 사법공조촉탁을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조. 조약이나 이에 준하는 국제법규의 다른 절차 규정. -/
abbrev precedence (treatyRule equivalentRule followRule : Prop) : Prop :=
  treatyRule ∨ equivalentRule → followRule

/-- 제4조. 조약이 없는 경우 동일ㆍ유사 사항에 관한 상호 보증. -/
abbrev reciprocity (treaty guaranteeSame guaranteeSimilar applies : Prop) : Prop :=
  ¬treaty ∧ (guaranteeSame ∨ guaranteeSimilar) → applies

/-- 제7조제1항. 촉탁서와 관계서류에 첨부할 번역문 언어. -/
abbrev translation (officialLanguage unknown english : Prop) : Prop :=
  officialLanguage ∨ (unknown ∧ english)

/-- 제8조. 재외 공관의 직접 교부 또는 배달 증명이 가능한 우편 송달. -/
abbrev delivery (direct mail provable : Prop) : Prop :=
  direct ∨ (mail ∧ provable)

/-- 제14조. 관할에 속하지 않는 경우 이송 결정과 법원행정처장 통지. -/
abbrev transfer (jurisdiction transferredByDecision notified : Prop) : Prop :=
  ¬jurisdiction → transferredByDecision ∧ notified

/-- 제15조. 외국법원이 요청한 방식으로 공조하는 요건. -/
abbrev specialMethod (requested contraryToKoreanLaw : Prop) : Prop :=
  requested ∧ ¬contraryToKoreanLaw

end KoreanLaw.CivilAssistance
