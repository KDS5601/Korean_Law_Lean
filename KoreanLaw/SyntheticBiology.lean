import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 합성생물학 육성법 -/

namespace KoreanLaw.SyntheticBiology

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«합성생물학» : LegalTerm .syntheticBiology :=
  ⟨"합성생물학", "제2조제1호", "“합성생물학”이란 생명체의 구성요소와 시스템을 공학적 방법으로 설계ㆍ제작ㆍ활용하는 생명공학 분야의 학문 및 기술을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«바이오파운드리» : LegalTerm .syntheticBiology :=
  ⟨"바이오파운드리", "제2조제2호", "“바이오파운드리”란 합성생물학의 설계ㆍ제작ㆍ시험ㆍ학습에 관한 일련의 과정을 표준화ㆍ고속화ㆍ자동화한 바이오연구 지원시설을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«합성생물학 연구주체» : LegalTerm .syntheticBiology :=
  ⟨"합성생물학 연구주체", "제2조제3호", "“합성생물학 연구주체”란 합성생물학 관련 국가연구개발사업(「국가연구개발혁신법」 제2조제1호에 따른 국가연구개발사업을 말한다. 이하 같다) 및 민간 연구개발을 수행하는 연구기관, 소속 연구자 및 관련 전문가를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«합성생물학 연구데이터» : LegalTerm .syntheticBiology :=
  ⟨"합성생물학 연구데이터", "제2조제4호", "“합성생물학 연구데이터”란 합성생물학 연구주체가 합성생물학 연구를 위한 실험, 조사, 수집과정 또는 결과에서 생성 또는 취득하여 관리하고 있는 것으로서, 광(光) 또는 전자적 방식으로 처리될 수 있는 자료 또는 정보를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«관계 중앙행정기관» : LegalTerm .syntheticBiology :=
  ⟨"관계 중앙행정기관", "제2조제5호", "“관계 중앙행정기관”이란 재정경제부, 과학기술정보통신부, 교육부, 외교부, 농림축산식품부, 산업통상부, 보건복지부, 기후에너지환경부, 해양수산부, 중소벤처기업부, 기획예산처, 식품의약품안전처, 지식재산처, 질병관리청, 농촌진흥청, 산림청 등 합성생물학 육성과 관련된 중앙행정기관을 말한다."⟩

/-- 제7조제1항. 설치 선언. -/
def «설치».«합성생물학 실무추진위원회» : Institution .syntheticBiology :=
  ⟨"합성생물학 실무추진위원회", "제7조제1항", .optional, "심의회에 상정할 합성생물학 분야의 안건을 사전에 검토하고, 심의회가 위임한 업무 등을 처리하기 위하여 심의회에 합성생물학 실무추진위원회를 둘 수 있다."⟩

/-- 제12조제1항. 설치 선언. -/
def «설치».«합성생물학 발전협의회» : Institution .syntheticBiology :=
  ⟨"합성생물학 발전협의회", "제12조제1항", .optional, "과학기술정보통신부장관은 합성생물학 분야의 산업계ㆍ학계ㆍ연구계 간의 정보교류, 인력교류 및 공동연구 등을 촉진하기 위하여 합성생물학 발전협의회(이하 “발전협의회”라 한다)를 설치할 수 있다. 이 경우 정부는 발전협의회 운영에 필요한 경비를 지원할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 합성생물학육성기본계획의 수립. 5년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 합성생물학육성기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제5항. 합성생물학육성기본계획의 수립 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제9조제1항. 현황조사 및 발전방향 전망ㆍ예측 중 ‘매년’의 주기. -/
abbrev annual9p1 (years : Nat) : Prop :=
  years = 1

/-- 제10조제2항. 통계작성 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation10p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제13조제3항. 합성생물학 정책전문기관의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제15조제4항. 합성생물학 연구개발 거점기관 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제26조제4항. 안전관리체계 구축 및 운영 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation26p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

end KoreanLaw.SyntheticBiology
