import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 장애인활동 지원에 관한 법률 -/

namespace KoreanLaw.IndependentLiving

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«장애인» : LegalTerm .independentLiving :=
  ⟨"장애인", "제2조제1호", "“장애인”이란 「장애인복지법」 제2조에 따른 장애인을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«활동지원급여» : LegalTerm .independentLiving :=
  ⟨"활동지원급여", "제2조제2호", "“활동지원급여”란 수급자에게 제공되는 제16조제1항에 따른 활동보조, 방문목욕, 방문간호 등의 서비스를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«수급자» : LegalTerm .independentLiving :=
  ⟨"수급자", "제2조제3호", "“수급자”란 제9조제2항에 따라 수급자로 인정되어 활동지원급여를 받을 예정이거나 받고 있는 사람을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«활동지원사업» : LegalTerm .independentLiving :=
  ⟨"활동지원사업", "제2조제4호", "“활동지원사업”이란 국가와 지방자치단체가 이 법에 따라 수행하는 활동지원급여에 관한 사업을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«부양의무자» : LegalTerm .independentLiving :=
  ⟨"부양의무자", "제2조제5호", "“부양의무자”란 수급자(제6조제1항에 따른 신청인을 포함한다. 이하 이 호에서 같다)를 부양할 책임이 있는 사람으로서 수급자의 1촌 이내 직계 혈족 또는 수급자의 배우자 및 그 밖에 수급자의 생계를 책임지는 대통령령으로 정하는 사람을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«활동지원기관» : LegalTerm .independentLiving :=
  ⟨"활동지원기관", "제2조제6호", "“활동지원기관”이란 제20조에 따라 지정을 받은 기관으로서 수급자에게 활동지원급여를 제공하는 기관을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«활동지원인력» : LegalTerm .independentLiving :=
  ⟨"활동지원인력", "제2조제7호", "“활동지원인력”이란 활동지원기관에 소속되어 수급자에 대한 활동지원급여를 수행하는 사람을 말한다."⟩

/-- 제8조제1항. 설치 선언. -/
def «설치».«장애인활동지원 수급자격심의위원회» : Institution .independentLiving :=
  ⟨"장애인활동지원 수급자격심의위원회", "제8조제1항", .optional, "활동지원급여의 수급자격(이하 “수급자격”이라 한다) 인정 및 활동지원등급 등을 심의하기 위하여 특별자치시ㆍ특별자치도ㆍ시ㆍ군ㆍ구(자치구를 말한다. 이하 같다)에 장애인활동지원 수급자격심의위원회(이하 “수급자격심의위원회”라 한다)를 둘 수 있다."⟩

/-- 제8조제2항. 설치 선언. -/
def «설치».«수급자격심의위원회» : Institution .independentLiving :=
  ⟨"수급자격심의위원회", "제8조제2항", .optional, "수급자격심의위원회는 특별자치시ㆍ특별자치도ㆍ시ㆍ군ㆍ구 단위로 설치하되, 등록 장애인 수 등을 고려하여 하나의 특별자치시ㆍ특별자치도ㆍ시ㆍ군ㆍ구에 둘 이상의 수급자격심의위원회를 설치하거나 둘 이상의 특별자치시ㆍ특별자치도ㆍ시ㆍ군ㆍ구를 통합하여 하나의 수급자격심의위원회를 설치할 수 있다."⟩

/-- 제22조의2제1항. 설치 선언. -/
def «설치».«운영위원회» : Institution .independentLiving :=
  ⟨"운영위원회", "제22조의2제1항", .qualified, "활동지원기관의 장은 활동지원기관의 운영에 관한 다음 각 호의 사항을 심의하기 위하여 활동지원기관에 운영위원회를 두어야 한다. 다만, 보건복지부령으로 정하는 경우에는 복수의 활동지원기관에 대하여 공동으로 운영위원회를 둘 수 있다.\n1. 활동지원기관 운영계획의 수립ㆍ평가에 관한 사항\n2. 활동지원 사업비 운영에 관한 사항\n3. 활동지원인력 등 활동지원기관 종사자의 근무환경 개선에 관한 사항\n4. 수급자 및 활동지원인력의 고충 처리 등에 관한 사항\n5. 활동지원인력 등 활동지원기관 종사자와 수급자의 인권보호 및 권익증진에 관한 사항\n6. 활동지원기관과 지역사회의 협력에 관한 사항\n7. 그 밖에 활동지원기관의 장이 운영위원회의 회의에 부치는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제8조제3항. 수급자격심의위원회 인원 상한과 위원 중 위원장 한 명 호선. -/
abbrev committee (members chairs : Nat) (electedFromMembers : Prop) : Prop :=
  chairs = 1 ∧ chairs ≤ members ∧ members ≤ 9 ∧ electedFromMembers

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제2항. 국가와 지방자치단체의 책무 중 ‘매년’의 주기. -/
abbrev annual3p2 (years : Nat) : Prop :=
  years = 1

/-- 제3조의2제1항. 실태조사 중 ‘3년마다’. -/
abbrev cycle3s2p1 (years : Nat) : Prop :=
  years = 3

/-- 제8조제3항. 장애인활동지원 수급자격심의위원회 중 ‘9명 이내’. -/
abbrev bound8p3 (people : Nat) : Prop :=
  people ≤ 9

/-- 제10조제1항. 수급자격 심의 기간 중 ‘30일 이내’. -/
abbrev bound10p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제12조제1항. 수급자격의 유효기간 중 ‘1년 이상’. -/
abbrev bound12p1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제12조의2. 수급자격의 상실 중 각 호의 결합(어느 하나). -/
abbrev anyItem12s2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제16조제2항. 활동지원급여의 종류 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조제1항. 활동지원급여의 중단 또는 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제19조제3항. 활동지원급여의 중단 또는 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조의2제1항. 활동지원 응급안전서비스 제공 중 각 호의 결합(어느 하나). -/
abbrev anyItem19s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조의2제1항제2호. 활동지원 응급안전서비스 제공 중 ‘18세 이하’. -/
abbrev bound19s2p1i2 (age : Nat) : Prop :=
  age ≤ 18

/-- 제19조의2제1항제2호. 활동지원 응급안전서비스 제공 중 ‘65세 이상’. -/
abbrev bound19s2p1i2n2 (age : Nat) : Prop :=
  age ≥ 65

/-- 제22조의2제2항. 활동지원기관 운영위원회의 설치ㆍ운영 중 각 호의 결합(어느 하나). -/
abbrev anyItem22s2p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제24조제1항. 활동지원기관 지정의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제24조제2항. 활동지원기관 지정의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제24조제2항제3호. 활동지원기관 지정의 취소 등 중 ‘3회 이상’. -/
abbrev bound24p2i3 (times : Nat) : Prop :=
  times ≥ 3

/-- 제24조의2제1항. 과징금의 부과 등 중 ‘5천만원 이하’(원 단위). -/
abbrev amount24s2p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제24조의2제2항. 과징금의 부과 등 중 ‘5배 이하’. -/
abbrev bound24s2p2 (multiple : Nat) : Prop :=
  multiple ≤ 5

/-- 제25조제2항. 활동지원급여의 관리ㆍ평가 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조제2항제1호. 활동지원급여의 관리ㆍ평가 중 ‘1년 미만’. -/
abbrev bound25p2i1 (years : Nat) : Prop :=
  years < 1

/-- 제28조제2항. 활동지원사교육기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제28조제2항제3호. 활동지원사교육기관의 지정 등 중 ‘1년 이상’. -/
abbrev bound28p2i3 (years : Nat) : Prop :=
  years ≥ 1

/-- 제29조. 활동지원인력의 결격 사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem29 (item1 item2 item3 item4 item4s2 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5 ∨ item6 ∨ item7

/-- 제29조의2제2항. 결격사유 확인을 위한 범죄경력조회 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation29s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제30조제1항. 활동지원인력의 자격 취소 및 자격 정지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제30조제1항제4호. 활동지원인력의 자격 취소 및 자격 정지 등 중 ‘3회 이상’. -/
abbrev bound30p1i4 (times : Nat) : Prop :=
  times ≥ 3

/-- 제30조제2항. 활동지원인력의 자격 취소 및 자격 정지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제33조제3항. 본인부담금 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제35조제1항. 부당지급급여의 징수 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제35조제4항. 부당지급급여의 징수 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제36조제1항. 이의신청 중 ‘90일 이내’. -/
abbrev bound36p1 (days : Nat) : Prop :=
  days ≤ 90

/-- 제36조제4항. 이의신청 중 ‘90일 이내’. -/
abbrev bound36p4 (days : Nat) : Prop :=
  days ≤ 90

/-- 제42조제2항. 자료의 제출 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제43조제1항. 질문 및 검사 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제45조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem45 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제47조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem47p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제47조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound47p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제47조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount47p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제47조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem47p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제47조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound47p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제47조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount47p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제47조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem47p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제47조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound47p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제47조제3항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount47p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제48조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare48 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제49조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p1 (item2 item3 item4 item5 : Prop) : Prop :=
  item2 ∨ item3 ∨ item4 ∨ item5

/-- 제49조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount49p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.IndependentLiving
