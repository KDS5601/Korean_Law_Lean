import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 산업교육진흥 및 산학연협력촉진에 관한 법률 -/

namespace KoreanLaw.CampusIndustry

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«산업교육» : LegalTerm .campusIndustry :=
  ⟨"산업교육", "제2조제1호", "\"산업교육\"이란 제2호의 산업교육기관이 학생에게 산업에 종사하거나 창업하는 데에 필요한 지식과 기술 등을 습득시키고 기업가정신을 함양시키기 위하여 하는 교육을 말한다.\n가. 삭제\n나. 삭제\n다. 삭제"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«산업교육기관» : LegalTerm .campusIndustry :=
  ⟨"산업교육기관", "제2조제2호", "\"산업교육기관\"이란 산업교육을 하는 다음 각 목의 학교를 말한다.\n가. 산업수요에 연계된 교육 또는 특정 분야 인재양성을 목적으로 하는 학교로서 대통령령으로 정하는 고등학교ㆍ고등기술학교\n나. 직업 또는 진로와 직업교육 과정을 운영하는 특수학교\n다. 대학(「고등교육법」 제2조 각 호에 따른 학교, 「경제자유구역 및 제주국제자유도시의 외국교육기관 설립ㆍ운영에 관한 특별법」 제5조 및 같은 조를 준용하는 개별 법률에 따라 설립승인된 외국교육기관 중 고등교육기관, 그 밖에 다른 법률에 따라 설립된 고등교육기관 중 대통령령으로 정하는 기관을 말한다. 이하 같다)"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«산업교원» : LegalTerm .campusIndustry :=
  ⟨"산업교원", "제2조제3호", "\"산업교원\"이란 산업교육기관에서 산업교육을 하는 「초ㆍ중등교육법」 제19조 및 「고등교육법」 제14조에 따른 교원(敎員)과 「경제자유구역 및 제주국제자유도시의 외국교육기관 설립ㆍ운영에 관한 특별법」 제5조제1항에 따라 대통령령으로 정하는 교원을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«산업자문» : LegalTerm .campusIndustry :=
  ⟨"산업자문", "제2조제4호", "\"산업자문\"이란 산업교원이 산업체의 경영이나 산업기술의 개량ㆍ개발 등에 관하여 산업체, 사업자단체 및 직능단체(이하 \"산업체등\"이라 한다)의 자문(諮問)에 응하는 것을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«연구기관» : LegalTerm .campusIndustry :=
  ⟨"연구기관", "제2조제5호", "\"연구기관\"이란 다음 각 목의 연구기관을 말한다.\n가. 「특정연구기관 육성법」의 적용을 받는 연구기관\n나. 국공립 연구기관\n다. 「정부출연연구기관 등의 설립ㆍ운영 및 육성에 관한 법률」에 따라 설립된 연구기관\n라. 「과학기술분야 정부출연연구기관 등의 설립ㆍ운영 및 육성에 관한 법률」에 따라 설립된 연구기관\n마. 「산업기술혁신 촉진법」 제42조에 따른 전문생산기술연구소\n바. 그 밖에 「민법」 또는 다른 법률에 따라 설립된 법인인 연구기관 중 대통령령으로 정하는 기준에 해당하는 연구기관"⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«산학연협력» : LegalTerm .campusIndustry :=
  ⟨"산학연협력", "제2조제6호", "\"산학연협력\"이란 산업교육기관과 국가, 지방자치단체, 연구기관 및 산업체등이 상호 협력하여 행하는 다음 각 목의 활동을 말한다.\n가. 산업체의 수요와 미래의 산업발전에 따르는 인력의 양성\n나. 새로운 지식ㆍ기술의 창출 및 확산을 위한 연구ㆍ개발ㆍ사업화\n다. 산업체등으로의 기술이전과 산업자문\n라. 인력, 시설ㆍ장비, 연구개발정보 등 유형ㆍ무형의 보유자원 공동 활용 등"⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«학연교수» : LegalTerm .campusIndustry :=
  ⟨"학연교수", "제2조제7호", "\"학연교수\"란 대학과 연구기관의 합의에 의하여 양 기관 모두에서 교육 및 연구 활동을 수행할 수 있도록 인정한 사람을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«산학연협력기술지주회사» : LegalTerm .campusIndustry :=
  ⟨"산학연협력기술지주회사", "제2조제8호", "\"산학연협력기술지주회사\"(이하 \"기술지주회사\"라 한다)란 제25조에 따른 산학협력단 또는 연구기관이 보유하고 있는 대통령령으로 정하는 기술의 사업화를 목적으로 다른 회사의 주식(지분을 포함한다. 이하 같다)의 소유를 통하여 그 회사를 지배하는 회사를 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«자회사» : LegalTerm .campusIndustry :=
  ⟨"자회사", "제2조제9호", "\"자회사(子會社)\"란 대학 또는 연구기관의 기술을 기반으로 설립된 회사로서 기술지주회사가 그 사업내용을 지배하는 회사를 말한다."⟩

/-- 제14조제1항. 설치 선언. -/
def «설치».«국가산학연협력위원회» : Institution .campusIndustry :=
  ⟨"국가산학연협력위원회", "제14조제1항", .required, "산업교육진흥 및 산학연협력 주요 정책 및 계획을 조정하고 관련 사업의 효율적인 운영 등에 관한 사항을 심의하기 위하여 국무총리 소속으로 국가산학연협력위원회(이하 \"위원회\"라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제36조의4제7항. 제6항 단서 출자회사의 주식 처분 기한과 상대 회사의 처분 예외. -/
abbrev disposal (invested reciprocalDisposal disposed : Prop) (monthsFromAcquisitionOrHolding : Nat)
    : Prop :=
  invested ∧ ¬reciprocalDisposal → disposed ∧ monthsFromAcquisitionOrHolding ≤ 6

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 기본계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제5조제4항. 기본계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual5p4 (years : Nat) : Prop :=
  years = 1

/-- 제5조제5항. 기본계획의 수립 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제8조제1항. 계약에 의한 직업교육훈련과정 등의 설치ㆍ운영 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제11조의3제2항. 현장실습 운영 중 각 호의 결합(모두). -/
abbrev allItems11s3p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제13조의2제3항. 산업교육센터 설치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13s2p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조제1항. 위원회의 구성 및 운영 중 ‘25명 이내’. -/
abbrev bound15p1 (people : Nat) : Prop :=
  people ≤ 25

/-- 제24조제4항. 산학연협력계약 중 각 호의 결합(모두). -/
abbrev allItems24p4 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제35조제5항. 지식재산권의 취득ㆍ관리 중 각 호의 결합(모두). -/
abbrev allItems35p5 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제36조의2제1항. 기술지주회사의 설립ㆍ운영 중 각 호의 결합(어느 하나). -/
abbrev anyItem36s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제36조의4제2항. 자회사의 출자 등 중 ‘1년 이내’. -/
abbrev bound36s4p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제36조의4제3항. 자회사의 출자 등 중 ‘6개월 이내’. -/
abbrev bound36s4p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제36조의4제4항. 자회사의 출자 등 중 ‘100분의 10 이상’. -/
abbrev ratio36s4p4 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제36조의4제7항. 자회사의 출자 등 중 ‘6개월 이내’. -/
abbrev bound36s4p7 (months : Nat) : Prop :=
  months ≤ 6

/-- 제36조의8제1항. 기술지주회사의 인가 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem36s8p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제36조의8제2항. 기술지주회사의 인가 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem36s8p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제46조. 벌칙 중 ‘3년 이하’. -/
abbrev bound46 (years : Nat) : Prop :=
  years ≤ 3

/-- 제46조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount46 (won : Nat) : Prop :=
  won ≤ 30000000

end KoreanLaw.CampusIndustry
