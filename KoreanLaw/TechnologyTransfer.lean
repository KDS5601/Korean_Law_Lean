import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 기술의 이전 및 사업화 촉진에 관한 법률 -/

namespace KoreanLaw.TechnologyTransfer

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«기술» : LegalTerm .technologyTransfer :=
  ⟨"기술", "제2조제1호", "\"기술\"이란 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 「특허법」 등 관련 법률에 따라 등록 또는 출원(出願)된 특허, 실용신안(實用新案), 디자인, 반도체집적회로의 배치설계 및 소프트웨어 등 지식재산\n나. 가목의 기술이 집적된 자본재(資本財)\n다. 가목 또는 나목의 기술에 관한 정보\n라. 그 밖에 가목부터 다목까지에 준하는 것으로서 대통령령으로 정하는 것"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«기술이전» : LegalTerm .technologyTransfer :=
  ⟨"기술이전", "제2조제2호", "\"기술이전\"이란 양도, 실시권 허락, 기술지도, 공동연구, 합작투자 또는 인수ㆍ합병 등의 방법으로 기술이 기술보유자(해당 기술을 처분할 권한이 있는 자를 포함한다)로부터 그 외의 자에게 이전되는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«사업화» : LegalTerm .technologyTransfer :=
  ⟨"사업화", "제2조제3호", "\"사업화\"란 기술을 이용하여 제품을 개발ㆍ생산 또는 판매하거나 그 과정의 관련 기술을 향상시키는 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«기술평가» : LegalTerm .technologyTransfer :=
  ⟨"기술평가", "제2조제4호", "\"기술평가\"란 사업화를 통하여 발생할 수 있는 기술의 경제적 가치를 가액(價額)ㆍ등급 또는 점수 등으로 표현하는 것을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«공공기술» : LegalTerm .technologyTransfer :=
  ⟨"공공기술", "제2조제5호", "\"공공기술\"이란 기술의 소유권ㆍ실시권 또는 이용권 등이 공공연구기관에 귀속된 기술을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«공공연구기관» : LegalTerm .technologyTransfer :=
  ⟨"공공연구기관", "제2조제6호", "\"공공연구기관\"이란 다음 각 목의 기관을 말한다.\n가. 국공립 연구기관\n나. 「과학기술분야 정부출연연구기관 등의 설립ㆍ운영 및 육성에 관한 법률」 제8조제1항에 따라 설립된 정부출연연구기관\n다. 「특정연구기관 육성법」 제2조를 적용받는 특정연구기관\n라. 「고등교육법」 제2조에 따른 학교\n마. 그 밖에 「민법」 또는 다른 법률에 따라 설립된 연구개발과 관련된 법인ㆍ단체로서 기술의 이전 및 사업화(이하 \"기술이전ㆍ사업화\"라 한다)를 촉진하기 위하여 대통령령으로 정한 기관"⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«관계중앙행정기관» : LegalTerm .technologyTransfer :=
  ⟨"관계중앙행정기관", "제2조제7호", "\"관계중앙행정기관\"이란 재정경제부, 과학기술정보통신부, 교육부, 산업통상부, 그 밖에 대통령령으로 정하는 기관을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«기술신탁관리업» : LegalTerm .technologyTransfer :=
  ⟨"기술신탁관리업", "제2조제8호", "\"기술신탁관리업\"이란 기술보유자로부터 기술과 그 사용에 관한 권리(이하 \"기술등\"이라 한다)를 신탁받아 기술등의 설정ㆍ이전, 기술료의 징수ㆍ분배, 기술의 추가개발 및 기술자산유동화 등 대통령령으로 정하는 관리업무를 수행하는 업(業)을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«기술자산유동화» : LegalTerm .technologyTransfer :=
  ⟨"기술자산유동화", "제2조제9호", "\"기술자산유동화\"란 기술등 및 기술등으로 인한 채권ㆍ지분과 그 밖의 재산권을 유동화자산으로 하는 「자산유동화에 관한 법률」 제2조제1호에 따른 자산유동화를 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«공공연구기관기술지주회사» : LegalTerm .technologyTransfer :=
  ⟨"공공연구기관기술지주회사", "제2조제10호", "\"공공연구기관기술지주회사\"(이하 \"기술지주회사\"라 한다)란 공공연구기관이 보유하고 있는 기술의 사업화를 목적으로 다른 회사의 주식(지분을 포함한다. 이하 같다)의 소유를 통하여 해당 회사의 사업을 지배하거나 관리ㆍ지원하는 것을 주된 사업으로 하는 회사로서 제21조의3에 따라 등록된 회사를 말한다. 다만, 「산업교육진흥 및 산학협력촉진에 관한 법률」 제25조에 따른 산학협력단이 보유하고 있는 기술의 사업화를 목적으로 회사를 설립하는 경우에는 제외한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«공공연구자창업» : LegalTerm .technologyTransfer :=
  ⟨"공공연구자창업", "제2조제11호", "\"공공연구자창업\"이란 공공연구기관에 소속된 연구자 또는 임직원(이하 \"연구자등\"이라 한다)이 공공기술을 활용하여 회사를 새로 설립하는 것을 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«창업기업» : LegalTerm .technologyTransfer :=
  ⟨"창업기업", "제2조제12호", "\"창업기업\"이란 공공연구기관에 소속된 연구자등이 창업한 회사로서 창업한 날부터 대통령령으로 정한 기간 이내의 회사를 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«창업자» : LegalTerm .technologyTransfer :=
  ⟨"창업자", "제2조제13호", "\"창업자\"란 공공연구기관 소속 연구자등으로서 창업을 하여 창업기업의 주식을 소유한 자를 말한다."⟩

/-- 제2조제14호. 정의 선언. -/
def «정의».«예비창업자» : LegalTerm .technologyTransfer :=
  ⟨"예비창업자", "제2조제14호", "\"예비창업자\"란 창업을 하려는 공공연구기관 소속 연구자등을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제2항. 기술이전ㆍ사업화 정보의 등록 및 제공 촉진 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제7조제2항. 기술이전ㆍ사업화 정보의 등록 및 제공 촉진 중 ‘6개월 이내’. -/
abbrev bound7p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제10조제3항. 기술거래기관의 지정ㆍ취소 및 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제10조제3항제3호. 기술거래기관의 지정ㆍ취소 및 지원 중 ‘3회 이상’. -/
abbrev bound10p3i3 (times : Nat) : Prop :=
  times ≥ 3

/-- 제11조제4항. 공공연구기관의 기술이전ㆍ사업화 전담조직 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제12조의2제2항. 사업화 전문회사의 지정 및 지정취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem12s2p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제12조의2제2항제3호. 사업화 전문회사의 지정 및 지정취소 중 ‘3회 이상’. -/
abbrev bound12s2p2i3 (times : Nat) : Prop :=
  times ≥ 3

/-- 제14조제4항. 기술거래사의 등록ㆍ육성 및 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조의2제2항. 기술이전ㆍ사업화 촉진사업의 수행기관 중 각 호의 결합(어느 하나). -/
abbrev anyItem15s2p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제19조제3항. 공공기술의 이전ㆍ사업화 촉진 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제21조의4제2항. 출자회사의 설립 등 중 ‘100분의 10 이상’. -/
abbrev ratio21s4p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제21조의6. 기술지주회사의 등록취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem21s6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조의4제1항. 공공연구기관 소속 연구자등의 휴직ㆍ겸임ㆍ겸직 허용 등 중 ‘7년 이내’. -/
abbrev bound25s4p1 (years : Nat) : Prop :=
  years ≤ 7

/-- 제25조의4제3항. 공공연구기관 소속 연구자등의 휴직ㆍ겸임ㆍ겸직 허용 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25s4p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제29조제1항. 기술이전ㆍ사업화 추진비용의 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제35조제3항. 기술평가기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제35조제3항제3호. 기술평가기관의 지정 등 중 ‘3회 이상’. -/
abbrev bound35p3i3 (times : Nat) : Prop :=
  times ≥ 3

/-- 제35조의2제2항. 기술신탁관리업의 허가 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem35s2p2 (item2 item3 item4 item5 : Prop) : Prop :=
  item2 ∨ item3 ∨ item4 ∨ item5

/-- 제35조의2제3항. 기술신탁관리업의 허가 등 중 ‘5일 이내’. -/
abbrev bound35s2p3 (days : Nat) : Prop :=
  days ≤ 5

/-- 제35조의2제4항. 기술신탁관리업의 허가 등 중 ‘20일 이내’. -/
abbrev bound35s2p4 (days : Nat) : Prop :=
  days ≤ 20

/-- 제35조의2제5항. 기술신탁관리업의 허가 등 중 ‘10일 이내’. -/
abbrev bound35s2p5 (days : Nat) : Prop :=
  days ≤ 10

/-- 제35조의7제1항. 허가취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem35s7p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제35조의7제1항. 허가취소 등 중 ‘6개월 이내’. -/
abbrev bound35s7p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제35조의7제1항제2호. 허가취소 등 중 ‘3개월 이내’. -/
abbrev bound35s7p1i2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제35조의8제1항. 과징금처분 중 ‘5천만원 이하’(원 단위). -/
abbrev amount35s8p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제37조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem37 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제41조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound41p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제41조제1항. 벌칙 중 ‘2억원 이하’(원 단위). -/
abbrev amount41p1 (won : Nat) : Prop :=
  won ≤ 200000000

/-- 제41조제2항. 벌칙 중 ‘5년 이하’. -/
abbrev bound41p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제41조제2항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount41p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제41조제3항. 벌칙 중 ‘3년 이하’. -/
abbrev bound41p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제41조제3항. 벌칙 중 ‘2억원 이하’(원 단위). -/
abbrev amount41p3 (won : Nat) : Prop :=
  won ≤ 200000000

/-- 제41조제4항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제41조제4항. 벌칙 중 ‘3년 이하’. -/
abbrev bound41p4 (years : Nat) : Prop :=
  years ≤ 3

/-- 제41조제4항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount41p4 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제42조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare42 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

end KoreanLaw.TechnologyTransfer
