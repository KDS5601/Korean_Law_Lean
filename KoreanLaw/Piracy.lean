import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국제항해선박 등에 대한 해적행위 피해예방에 관한 법률 -/

namespace KoreanLaw.Piracy

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«국제항해선박» : LegalTerm .piracy :=
  ⟨"국제항해선박", "제2조제1호", "“국제항해선박”이란 국제항해에 이용되는 대한민국 국적의 선박(국적취득조건부나용선을 포함한다)으로서 대통령령으로 정하는 선박을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«원양어선» : LegalTerm .piracy :=
  ⟨"원양어선", "제2조제2호", "“원양어선”이란 「원양산업발전법」 제6조제1항에 따라 원양어업의 허가를 받은 어선 및 같은 법 제17조에 따른 시험어업 및 연구어업ㆍ교습어업에 사용되는 선박을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«선원» : LegalTerm .piracy :=
  ⟨"선원", "제2조제3호", "“선원”이란 「선원법」 제2조제1호에 따른 선원으로서 국제항해선박에 종사하는 사람을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«해상구조물» : LegalTerm .piracy :=
  ⟨"해상구조물", "제2조제4호", "“해상구조물”이란 자원의 탐사ㆍ개발, 해양과학조사, 그 밖의 경제적 목적 등을 위하여 해상에 설치되는 시설 또는 구조물을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«해적행위» : LegalTerm .piracy :=
  ⟨"해적행위", "제2조제5호", "“해적행위”란 다음 각 목의 어느 하나에 해당하는 행위를 말한다.\n가. 민간선박의 선원이나 승객이 사적 목적으로 공해상 또는 어느 국가 관할권에도 속하지 아니하는 곳에 있는 다른 선박이나 그 선박 내의 사람이나 재산에 대하여 범하는 불법적 폭력행위, 억류 또는 약탈행위\n나. 어느 선박이 해적선이 되는 활동을 하고 있다는 사실을 알고서도 자발적으로 그러한 활동에 참여하는 행위"⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«해상강도행위» : LegalTerm .piracy :=
  ⟨"해상강도행위", "제2조제6호", "“해상강도행위”란 외국의 관할권이 미치는 곳에서 행하는 제5호가목 또는 나목에 해당하는 행위를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«위험해역» : LegalTerm .piracy :=
  ⟨"위험해역", "제2조제7호", "“위험해역”이란 해적행위나 해상강도행위(이하 “해적행위등”이라 한다)가 발생하거나 발생할 우려가 있어 국제항해선박ㆍ원양어선ㆍ해상구조물(이하 “국제항해선박등”이라 한다) 또는 선원ㆍ승선자의 안전에 상당한 위험이 있다고 판단하는 해역으로서 제8조에 따른 해적행위피해예방협의회의 심의를 거쳐 해양수산부장관이 고시로 정하는 해역을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«고위험해역» : LegalTerm .piracy :=
  ⟨"고위험해역", "제2조제8호", "“고위험해역”이란 위험해역 중 선원납치 사건 등 해적에 의한 피해가 집중발생되는 해역으로서 제8조에 따른 해적행위피해예방협의회의 심의를 거쳐 해양수산부장관이 고시로 정하는 해역을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«해상특수경비업» : LegalTerm .piracy :=
  ⟨"해상특수경비업", "제2조제9호", "“해상특수경비업”이란 해적행위등으로부터 국제항해선박등과 선원의 안전을 확보하는 데 필요한 경비업무를 제공하는 영업을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«위험성평가» : LegalTerm .piracy :=
  ⟨"위험성평가", "제2조제10호", "“위험성평가”란 해상특수경비원의 승선, 해상특수경비업무 수행과 관련한 고려사항 등을 결정하기 위하여 실시하는 평가를 말한다."⟩

/-- 제8조제1항. 설치 선언. -/
def «설치».«해적행위피해예방협의회» : Institution .piracy :=
  ⟨"해적행위피해예방협의회", "제8조제1항", .required, "국제항해선박등에 대한 해적행위등으로부터 피해를 예방하기 위한 다음 각 호의 사항을 심의하기 위하여 해양수산부에 해적행위피해예방협의회(이하 “협의회”라 한다)를 둔다.\n1. 종합대책의 수립ㆍ변경ㆍ평가에 관한 사항\n2. 관계 중앙행정기관 간 협력이 요구되는 사항\n3. 위험해역, 고위험해역 지정 및 범위 설정에 관한 사항\n4. 그 밖에 해적행위 등 피해예방에 필요한 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제16조제7항. 제5항제3호부터 제6호까지 신고 수리 여부 통지. -/
abbrev notice (coveredReportReceived decisionNotified : Prop) (days : Nat) : Prop :=
  coveredReportReceived → decisionNotified ∧ days ≤ 15

/-- 제42조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
심사대행기관의 임직원과 제41조제2항에 따라 해양수산부장관으로부터 위탁받은 업무에 종사하는 기관 또는 단체의 임직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제2항. 해적행위 피해예방 종합대책의 수립ㆍ시행 중 각 호의 결합(모두). -/
abbrev allItems6p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제6조제4항. 해적행위 피해예방 종합대책의 수립ㆍ시행 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation6p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제11조제1항. 국가의 조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제16조제2항제1호. 해상특수경비업의 허가 중 ‘1억원 이상’(원 단위). -/
abbrev amount16p2i1 (won : Nat) : Prop :=
  won ≥ 100000000

/-- 제16조제2항제2호. 해상특수경비업의 허가 중 ‘10명 이상’. -/
abbrev bound16p2i2 (people : Nat) : Prop :=
  people ≥ 10

/-- 제16조제5항. 해상특수경비업의 허가 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p5 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제16조제7항. 해상특수경비업의 허가 중 ‘15일 이내’. -/
abbrev bound16p7 (days : Nat) : Prop :=
  days ≤ 15

/-- 제18조제2항. 적격성심사의 대행 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제18조제2항. 적격성심사의 대행 중 ‘6개월 이내’. -/
abbrev bound18p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제19조. 임원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem19 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제21조제1항. 해상특수경비업 허가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제21조제1항제7호. 해상특수경비업 허가의 취소 등 중 ‘1년 이내’. -/
abbrev bound21p1i7 (years : Nat) : Prop :=
  years ≤ 1

/-- 제21조제1항제7호. 해상특수경비업 허가의 취소 등 중 ‘1년 이상’. -/
abbrev bound21p1i7n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제21조제1항제8호. 해상특수경비업 허가의 취소 등 중 ‘1년 이내’. -/
abbrev bound21p1i8 (years : Nat) : Prop :=
  years ≤ 1

/-- 제21조제2항. 해상특수경비업 허가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제21조제2항. 해상특수경비업 허가의 취소 등 중 ‘6개월 이내’. -/
abbrev bound21p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제26조제1항. 해상특수경비원의 자격기준 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제26조제1항제1호. 해상특수경비원의 자격기준 중 ‘18세 미만’. -/
abbrev bound26p1i1 (age : Nat) : Prop :=
  age < 18

/-- 제26조제1항제1호. 해상특수경비원의 자격기준 중 ‘65세 이상’. -/
abbrev bound26p1i1n2 (age : Nat) : Prop :=
  age ≥ 65

/-- 제27조제2항. 해상특수경비원의 고용관리 중 ‘1년마다’. -/
abbrev cycle27p2 (years : Nat) : Prop :=
  years = 1

/-- 제30조제1항. 선장등의 의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제37조제1항. 대항조치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제40조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem40 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제43조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem43 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제43조. 벌칙 중 ‘2년 이하’. -/
abbrev bound43 (years : Nat) : Prop :=
  years ≤ 2

/-- 제43조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount43 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제44조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem44 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제44조. 벌칙 중 ‘6개월 이하’. -/
abbrev bound44 (months : Nat) : Prop :=
  months ≤ 6

/-- 제44조. 벌칙 중 ‘5백만원 이하’(원 단위). -/
abbrev amount44 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제46조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare46 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제47조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem47p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제47조제1항. 과태료 중 ‘3백만원 이하’(원 단위). -/
abbrev amount47p1 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제47조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem47p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제47조제2항. 과태료 중 ‘1백만원 이하’(원 단위). -/
abbrev amount47p2 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.Piracy
