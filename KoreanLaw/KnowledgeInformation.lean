import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국가지식정보 연계 및 활용 촉진에 관한 법률 -/

namespace KoreanLaw.KnowledgeInformation

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«국가지식정보» : LegalTerm .knowledgeInformation :=
  ⟨"국가지식정보", "제2조제1호", "\"국가지식정보\"란 국가기관, 지방자치단체 및 「지능정보화 기본법」 제2조제16호에 따른 공공기관(이하 \"국가기관등\"이라 한다)이 생산ㆍ보유ㆍ관리하고 있는 과학기술, 교육학술, 문화예술, 사회경제, 행정 등에 관한 정보 중 지식의 활용 및 교육을 목적으로 국가적 이용가치가 있는 디지털화된 정보나 디지털화의 필요성이 인정되는 정보로서 제9조에 따라 국가지식정보위원회의 지정을 받은 정보를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«디지털화» : LegalTerm .knowledgeInformation :=
  ⟨"디지털화", "제2조제2호", "\"디지털화\"란 광(光) 또는 전자적 외의 방식으로 표현된 정보를 그 보존 및 이용의 효용을 높일 수 있도록 전자적인 형태로 변환하는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«통합플랫폼» : LegalTerm .knowledgeInformation :=
  ⟨"통합플랫폼", "제2조제3호", "\"통합플랫폼\"이란 국가지식정보를 통합ㆍ연계하여 국민에게 정보통신망을 통하여 서비스하는 시스템을 말한다."⟩

/-- 제8조제1항. 설치 선언. -/
def «설치».«국가지식정보위원회» : Institution .knowledgeInformation :=
  ⟨"국가지식정보위원회", "제8조제1항", .required, "국가지식정보에 관한 정책을 심의ㆍ조정하기 위하여 과학기술정보통신부장관 소속으로 국가지식정보위원회(이하 \"위원회\"라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제2항. 다른 법률과의 관계 중 다른 법률의 특별 규정이 없는 경우. -/
abbrev application5p2 (withinScope specialRule applies : Prop) : Prop :=
  withinScope ∧ ¬specialRule → applies

/-- 제6조제1항. 기본계획의 수립ㆍ시행 중 ‘3년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 3

/-- 제6조제2항. 기본계획의 수립ㆍ시행 중 각 호의 결합(모두). -/
abbrev allItems6p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제7조. 관계기관의 협조 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation7 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제8조제2항. 국가지식정보위원회 중 ‘20명 이내’. -/
abbrev bound8p2 (people : Nat) : Prop :=
  people ≤ 20

/-- 제14조제2항. 통합플랫폼의 구축ㆍ운영 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation14p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제15조제2항. 현황조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation15p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

end KoreanLaw.KnowledgeInformation
