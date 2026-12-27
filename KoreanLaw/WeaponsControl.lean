import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 화학무기ㆍ생물무기의 금지와 특정화학물질ㆍ생물작용제 등의 제조ㆍ수출입 규제 등에 관한 법률 -/

namespace KoreanLaw.WeaponsControl

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«화학무기» : LegalTerm .weaponsControl :=
  ⟨"화학무기", "제2조제1호", "\"화학무기\"란 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 독성화학물질 및 그 원료물질. 다만, 「화학무기의 개발ㆍ생산ㆍ비축ㆍ사용 금지 및 폐기에 관한 협약」(이하 \"화학무기금지협약\"이라 한다)에서 금지하지 아니한 목적으로 사용하는 경우는 제외한다.\n나. 가목에 규정된 독성화학물질의 독성이 사망 또는 그 밖의 상해(傷害)를 일으키도록 특별히 설계된 탄약 및 장치\n다. 나목에 규정된 탄약 및 장치를 사용하기 위한 목적으로 특별히 설계된 장비 및 운반수단"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«화학무기금지협약에서 금지하지 아니한 목적» : LegalTerm .weaponsControl :=
  ⟨"화학무기금지협약에서 금지하지 아니한 목적", "제2조제2호", "\"화학무기금지협약에서 금지하지 아니한 목적\"이란 다음 각 목의 어느 하나에 해당하는 목적을 말한다.\n가. 공업ㆍ농업ㆍ의료ㆍ제약ㆍ연구 또는 그 밖의 평화적 목적\n나. 독성화학물질과 화학무기로부터 사람의 생명ㆍ신체와 환경을 보호하는 데에 직접적으로 관련된 목적\n다. 화학무기의 사용과 관련되지 아니하고 전투수단으로 화학물질의 독성 사용에 의존하지 아니하는 군사적 목적\n라. 폭동 진압에 관한 법령의 집행 목적. 이 경우 폭동 진압에 사용할 수 있는 물질은 특정화학물질에 해당되지 아니하는 화학물질로서 급속하게 인체의 감각기관에 자극을 주거나 신체의 무력화를 일으켰다가 짧은 시간 내에 그 효과가 사라지는 것으로 한정한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«독성화학물질» : LegalTerm .weaponsControl :=
  ⟨"독성화학물질", "제2조제3호", "\"독성화학물질\"이란 생명체에 대한 화학작용을 통하여 인간 또는 동물에게 사망, 일시적 무능화 또는 영구적 상해를 일으킬 수 있는 모든 화학물질을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«원료물질» : LegalTerm .weaponsControl :=
  ⟨"원료물질", "제2조제4호", "\"원료물질\"이란 독성화학물질의 제조단계에 투입되는 화학물질을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«특정화학물질» : LegalTerm .weaponsControl :=
  ⟨"특정화학물질", "제2조제5호", "\"특정화학물질\"이란 화학무기 제조에 이용할 수 있는 물질로서 별표의 1종ㆍ2종 및 3종 화학물질을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«단일유기화학물질» : LegalTerm .weaponsControl :=
  ⟨"단일유기화학물질", "제2조제6호", "\"단일유기화학물질\"이란 화학명, 구조식(構造式) 및 화학색인정보등록번호에 의하여 확인될 수 있는 탄소화합물로 이루어진 모든 화학합성물로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«생물무기» : LegalTerm .weaponsControl :=
  ⟨"생물무기", "제2조제7호", "\"생물무기\"란 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 생물작용제 또는 독소. 다만, 질병의 예방과 치료, 그 밖의 평화적 목적으로 사용되는 경우는 제외한다.\n나. 가목에 규정된 생물작용제 또는 독소의 충전과 사용을 위한 목적으로 설계된 장비와 운반수단"⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«생물작용제» : LegalTerm .weaponsControl :=
  ⟨"생물작용제", "제2조제8호", "\"생물작용제\"란 자연적으로 존재하거나 유전자를 변형하여 만들어져 인간이나 동식물에 사망, 고사(枯死), 질병, 일시적 무능화나 영구적 상해를 일으키는 미생물 또는 바이러스로서 대통령령으로 정하는 물질을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«독소» : LegalTerm .weaponsControl :=
  ⟨"독소", "제2조제9호", "\"독소\"란 생물체가 만드는 물질 중 인간이나 동식물에 사망, 고사, 질병, 일시적 무능화나 영구적 상해를 일으키는 것으로서 대통령령으로 정하는 물질을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«제조» : LegalTerm .weaponsControl :=
  ⟨"제조", "제2조제10호", "\"제조\"란 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 화학물질을 그 사용 목적에 따라 화학반응시킴으로써 다른 화학물질을 생성(일시적 생성을 포함한다)하는 것\n나. 생물작용제 또는 독소를 배양ㆍ추출ㆍ합성하거나 독소를 생성하는 생물체 또는 생물작용제의 유전자를 변형하는 것"⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«가공» : LegalTerm .weaponsControl :=
  ⟨"가공", "제2조제11호", "\"가공\"이란 하나의 화학물질이 다른 화학물질로 변화되지 아니하는 상태에서 이루어지는 조제(調製)ㆍ추출 또는 정제(精製) 등의 물리적 공정(工程)을 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«소비» : LegalTerm .weaponsControl :=
  ⟨"소비", "제2조제12호", "\"소비\"란 화학물질의 사용 결과 화학반응을 통하여 본래의 화학물질과는 다른 화학물질로 변화되는 것을 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«국제기구» : LegalTerm .weaponsControl :=
  ⟨"국제기구", "제2조제13호", "\"국제기구\"란 화학무기금지협약 제8조에 따라 설립되는 화학무기금지기구를 말한다."⟩

/-- 제2조제14호. 정의 선언. -/
def «정의».«국제사찰» : LegalTerm .weaponsControl :=
  ⟨"국제사찰", "제2조제14호", "\"국제사찰\"이란 화학무기금지협약에 따른 국제기구의 기술사무국이 시행하는 사찰(査察)을 말한다."⟩

/-- 제2조제15호. 정의 선언. -/
def «정의».«시설협정» : LegalTerm .weaponsControl :=
  ⟨"시설협정", "제2조제15호", "\"시설협정\"이란 우리나라와 국제기구 간에 국제사찰대상시설에 적용될 사찰에 관하여 체결하는 협정을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제18조의2제2항. 월 단위로 정하는 경우의 정기검사 위임 한도. -/
abbrev inspection (byDecree : Prop) (months : Nat) : Prop :=
  byDecree ∧ 0 < months ∧ months ≤ 24

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem6 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제7조제1항. 지위승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제7조제1항. 지위승계 중 ‘30일 이내’. -/
abbrev bound7p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제8조제1항. 1종화학물질의 제조허가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 item17 item18 item19 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16 ∨ item17 ∨ item18 ∨ item19

/-- 제8조제1항. 1종화학물질의 제조허가의 취소 등 중 ‘3개월 이내’. -/
abbrev bound8p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제8조제2항. 1종화학물질의 제조허가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제8조의2제1항. 생물작용제등의 제조정지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8s2p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 item17 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16 ∨ item17

/-- 제8조의2제1항. 생물작용제등의 제조정지 등 중 ‘3개월 이내’. -/
abbrev bound8s2p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제10조제1항. 폐기 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조제1항. 폐기 중 ‘3개월 이내’. -/
abbrev bound10p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제10조제2항. 폐기 중 ‘3개월 이내’. -/
abbrev bound10p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제12조제6항. 수입규제 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조제3항. 국제사찰에 대한 조치 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation15p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제18조의2제3항. 정기검사 및 수시검사 중 각 호의 결합(어느 하나). -/
abbrev anyItem18s2p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조제1항. 벌칙 중 ‘5년 이상’. -/
abbrev bound25p1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제25조제1항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount25p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제25조제2항. 벌칙 중 ‘7년 이상’. -/
abbrev bound25p2 (years : Nat) : Prop :=
  years ≥ 7

/-- 제26조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제26조제1항. 벌칙 중 ‘7년 이하’. -/
abbrev bound26p1 (years : Nat) : Prop :=
  years ≤ 7

/-- 제26조제1항. 벌칙 중 ‘7천만원 이하’(원 단위). -/
abbrev amount26p1 (won : Nat) : Prop :=
  won ≤ 70000000

/-- 제27조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem27 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제27조. 벌칙 중 ‘5년 이하’. -/
abbrev bound27 (years : Nat) : Prop :=
  years ≤ 5

/-- 제27조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount27 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제28조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem28 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제28조. 벌칙 중 ‘2년 이하’. -/
abbrev bound28 (years : Nat) : Prop :=
  years ≤ 2

/-- 제28조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount28 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제29조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare29 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제30조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제30조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount30p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제30조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount30p2 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.WeaponsControl
