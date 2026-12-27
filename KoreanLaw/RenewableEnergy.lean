import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 재생에너지 개발ㆍ이용ㆍ보급 촉진법 -/

namespace KoreanLaw.RenewableEnergy

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제2호. 정의 선언. -/
def «정의».«재생에너지» : LegalTerm .renewableEnergy :=
  ⟨"재생에너지", "제2조제2호", "“재생에너지”란 햇빛ㆍ물ㆍ지열(地熱)ㆍ강수(降水)ㆍ생물유기체 등을 포함하는 재생 가능한 에너지를 변환시켜 이용하는 에너지로서 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 태양에너지\n나. 풍력\n다. 수력\n라. 해양에너지\n마. 지열에너지\n바. 생물자원을 변환시켜 이용하는 바이오에너지로서 대통령령으로 정하는 기준 및 범위에 해당하는 에너지\n사. 폐기물에너지(비재생폐기물로부터 생산된 것은 제외한다)로서 대통령령으로 정하는 기준 및 범위에 해당하는 에너지\n아. 그 밖에 석유ㆍ석탄ㆍ원자력 또는 천연가스가 아닌 에너지로서 대통령령으로 정하는 에너지"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«재생에너지 설비» : LegalTerm .renewableEnergy :=
  ⟨"재생에너지 설비", "제2조제3호", "“재생에너지 설비”란 재생에너지를 생산 또는 이용하거나 재생에너지의 전력계통 연계조건을 개선하기 위한 설비로서 기후에너지환경부령으로 정하는 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«재생에너지 발전» : LegalTerm .renewableEnergy :=
  ⟨"재생에너지 발전", "제2조제4호", "“재생에너지 발전”이란 재생에너지를 이용하여 전기를 생산하는 것을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«재생에너지 발전사업자» : LegalTerm .renewableEnergy :=
  ⟨"재생에너지 발전사업자", "제2조제5호", "“재생에너지 발전사업자”란 「전기사업법」 제2조제4호에 따른 발전사업자 또는 같은 조 제19호에 따른 자가용전기설비를 설치한 자로서 재생에너지 발전을 하는 사업자를 말한다."⟩

/-- 제8조제1항. 설치 선언. -/
def «설치».«재생에너지정책심의회» : Institution .renewableEnergy :=
  ⟨"재생에너지정책심의회", "제8조제1항", .required, "재생에너지의 기술개발 및 이용ㆍ보급에 관한 중요 사항을 심의하기 위하여 기후에너지환경부에 재생에너지정책심의회(이하 “심의회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 기본계획의 수립. 5년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제5조제2항. 기본계획의 수립 중 ‘10년 이상’. -/
abbrev bound5p2 (years : Nat) : Prop :=
  years ≥ 10

/-- 제6조제1항. 연차별 실행계획 중 ‘매년’의 주기. -/
abbrev annual6p1 (years : Nat) : Prop :=
  years = 1

/-- 제11조제1항. 사업의 실시 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제12조제2항. 재생에너지사업에의 투자권고 및 재생에너지 이용의무화 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제12조의5제1항. 재생에너지 공급의무화 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12s5p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제12조의8제1항. 공급인증기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12s8p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제12조의9제4항. 공급인증기관의 업무 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12s9p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제12조의10제1항. 공급인증기관 지정의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12s10p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제12조의10제1항. 공급인증기관 지정의 취소 등 중 ‘1년 이내’. -/
abbrev bound12s10p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제12조의10제2항. 공급인증기관 지정의 취소 등 중 ‘5천만원 이하’(원 단위). -/
abbrev amount12s10p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제18조제1항. 지원 중단 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조제2항. 지원 중단 등 중 ‘30일 이내’. -/
abbrev bound18p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제21조제2항. 재생에너지 설비 및 그 부품의 공용화 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제23조의4제1항. 관리기관의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem23s4p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제23조의5제5항. 관리기관의 업무 중 각 호의 결합(어느 하나). -/
abbrev anyItem23s5p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제23조의6제1항. 관리기관의 지정 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23s6p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제23조의6제1항. 관리기관의 지정 취소 등 중 ‘1년 이내’. -/
abbrev bound23s6p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제23조의6제2항. 관리기관의 지정 취소 등 중 ‘5천만원 이하’(원 단위). -/
abbrev amount23s6p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제26조제3항. 국유재산ㆍ공유재산의 임대 등 중 ‘10년 이내’. -/
abbrev bound26p3 (years : Nat) : Prop :=
  years ≤ 10

/-- 제26조제3항. 국유재산ㆍ공유재산의 임대 등 중 ‘10년 이내’. -/
abbrev bound26p3n2 (years : Nat) : Prop :=
  years ≤ 10

/-- 제26조제4항. 국유재산ㆍ공유재산의 임대 등 중 ‘2년 이내’. -/
abbrev bound26p4 (years : Nat) : Prop :=
  years ≤ 2

/-- 제27조의2제1항. 재생에너지 발전사업에 대한 주민 참여 중 각 호의 결합(어느 하나). -/
abbrev anyItem27s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제27조의3제1항. 재생에너지 발전설비의 이격거리 중 각 호의 결합(어느 하나). -/
abbrev anyItem27s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제27조의3제3항. 재생에너지 발전설비의 이격거리 중 각 호의 결합(어느 하나). -/
abbrev anyItem27s3p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제30조의4제1항. 재생에너지 설비에 대한 사후관리 중 ‘매년’의 주기. -/
abbrev annual30s4p1 (years : Nat) : Prop :=
  years = 1

/-- 제30조의4제3항. 재생에너지 설비에 대한 사후관리 중 ‘1회 이상’. -/
abbrev bound30s4p3 (times : Nat) : Prop :=
  times ≥ 1

/-- 제34조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound34p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제34조제1항. 벌칙 중 ‘3배 이하’. -/
abbrev bound34p1n2 (multiple : Nat) : Prop :=
  multiple ≤ 3

/-- 제34조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound34p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제34조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount34p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제34조제3항. 벌칙 중 ‘2년 이하’. -/
abbrev bound34p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제34조제3항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount34p3 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제35조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p1 (item4 item5 : Prop) : Prop :=
  item4 ∨ item5

/-- 제35조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount35p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.RenewableEnergy
