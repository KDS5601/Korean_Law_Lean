import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 첨단의료복합단지 육성에 관한 특별법 -/

namespace KoreanLaw.MedicalCluster

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«첨단의료복합단지» : LegalTerm .medicalCluster :=
  ⟨"첨단의료복합단지", "제2조제1호", "“첨단의료복합단지”란 의료연구개발의 활성화와 연구 성과의 상품화를 촉진하기 위하여 제6조에 따라 보건복지부장관이 지정ㆍ고시하는 단지를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«의약품» : LegalTerm .medicalCluster :=
  ⟨"의약품", "제2조제2호", "“의약품”이란 「약사법」에 따른 의약품을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«의료기기» : LegalTerm .medicalCluster :=
  ⟨"의료기기", "제2조제3호", "“의료기기”란 「의료기기법」에 따른 의료기기를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«보건의료기술» : LegalTerm .medicalCluster :=
  ⟨"보건의료기술", "제2조제4호", "“보건의료기술”이란 「보건의료기술 진흥법」 제2조제1항제1호 및 제3호에 따른 보건의료기술을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«의료연구개발» : LegalTerm .medicalCluster :=
  ⟨"의료연구개발", "제2조제5호", "“의료연구개발”이란 의약품, 의료기기 또는 보건의료기술을 연구ㆍ개발하거나 연구ㆍ개발을 위하여 임상시험을 하는 것 또는 연구ㆍ개발과 관련한 의약품이나 의료기기를 생산하는 것을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«의료연구개발기관» : LegalTerm .medicalCluster :=
  ⟨"의료연구개발기관", "제2조제6호", "“의료연구개발기관”이란 다음 각 목의 어느 하나에 해당하는 기관으로서 의료연구개발의 연구인력 및 시설 등이 대통령령으로 정하는 기준에 맞는 기관을 말한다.\n가. 의료연구개발을 목적으로 설립된 기관\n나. 의료연구개발업무를 담당하는 부서를 설치ㆍ운영하는 다음의 어느 하나에 해당하는 기관\n(1) 의료기관\n(2) 「고등교육법」 제2조에 따른 대학\n(3) 연구기관\n(4) 정부출연기관 등"⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«입주의료연구개발기관» : LegalTerm .medicalCluster :=
  ⟨"입주의료연구개발기관", "제2조제8호", "“입주의료연구개발기관”이란 제31조에 따른 입주승인을 받아 첨단의료복합단지에 입주한 의료연구개발기관을 말한다."⟩

/-- 제11조제1항. 설치 선언. -/
def «설치».«첨단의료산업진흥재단» : Institution .medicalCluster :=
  ⟨"첨단의료산업진흥재단", "제11조제1항", .required, "첨단의료복합단지의 소재지를 관할하는 지방자치단체와 의료연구개발기관 및 출연기관은 공동으로 출연하여 첨단의료산업진흥재단(이하 “재단”이라 한다)을 설립한다."⟩

/-- 제11조제6항. 설치 선언. -/
def «설치».«의료연구개발지원센터» : Institution .medicalCluster :=
  ⟨"의료연구개발지원센터", "제11조제6항", .optional, "재단은 제5항의 업무를 수행하기 위하여 다음 각 호의 의료연구개발지원센터를 둘 수 있다.\n1. 의약품 의료연구개발지원센터: 의약품을 연구개발하는 의료연구개발기관의 연구개발 업무를 지원하고 의료연구개발기관과 공동으로 의약품을 연구개발하는 센터\n2. 의료기기 의료연구개발지원센터: 의료기기를 연구개발하는 의료연구개발기관의 연구개발 업무를 지원하거나 의료연구개발기관과 공동으로 의료기기를 연구개발하는 센터\n3. 실험용 동물을 사육 및 관리하는 센터\n4. 의료연구ㆍ개발과 관련한 의약품이나 의료기기를 생산하거나 생산시설을 제공하는 센터\n5. 그 밖에 의료연구개발 관련 자원 관리센터 등 대통령령으로 정하는 센터"⟩

/-- 제25조제3항. 설치 선언. -/
def «설치».«기관생명윤리위원회» : Institution .medicalCluster :=
  ⟨"기관생명윤리위원회", "제25조제3항", .optional, "「생명윤리 및 안전에 관한 법률」 제10조에도 불구하고 입주의료연구개발기관은 공동으로 기관생명윤리위원회를 둘 수 있다."⟩

/-- 제27조. 설치 선언. -/
def «설치».«첨단의료복합단지협의회» : Institution .medicalCluster :=
  ⟨"첨단의료복합단지협의회", "제27조", .optional, "보건복지부장관은 첨단의료복합단지의 육성에 관한 다음 각 호의 사항을 협의하기 위하여 필요한 경우 첨단의료복합단지협의회를 구성ㆍ운영할 수 있다.\n1. 첨단의료복합단지 육성을 위한 기본정책에 관한 사항\n2. 조성계획의 수립 및 변경, 첨단의료복합단지의 지정 및 지정 해제 등에 관한 사항\n3. 종합계획 수립 및 성과 평가에 관한 사항\n4. 공동연구사업 실적 평가 및 재단 운영성과 평가에 관한 사항\n5. 국내외 우수 연구인력 및 의료연구개발기관 등의 유치에 관한 사항\n6. 첨단의료복합단지 육성을 위한 재정 지원, 규제 특례 등에 관한 사항\n7. 첨단의료복합단지의 운영 및 지원에 대한 관계 행정기관의 장과 관할 광역지방자치단체의 장과의 의견 조정에 관한 사항\n8. 자금 지원 및 규제 특례 적용 등의 성과평가에 관한 사항\n9. 그 밖에 첨단의료복합단지협의회의 협의사항으로 규정된 사항 및 첨단의료복합단지 육성을 위하여 필요한 사항으로서 위원장이 회의에 부치는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조제2항. 광역지자체장의 제1항 통지 내용 일반 열람기간. -/
abbrev inspection (notified available : Prop) (days : Nat) : Prop :=
  notified → available ∧ days ≥ 14

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제3항. 첨단의료복합단지 조성계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems4p3 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제5조제1항. 첨단의료복합단지의 입지 선정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제6조제2항. 첨단의료복합단지의 지정 중 ‘14일 이상’. -/
abbrev bound6p2 (days : Nat) : Prop :=
  days ≥ 14

/-- 제10조제1항. 첨단의료복합단지 종합계획의 수립 중 ‘5년마다’. -/
abbrev cycle10p1 (years : Nat) : Prop :=
  years = 5

/-- 제10조제2항. 첨단의료복합단지 종합계획의 수립 중 ‘5년마다’. -/
abbrev cycle10p2 (years : Nat) : Prop :=
  years = 5

/-- 제10조제4항. 첨단의료복합단지 종합계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems10p4 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제10조제5항. 첨단의료복합단지 종합계획의 수립 중 ‘매년’의 주기. -/
abbrev annual10p5 (years : Nat) : Prop :=
  years = 1

/-- 제11조제3항. 재단의 설립 및 지원 중 각 호의 결합(모두). -/
abbrev allItems11p3 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제19조제2항. 국ㆍ공립연구기관 연구원의 휴ㆍ겸직 허용 중 ‘3년 이내’. -/
abbrev bound19p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제19조제3항. 국ㆍ공립연구기관 연구원의 휴ㆍ겸직 허용 중 ‘6개월 이상’. -/
abbrev bound19p3 (months : Nat) : Prop :=
  months ≥ 6

/-- 제29조제1항. 자료 제출 등의 요청 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation29p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제31조제3항. 입주의 승인 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제31조제3항. 입주의 승인 등 중 ‘6개월 이내’. -/
abbrev bound31p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제31조제3항제2호. 입주의 승인 등 중 ‘1년 이내’. -/
abbrev bound31p3i2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제31조제3항제4호. 입주의 승인 등 중 ‘6개월 이내’. -/
abbrev bound31p3i4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제31조제3항제4호. 입주의 승인 등 중 ‘6개월 이상’. -/
abbrev bound31p3i4n2 (months : Nat) : Prop :=
  months ≥ 6

/-- 제34조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem34 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제34조. 벌칙 중 ‘2년 이하’. -/
abbrev bound34 (years : Nat) : Prop :=
  years ≤ 2

/-- 제34조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount34 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제35조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare35 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

end KoreanLaw.MedicalCluster
