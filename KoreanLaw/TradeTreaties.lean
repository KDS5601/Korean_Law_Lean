import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 통상조약의 체결절차 및 이행에 관한 법률 -/

namespace KoreanLaw.TradeTreaties

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«통상조약» : LegalTerm .tradeTreaties :=
  ⟨"통상조약", "제2조제1호", "\"통상조약\"이란 우리나라가 세계무역기구 등 국제기구 또는 경제연합체에 가입하거나 다른 국가 등과 체결하는 다음 각 목의 조약 중 「대한민국헌법」 제60조제1항에 따른 국회동의 대상인 조약을 말한다.\n가. 세계무역기구 등 국제기구 차원에서 체결되어 포괄적인 대외 시장개방을 목적으로 하는 조약\n나. 지역무역협정 또는 자유무역협정 등 지역적 또는 양자 차원에서 체결되어 포괄적인 대외 시장개방을 목적으로 하는 조약\n다. 그 밖에 경제통상 각 분야의 대외 시장개방으로 인하여 국민경제에 중요한 영향을 미치는 조약"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«통상협상» : LegalTerm .tradeTreaties :=
  ⟨"통상협상", "제2조제2호", "\"통상협상\"이란 통상조약의 체결을 위하여 우리나라가 다른 국가 등과 하는 협상을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제10조제1항. 통상협상의 통상조약체결계획 준수. -/
abbrev negotiation (governmentNegotiates conformsToTreatyPlan : Prop) : Prop :=
  governmentNegotiates → conformsToTreatyPlan

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제2항. 정보의 공개 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조제2항. 통상협상의 진행 및 국회의 의견제시 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조제2항. 통상조약의 이행상황 평가 및 보고 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation15p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

end KoreanLaw.TradeTreaties
