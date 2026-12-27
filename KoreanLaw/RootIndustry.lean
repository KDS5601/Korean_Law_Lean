import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 뿌리산업 진흥과 첨단화에 관한 법률 -/

namespace KoreanLaw.RootIndustry

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«뿌리기술» : LegalTerm .rootIndustry :=
  ⟨"뿌리기술", "제2조제1호", "“뿌리기술”이란 주조(鑄造), 금형(金型), 소성가공(塑性加工), 용접(鎔接), 표면처리(表面處理), 열처리(熱處理) 등 제조업 전반에 걸쳐 활용되는 기반 공정기술과 사출(射出)ㆍ프레스, 정밀가공(精密加工), 로봇, 센서 등 제조업의 미래 성장 발전에 핵심적인 차세대 공정기술로서 대통령령으로 정하는 기술을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«뿌리산업» : LegalTerm .rootIndustry :=
  ⟨"뿌리산업", "제2조제2호", "“뿌리산업”이란 뿌리기술을 활용하여 사업을 영위하는 업종이거나 뿌리기술에 활용되는 장비 제조업종으로서 대통령령으로 정하는 업종을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«뿌리기업» : LegalTerm .rootIndustry :=
  ⟨"뿌리기업", "제2조제3호", "“뿌리기업”이란 뿌리산업을 영위하는 기업으로서 다음 각 목의 어느 하나에 해당하는 기업을 말한다.\n가. 「중소기업기본법」 제2조에 따른 중소기업\n나. 「중견기업 성장촉진 및 경쟁력 강화에 관한 특별법」 제2조제1호에 따른 중견기업"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«뿌리기술 전문기업» : LegalTerm .rootIndustry :=
  ⟨"뿌리기술 전문기업", "제2조제4호", "“뿌리기술 전문기업”이란 제14조제1항에 따른 핵심 뿌리기술을 보유한 기업으로서 제15조제1항에 따라 지정된 기업을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«대기업» : LegalTerm .rootIndustry :=
  ⟨"대기업", "제2조제6호", "“대기업”이란 「중소기업기본법」 제2조에 따른 중소기업 및 「중견기업 성장촉진 및 경쟁력 강화에 관한 특별법」 제2조제1호에 따른 중견기업이 아닌 기업을 말한다."⟩

/-- 제7조제1항. 설치 선언. -/
def «설치».«뿌리산업발전위원회» : Institution .rootIndustry :=
  ⟨"뿌리산업발전위원회", "제7조제1항", .required, "뿌리산업의 발전에 관한 다음 각 호의 사항을 심의하기 위하여 산업통상부에 뿌리산업발전위원회(이하 “위원회”라 한다)를 둔다.\n1. 기본계획 수립 및 시행에 관한 사항\n2. 제6조제2항에 따라 관계 중앙행정기관의 장으로부터 제출받은 실행계획과 전년도 실행계획의 추진 실적에 관한 사항\n3. 뿌리산업의 발전과 관련된 제도의 도입ㆍ변경에 관한 사항\n4. 뿌리산업 발전시책에 관한 관계 행정기관 간 업무의 협의\n5. 그 밖에 뿌리산업의 발전과 관련된 사항으로서 위원장이 필요하다고 인정하는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제13조제1항. 산업통상부장관의 뿌리산업 인력 실태조사 주기. -/
abbrev workforceSurvey (conducted : Prop) (years : Nat) : Prop :=
  conducted ∧ years = 3

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조. 다른 법률과의 관계 중 다른 법률의 특별 규정이 없는 경우. -/
abbrev application4 (withinScope specialRule applies : Prop) : Prop :=
  withinScope ∧ ¬specialRule → applies

/-- 제5조제1항. 뿌리산업 진흥 기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제3항. 뿌리산업 진흥 기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems5p3 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제7조제2항. 뿌리산업발전위원회 중 ‘30명 이내’. -/
abbrev bound7p2 (people : Nat) : Prop :=
  people ≤ 30

/-- 제9조제2항. 뿌리산업 인력의 확보 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제10조제1항. 뿌리산업 전문인력 양성기관의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제13조제1항. 뿌리산업 인력 실태조사 중 ‘3년마다’. -/
abbrev cycle13p1 (years : Nat) : Prop :=
  years = 3

/-- 제13조제3항. 뿌리산업 인력 실태조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation13p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제14조의3제1항. 뿌리기업 확인의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem14s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조제1항. 뿌리기술 전문기업의 지정 및 지원 중 각 호의 결합(모두). -/
abbrev allItems15p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제16조제1항. 뿌리기업 명가의 선정 및 지원 중 각 호의 결합(모두). -/
abbrev allItems16p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제19조. 뿌리기업의 창업지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem19 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제19조제1호. 뿌리기업의 창업지원 중 ‘10년 이상’. -/
abbrev bound19i1 (years : Nat) : Prop :=
  years ≥ 10

/-- 제19조제2호. 뿌리기업의 창업지원 중 ‘5년 이상’. -/
abbrev bound19i2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제19조제3호. 뿌리기업의 창업지원 중 ‘3년 이상’. -/
abbrev bound19i3 (years : Nat) : Prop :=
  years ≥ 3

/-- 제22조제1항. 국가뿌리산업진흥센터의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제23조제1항. 뿌리산업 전문인력 양성기관 등의 지정취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제29조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제29조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount29p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.RootIndustry
