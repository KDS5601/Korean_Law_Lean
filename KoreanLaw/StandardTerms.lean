import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 약관의 규제에 관한 법률 -/

namespace KoreanLaw.StandardTerms

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«약관» : LegalTerm .standardTerms :=
  ⟨"약관", "제2조제1호", "“약관”이란 그 명칭이나 형태 또는 범위에 상관없이 계약의 한쪽 당사자가 여러 명의 상대방과 계약을 체결하기 위하여 일정한 형식으로 미리 마련한 계약의 내용을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«사업자» : LegalTerm .standardTerms :=
  ⟨"사업자", "제2조제2호", "“사업자”란 계약의 한쪽 당사자로서 상대 당사자에게 약관을 계약의 내용으로 할 것을 제안하는 자를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«고객» : LegalTerm .standardTerms :=
  ⟨"고객", "제2조제3호", "“고객”이란 계약의 한쪽 당사자로서 사업자로부터 약관을 계약의 내용으로 할 것을 제안받은 자를 말한다."⟩

/-- 제24조제1항. 설치 선언. -/
def «설치».«약관 분쟁조정협의회» : Institution .standardTerms :=
  ⟨"약관 분쟁조정협의회", "제24조제1항", .required, "제17조를 위반한 약관 또는 이와 비슷한 유형의 약관으로서 대통령령으로 정하는 약관과 관련된 분쟁을 조정하기 위하여 「독점규제 및 공정거래에 관한 법률」 제72조제1항에 따른 한국공정거래조정원(이하 “조정원”이라 한다)에 약관 분쟁조정협의회(이하 “협의회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조. 사업자와 고객이 약관과 다르게 합의한 사항의 우선 적용. -/
abbrev priority (differentAgreement agreementPrevails : Prop) : Prop :=
  differentAgreement → agreementPrevails

/-- 제5조제2항. 뜻이 불분명한 약관의 고객 유리 해석. -/
abbrev ambiguity (clear favorableToCustomer : Prop) : Prop :=
  ¬clear → favorableToCustomer

/-- 제6조제1항. 신의성실의 원칙을 위반해 공정성을 잃은 약관의 효력. -/
abbrev unfairTerm (badFaith unfair valid : Prop) : Prop :=
  badFaith ∧ unfair → ¬valid

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제2항. 일반원칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제7조. 면책조항의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem7 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제9조. 계약의 해제ㆍ해지 중 각 호의 결합(어느 하나). -/
abbrev anyItem9 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제10조. 채무의 이행 중 각 호의 결합(어느 하나). -/
abbrev anyItem10 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조. 고객의 권익 보호 중 각 호의 결합(어느 하나). -/
abbrev anyItem11 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제12조. 의사표시의 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem12 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제14조. 소송 제기의 금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조의2제2항. 시정 조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem17s2p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제19조의3제3항. 표준약관 중 각 호의 결합(어느 하나). -/
abbrev anyItem19s3p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조의3제4항. 표준약관 중 ‘4개월 이내’. -/
abbrev bound19s3p4 (months : Nat) : Prop :=
  months ≤ 4

/-- 제20조제1항. 조사 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제24조제5항. 약관 분쟁조정협의회의 설치 및 구성 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제25조제3항. 협의회의 회의 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes25p3 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제26조제1항. 협의회 위원의 제척ㆍ기피ㆍ회피 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제27조의2제4항. 조정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem27s2p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제30조제2항. 적용 범위 중 다른 법률의 특별 규정이 없는 경우. -/
abbrev application30p2 (withinScope specialRule applies : Prop) : Prop :=
  withinScope ∧ ¬specialRule → applies

/-- 제32조. 벌칙 중 ‘2년 이하’. -/
abbrev bound32 (years : Nat) : Prop :=
  years ≤ 2

/-- 제32조. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount32 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제33조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare33 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제34조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제34조제1항. 과태료 중 ‘5천만원 이하’(원 단위). -/
abbrev amount34p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제34조제2항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount34p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제34조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제34조제3항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount34p3 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제34조제4항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount34p4 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.StandardTerms
