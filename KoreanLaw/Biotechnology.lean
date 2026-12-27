import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 생명공학육성법 -/

namespace KoreanLaw.Biotechnology

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«생명공학» : LegalTerm .biotechnology :=
  ⟨"생명공학", "제2조제1호", "“생명공학”이란 각종 생물체의 생물학적 시스템, 생체, 유전체 또는 그들로부터 유래되는 물질ㆍ정보를 연구ㆍ활용하는 학문과 기술을 말하며, 기초의과학(基礎醫科學)을 포함한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«기초의과학» : LegalTerm .biotechnology :=
  ⟨"기초의과학", "제2조제2호", "“기초의과학”이란 생명현상의 기전(起傳), 질병의 원인 또는 발병과정에 대한 연구를 통하여 생명공학의 원천지식을 제공하는 생리학ㆍ병리학ㆍ약리학 등의 학문을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«관계중앙행정기관» : LegalTerm .biotechnology :=
  ⟨"관계중앙행정기관", "제2조제3호", "“관계중앙행정기관”이란 재정경제부, 과학기술정보통신부, 교육부, 외교부, 농림축산식품부, 산업통상부, 보건복지부, 기후에너지환경부, 해양수산부, 중소벤처기업부, 기획예산처, 식품의약품안전처, 지식재산처, 질병관리청, 농촌진흥청, 산림청을 말한다."⟩

/-- 제7조제1항. 설치 선언. -/
def «설치».«생명공학종합정책심의회» : Institution .biotechnology :=
  ⟨"생명공학종합정책심의회", "제7조제1항", .required, "기본계획 및 생명공학 기술 개발ㆍ산업화 촉진에 관한 세부 전략ㆍ계획의 수립과 그 집행 및 조정에 관한 업무를 관장하기 위하여 과학기술정보통신부장관소속하에 생명공학종합정책심의회(이하 “심의회”라 한다)를 둔다."⟩

/-- 제7조제5항. 설치 선언. -/
def «설치».«실무위원회» : Institution .biotechnology :=
  ⟨"실무위원회", "제7조제5항", .optional, "제2항에 따른 심의 사항을 사전에 검토하고 심의회가 위임한 업무 등을 처리하기 위하여 심의회에 실무위원회를 둘 수 있다."⟩

/-- 제23조제1항. 설치 선언. -/
def «설치».«한국생명공학연구원» : Institution .biotechnology :=
  ⟨"한국생명공학연구원", "제23조제1항", .qualified, "생명공학연구[다만, 기초의과학(基礎醫科學)연구를 제외한다. 이하 이 조에서 같다] 및 유전자원의 이용과 보전에 관한 연구의 중추적 기능을 담당하고 생명공학분야에서의 학계ㆍ연구기관 및 산업계간의 상호유기적 협조체제를 유지ㆍ발전시키며, 이들을 지원하기 위하여 재단법인인 한국생명공학연구원(이하 “연구원”이라 한다)을 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제9조제3항. 실태조사. 해당 자료요청을 받은 자의 이행 의무와 특별한 사유의 예외. -/
abbrev responseRequired (withinScope requestReceived validExcuse complied : Prop) : Prop :=
  withinScope ∧ requestReceived ∧ ¬validExcuse → complied

/-- 제28조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
제27조제2항에 따라 위탁받은 업무에 종사하는 기관ㆍ단체의 임직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제3항. 생명공학종합정책심의회 중 ‘17인 이내’. -/
abbrev bound7p3 (people : Nat) : Prop :=
  people ≤ 17

/-- 제9조제3항. 실태조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation9p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제21조제3항. 생명공학 통계 조사ㆍ분석 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation21p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제24조제3항. 생명공학정책전문기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

end KoreanLaw.Biotechnology
