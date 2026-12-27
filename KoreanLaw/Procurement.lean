import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 조달사업에 관한 법률 -/

namespace KoreanLaw.Procurement

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«조달물자» : LegalTerm .procurement :=
  ⟨"조달물자", "제2조제1호", "“조달물자”란 수요물자와 비축물자(備蓄物資)를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«수요물자» : LegalTerm .procurement :=
  ⟨"수요물자", "제2조제2호", "“수요물자”란 수요기관에 필요한 물자로서 대통령령으로 정하는 물자를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«비축물자» : LegalTerm .procurement :=
  ⟨"비축물자", "제2조제3호", "“비축물자”란 장단기(長短期)의 원활한 물자수급과 물가안정, 재난ㆍ국가위기 등 비상시 대비를 위하여 정부가 단독으로 또는 정부와 민간이 협력하여 비축하거나 공급하는 원자재, 시설자재 및 생활필수품으로서 대통령령으로 정하는 물자를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«안전관리물자» : LegalTerm .procurement :=
  ⟨"안전관리물자", "제2조제4호", "“안전관리물자”란 국민의 생활안전, 생명보호, 보건위생과 관련된 조달물자로서 조달청장이 지정ㆍ고시하는 물자를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«수요기관» : LegalTerm .procurement :=
  ⟨"수요기관", "제2조제5호", "“수요기관”이란 조달물자, 공사 계약의 체결 또는 시설물의 관리가 필요한 다음 각 목의 기관을 말한다.\n가. 「국가재정법」 제6조에 따른 독립기관 및 중앙관서(이하 “국가기관”이라 한다)\n나. 「지방자치법」 제2조에 따른 지방자치단체(이하 “지방자치단체”라 한다)\n다. 그 밖에 대통령령으로 정하는 기관"⟩

/-- 제5조제1항. 설치 선언. -/
def «설치».«조달정책심의위원회» : Institution .procurement :=
  ⟨"조달정책심의위원회", "제5조제1항", .required, "조달정책에 관한 다음 각 호의 사항을 심의하기 위하여 재정경제부장관 소속으로 조달정책심의위원회(이하 “위원회”라 한다)를 둔다.\n1. 공공조달과 관련된 중장기적인 정책 및 제도의 마련\n2. 공공서비스 향상과 기술혁신을 위한 공공수요 발굴 및 구매 대상 선정에 관한 사항\n3. 공공조달과 관련된 성과관리 및 평가 등에 관한 사항\n4. 제27조의2에 따른 혁신제품 지원센터의 운영 등에 관한 사항\n5. 그 밖에 조달정책 업무를 원활하게 수행할 수 있도록 하기 위하여 위원장이 위원회의 회의에 부치는 사항"⟩

/-- 제5조제4항. 설치 선언. -/
def «설치».«분과위원회» : Institution .procurement :=
  ⟨"분과위원회", "제5조제4항", .optional, "위원회를 효율적으로 운영하기 위하여 위원회에 공공수요발굴위원회 등 분야별 분과위원회를 둘 수 있다. 이 경우 분과위원회의 심의는 위원회의 심의로 본다."⟩

/-- 제5조제5항. 설치 선언. -/
def «설치».«실무위원회» : Institution .procurement :=
  ⟨"실무위원회", "제5조제5항", .optional, "위원회 및 분과위원회에 그 업무를 지원하기 위하여 실무위원회를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제2항. 조달정책심의위원회 중 ‘20명 이내’. -/
abbrev bound5p2 (people : Nat) : Prop :=
  people ≤ 20

/-- 제8조제1항. 조달의 날 중 ‘매년’의 주기. -/
abbrev annual8p1 (years : Nat) : Prop :=
  years = 1

/-- 제9조제3항. 조달통계 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation9p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제12조제2항. 제3자를 위한 단가계약 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조제1항. 다수공급자계약 중 ‘2인 이상’. -/
abbrev bound13p1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제16조제3항. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제20조. 품질관리의 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem20 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조제1항. 불공정 조달행위의 조사 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제22조제1항. 거래정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제22조제1항. 거래정지 중 ‘2년 이내’. -/
abbrev bound22p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제24조. 수요기관 조달업무의 지원 및 대행 중 각 호의 결합(어느 하나). -/
abbrev anyItem24 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제26조제1항. 우수조달물품등의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제27조의2제3항. 혁신제품 지원센터 중 각 호의 결합(어느 하나). -/
abbrev anyItem27s2p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제27조의2제3항. 혁신제품 지원센터 중 ‘6개월 이내’. -/
abbrev bound27s2p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제29조제4항. 비축물자 구매 및 공급 등 중 ‘2년 이내’. -/
abbrev bound29p4 (years : Nat) : Prop :=
  years ≤ 2

/-- 제33조제6항. 시설관리 등의 위탁 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p6 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제33조제6항. 시설관리 등의 위탁 중 ‘1개월 이상’. -/
abbrev bound33p6 (months : Nat) : Prop :=
  months ≥ 1

/-- 제33조제6항. 시설관리 등의 위탁 중 ‘1년 이하’. -/
abbrev bound33p6n2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제34조. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem34 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제35조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제35조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount35p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제35조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제35조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount35p2 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.Procurement
