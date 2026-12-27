import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국가연구개발사업 등의 성과평가 및 성과관리에 관한 법률 -/

namespace KoreanLaw.ResearchEvaluation

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«연구개발사업» : LegalTerm .researchEvaluation :=
  ⟨"연구개발사업", "제2조제1호", "“연구개발사업”이란 중앙행정기관이 법령에 근거하여 연구개발을 위하여 예산 또는 기금으로 지원하는 사업으로서 「과학기술기본법」 제11조에 따른 국가연구개발사업을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«연구개발과제» : LegalTerm .researchEvaluation :=
  ⟨"연구개발과제", "제2조제2호", "“연구개발과제”란 연구개발사업을 추진하기 위하여 소관 중앙행정기관의 장이 선정한 과제를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«연구기관» : LegalTerm .researchEvaluation :=
  ⟨"연구기관", "제2조제3호", "“연구기관”이란 「과학기술기본법」 제32조제3항의 적용대상인 정부출연연구기관등과 「과학기술분야 정부출연연구기관 등의 설립ㆍ운영 및 육성에 관한 법률」 제8조에 따라 설립된 연구기관을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«연구성과» : LegalTerm .researchEvaluation :=
  ⟨"연구성과", "제2조제4호", "“연구성과”란 연구개발사업을 통하여 창출되는 특허ㆍ논문ㆍ표준 등 과학기술적 성과와 그 밖의 유ㆍ무형의 경제ㆍ사회ㆍ문화적 성과를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«성과평가» : LegalTerm .researchEvaluation :=
  ⟨"성과평가", "제2조제5호", "“성과평가”란 연구개발 활동에 대하여 성과목표 및 성과지표를 포함한 추진 계획을 사전에 제시하고 이를 토대로 성과 달성 여부를 중심으로 평가하는 활동을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«성과목표» : LegalTerm .researchEvaluation :=
  ⟨"성과목표", "제2조제6호", "“성과목표”란 연구개발을 통하여 달성하고자 하는 구체적인 목표를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«성과지표» : LegalTerm .researchEvaluation :=
  ⟨"성과지표", "제2조제7호", "“성과지표”란 성과목표의 달성도를 객관적으로 측정할 수 있는 지표를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«자체평가» : LegalTerm .researchEvaluation :=
  ⟨"자체평가", "제2조제8호", "“자체평가”란 중앙행정기관 또는 「과학기술분야 정부출연연구기관 등의 설립ㆍ운영 및 육성에 관한 법률」 제18조에 따라 설립된 연구회(이하 “연구회”라 한다)가 제7조 또는 제10조에 따라 소관 연구개발사업, 연구기관 등에 대하여 스스로 실시하는 성과평가를 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«특정평가» : LegalTerm .researchEvaluation :=
  ⟨"특정평가", "제2조제9호", "“특정평가”란 과학기술정보통신부장관이 연구성과를 통합적으로 관리하기 위하여 제8조에 따라 과학기술혁신 정책 및 시책과 관련된 연구개발사업에 대하여 실시하는 심층적인 성과평가를 말한다."⟩

/-- 제12조제2항. 설치 선언. -/
def «설치».«성과지표심의위원회» : Institution .researchEvaluation :=
  ⟨"성과지표심의위원회", "제12조제2항", .optional, "과학기술정보통신부장관은 제1항에 따른 표준 성과지표의 개발을 위하여 관계 전문가와 관계 중앙행정기관의 공무원이 참여하는 성과지표심의위원회를 구성ㆍ운영할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제20조제2항. 중앙행정기관장·연구회의 연구성과 데이터베이스 구축 및 국가과학기술종합정보시스템 연계·활용과 기밀 예외. -/
abbrev database (defenseSecret securitySecret built connected used : Prop) : Prop :=
  ¬defenseSecret ∧ ¬securitySecret → built ∧ connected ∧ used

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 성과평가계획의 마련 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 성과평가계획의 마련 중 ‘매년’의 주기. -/
abbrev annual5p2 (years : Nat) : Prop :=
  years = 1

/-- 제6조제2항. 사업 전략계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems6p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제7조제2항. 연구개발사업에 대한 자체평가 등 중 ‘매년’의 주기. -/
abbrev annual7p2 (years : Nat) : Prop :=
  years = 1

/-- 제10조제2항. 연구기관에 대한 자체평가 중 ‘매년’의 주기. -/
abbrev annual10p2 (years : Nat) : Prop :=
  years = 1

/-- 제16조제1항. 연구성과 관리ㆍ활용 계획의 마련 중 ‘5년마다’. -/
abbrev cycle16p1 (years : Nat) : Prop :=
  years = 5

/-- 제16조제2항. 연구성과 관리ㆍ활용 계획의 마련 중 ‘매년’의 주기. -/
abbrev annual16p2 (years : Nat) : Prop :=
  years = 1

/-- 제18조제1항. 연구성과 관리ㆍ활용 실태조사 등 중 ‘매년’의 주기. -/
abbrev annual18p1 (years : Nat) : Prop :=
  years = 1

/-- 제18조제2항. 연구성과 관리ㆍ활용 실태조사 등 중 ‘매년’의 주기. -/
abbrev annual18p2 (years : Nat) : Prop :=
  years = 1

/-- 제18조제3항. 연구성과 관리ㆍ활용 실태조사 등 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation18p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제19조제2항. 연구개발사업 효과성 분석 등 중 ‘5년 이내’. -/
abbrev bound19p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제22조제3항. 성과평가정보의 공개 등 중 ‘매년’의 주기. -/
abbrev annual22p3 (years : Nat) : Prop :=
  years = 1

/-- 제23조제1항. 과학기술 혁신역량 평가 중 ‘매년’의 주기. -/
abbrev annual23p1 (years : Nat) : Prop :=
  years = 1

/-- 제23조제2항. 과학기술 혁신역량 평가 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation23p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제26조제3항. 연구성과 관리ㆍ유통 전담기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제30조제2항. 국회 소관 상임위원회에 대한 보고 및 제출의무 중 ‘30일 이내’. -/
abbrev bound30p2 (days : Nat) : Prop :=
  days ≤ 30

end KoreanLaw.ResearchEvaluation
