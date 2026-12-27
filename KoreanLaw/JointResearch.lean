import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 협동연구개발촉진법 -/

namespace KoreanLaw.JointResearch

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«협동연구개발» : LegalTerm .jointResearch :=
  ⟨"협동연구개발", "제2조제1호", "“협동연구개발”이라 함은 대학ㆍ기업 또는 연구소가 다른 대학ㆍ기업ㆍ연구소 또는 그에 상응하는 외국의 연구개발관련기관과 동일한 연구개발과제의 수행에 소요되는 연구개발비, 연구개발요원, 연구개발시설ㆍ기자재 및 연구개발정보등을 공동으로 제공하여 추진하는 것을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«대학» : LegalTerm .jointResearch :=
  ⟨"대학", "제2조제2호", "“대학”이라 함은 「고등교육법」 제2조 각 호에 따른 학교, 「한국과학기술원법」에 따른 한국과학기술원, 「광주과학기술원법」에 따른 광주과학기술원, 「대구경북과학기술원법」에 따른 대구경북과학기술원 및 「울산과학기술원법」에 따른 울산과학기술원을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«기업» : LegalTerm .jointResearch :=
  ⟨"기업", "제2조제3호", "“기업”이라 함은 「공공기관의 운영에 관한 법률」에 따른 공공기관(이하 “공공기관”이라 한다) 외의 기업을 말하며, 「기업부설연구소등의 연구개발 지원에 관한 법률」 제7조제1항에 따라 인정받은 기업부설연구소, 「산업기술연구조합 육성법」에 따른 산업기술연구조합 및 과학기술인 협동조합(연구개발에 필요한 인력 등 대통령령으로 정하는 기준에 해당하는 「협동조합 기본법」 제2조제1호에 따른 협동조합을 말한다)을 포함한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«연구소» : LegalTerm .jointResearch :=
  ⟨"연구소", "제2조제4호", "“연구소”라 함은 특정연구기관육성법의 적용을 받는 연구기관(이하 “特定硏究機關”이라 한다), 국ㆍ공립연구기관, 과학기술분야정부출연연구기관등의설립ㆍ운영및육성에관한법률에 의한 한국생산기술연구원 및 공업및에너지기술기반조성에관한법률에 의한 연구소(이하 “생산기술연구원등”이라 한다)와 민법 또는 다른 법률에 의하여 설립된 과학기술분야의 법인인 연구기관을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제1항. 국가ㆍ지방자치단체의 협동연구개발 시책 우선. -/
abbrev cooperation (promotingOrSupportingResearch collaborationPolicyPrioritized adopted implemented
    : Prop) : Prop :=
  promotingOrSupportingResearch → collaborationPolicyPrioritized ∧ adopted ∧ implemented

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제12조제3항. 지원기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제12조제3항. 지원기관의 지정 등 중 ‘6개월 이내’. -/
abbrev bound12p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제16조. 벌칙 중 ‘3년 이하’. -/
abbrev bound16 (years : Nat) : Prop :=
  years ≤ 3

/-- 제16조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount16 (won : Nat) : Prop :=
  won ≤ 30000000

end KoreanLaw.JointResearch
