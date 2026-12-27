import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 세무사법 -/

namespace KoreanLaw.TaxAgents

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제3조의2제1항. 설치 선언. -/
def «설치».«세무사자격심의위원회» : Institution .taxAgents :=
  ⟨"세무사자격심의위원회", "제3조의2제1항", .optional, "세무사 자격의 취득과 관련한 다음 각 호의 사항을 심의하기 위하여 국세청에 세무사자격심의위원회를 둘 수 있다.\n1. 세무사 자격시험 과목 등 시험에 관한 사항\n2. 시험 선발 인원의 결정\n3. 시험의 일부 면제 대상자의 요건\n4. 그 밖에 세무사 자격 취득과 관련한 중요 사항"⟩

/-- 제19조의2제1호. 정의 선언. -/
def «정의».«외국세무자문사» : LegalTerm .taxAgents :=
  ⟨"외국세무자문사", "제19조의2제1호", "“외국세무자문사”란 원자격국의 세무전문가로서 제19조의3에 따라 재정경제부장관으로부터 외국세무자문사 자격승인을 받은 사람을 말한다."⟩

/-- 제19조의2제2호. 정의 선언. -/
def «정의».«개인 외국세무자문사무소» : LegalTerm .taxAgents :=
  ⟨"개인 외국세무자문사무소", "제19조의2제2호", "“개인 외국세무자문사무소”란 외국세무자문사가 국내에서 제19조의7에 따른 업무를 수행하기 위하여 개설하는 사무소를 말한다."⟩

/-- 제19조의2제3호. 정의 선언. -/
def «정의».«외국세무법인» : LegalTerm .taxAgents :=
  ⟨"외국세무법인", "제19조의2제3호", "“외국세무법인”이란 대한민국 외의 국가에서 그 나라의 법령에 따라 설립되고 그 본점 사무소가 그 나라에 있는 세무법인 또는 이에 준하는 단체를 말한다."⟩

/-- 제19조의2제4호. 정의 선언. -/
def «정의».«법인 외국세무자문사무소» : LegalTerm .taxAgents :=
  ⟨"법인 외국세무자문사무소", "제19조의2제4호", "“법인 외국세무자문사무소”란 외국세무법인이 국내에서 제19조의7에 따른 업무를 수행하기 위하여 개설하는 사무소를 말한다."⟩

/-- 제19조의2제5호. 정의 선언. -/
def «정의».«조약등» : LegalTerm .taxAgents :=
  ⟨"조약등", "제19조의2제5호", "“조약등”이란 자유무역협정이나 그 밖에 대한민국이 외국(국가연합, 경제공동체 등 국가의 연합체를 포함한다)과 각 당사국에서의 제19조의7에 따른 외국세무업무에 관한 협약을 체결하고 효력이 발생한 모든 합의를 말한다."⟩

/-- 제19조의2제6호. 정의 선언. -/
def «정의».«원자격국» : LegalTerm .taxAgents :=
  ⟨"원자격국", "제19조의2제6호", "“원자격국”(原資格國)이란 조약등의 당사국으로서 외국세무자문사가 세무전문가의 자격을 취득한 대통령령으로 정하는 국가를 말한다. 다만, 한 국가 내에서 지역적으로 한정된 자격을 부여하는 여러 개의 주ㆍ성(省)ㆍ자치구 등이 있는 경우에는 그 국가의 법률에 따라 그 자격이 통용되는 주ㆍ성ㆍ자치구 등의 전부를 원자격국으로 본다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제16조의15제4항. 한국세무사회의 제3항 통보 내용 홈페이지 공개와 최소 기간. -/
abbrev publication (notified posted : Prop) (months : Nat) : Prop :=
  notified → posted ∧ months ≥ 3

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조. 세무사의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem4 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제5조의2제1항. 시험의 일부 면제 중 각 호의 결합(어느 하나). -/
abbrev anyItem5s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제5조의2제1항제1호. 시험의 일부 면제 중 ‘10년 이상’. -/
abbrev bound5s2p1i1 (years : Nat) : Prop :=
  years ≥ 10

/-- 제5조의2제1항제2호. 시험의 일부 면제 중 ‘10년 이상’. -/
abbrev bound5s2p1i2 (years : Nat) : Prop :=
  years ≥ 10

/-- 제5조의2제1항제2호. 시험의 일부 면제 중 ‘5년 이상’. -/
abbrev bound5s2p1i2n2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제5조의2제1항제3호. 시험의 일부 면제 중 ‘20년 이상’. -/
abbrev bound5s2p1i3 (years : Nat) : Prop :=
  years ≥ 20

/-- 제5조의2제1항제4호. 시험의 일부 면제 중 ‘10년 이상’. -/
abbrev bound5s2p1i4 (years : Nat) : Prop :=
  years ≥ 10

/-- 제5조의2제2항. 시험의 일부 면제 중 각 호의 결합(어느 하나). -/
abbrev anyItem5s2p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제5조의2제2항제1호. 시험의 일부 면제 중 ‘10년 이상’. -/
abbrev bound5s2p2i1 (years : Nat) : Prop :=
  years ≥ 10

/-- 제5조의2제2항제1호. 시험의 일부 면제 중 ‘5년 이상’. -/
abbrev bound5s2p2i1n2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제5조의2제2항제2호. 시험의 일부 면제 중 ‘20년 이상’. -/
abbrev bound5s2p2i2 (years : Nat) : Prop :=
  years ≥ 20

/-- 제5조의2제3항. 시험의 일부 면제 중 각 호의 결합(어느 하나). -/
abbrev anyItem5s2p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제5조의3. 부정행위자에 대한 제재 중 각 호의 결합(어느 하나). -/
abbrev anyItem5s3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제6조제2항. 등록 중 ‘3년 이상’. -/
abbrev bound6p2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제6조제3항. 등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제6조제4항. 등록 중 ‘30일 이내’. -/
abbrev bound6p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제7조. 등록의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem7 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제7조의2제1항. 결격사유 확인을 위한 관계 기관 간 업무협조 중 각 호의 결합(어느 하나). -/
abbrev anyItem7s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제7조의2제2항. 결격사유 확인을 위한 관계 기관 간 업무협조 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation7s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제12조의6제1항. 세무사의 교육 중 ‘6개월 이상’. -/
abbrev bound12s6p1 (months : Nat) : Prop :=
  months ≥ 6

/-- 제12조의6제1항. 세무사의 교육 중 ‘1개월 이상’. -/
abbrev bound12s6p1n2 (months : Nat) : Prop :=
  months ≥ 1

/-- 제12조의6제2항. 세무사의 교육 중 ‘8시간 이상’. -/
abbrev bound12s6p2 (hours : Nat) : Prop :=
  hours ≥ 8

/-- 제12조의6제2항. 세무사의 교육 중 ‘매년’의 주기. -/
abbrev annual12s6p2 (years : Nat) : Prop :=
  years = 1

/-- 제12조의7제2항. 광고 중 각 호의 결합(어느 하나). -/
abbrev anyItem12s7p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제14조제1항. 업무실적 보고 중 ‘매년’의 주기. -/
abbrev annual14p1 (years : Nat) : Prop :=
  years = 1

/-- 제16조제2항. 공무원 겸임 또는 영리 업무 종사의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조의4제2항제2호. 세무법인의 등록 중 ‘2억원 이상’(원 단위). -/
abbrev amount16s4p2i2 (won : Nat) : Prop :=
  won ≥ 200000000

/-- 제16조의5제1항. 사원 및 이사 등 중 ‘3명 이상’. -/
abbrev bound16s5p1 (people : Nat) : Prop :=
  people ≥ 3

/-- 제16조의5제2항. 사원 및 이사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s5p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제16조의5제2항. 사원 및 이사 등 중 ‘3명 이상’. -/
abbrev bound16s5p2 (people : Nat) : Prop :=
  people ≥ 3

/-- 제16조의5제3항. 사원 및 이사 등 중 ‘5명 이상’. -/
abbrev bound16s5p3 (people : Nat) : Prop :=
  people ≥ 5

/-- 제16조의5제6항. 사원 및 이사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s5p6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조의6제1항. 자본금 등 중 ‘2억원 이상’(원 단위). -/
abbrev amount16s6p1 (won : Nat) : Prop :=
  won ≥ 200000000

/-- 제16조의6제2항. 자본금 등 중 ‘6개월 이내’. -/
abbrev bound16s6p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제16조의13제1항. 해산 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s13p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제16조의15제1항. 등록취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s15p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제16조의15제1항. 등록취소 등 중 ‘1년 이내’. -/
abbrev bound16s15p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제16조의15제1항제2호. 등록취소 등 중 ‘6개월 이내’. -/
abbrev bound16s15p1i2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제16조의15제4항. 등록취소 등 중 ‘3개월 이상’. -/
abbrev bound16s15p4 (months : Nat) : Prop :=
  months ≥ 3

/-- 제17조제1항. 징계 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조제3항. 징계 중 ‘5년 이내’. -/
abbrev bound17p3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제17조제8항. 징계 중 ‘3개월 이상’. -/
abbrev bound17p8 (months : Nat) : Prop :=
  months ≥ 3

/-- 제19조의3제2항제2호. 외국세무자문사 자격승인 중 ‘3년 이상’. -/
abbrev bound19s3p2i2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제19조의6제1항. 외국세무자문사의 등록취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem19s6p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제19조의8. 외국세무자문사의 업무수행 방식 중 각 호의 결합(어느 하나). -/
abbrev anyItem19s8 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제19조의10. 법인 외국세무자문사무소의 등록취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem19s10 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조의10. 법인 외국세무자문사무소의 등록취소 중 ‘1년 이내’. -/
abbrev bound19s10 (years : Nat) : Prop :=
  years ≤ 1

/-- 제19조의12제2항. 외국세무자문사 등의 의무 중 ‘180일 이상’. -/
abbrev bound19s12p2 (days : Nat) : Prop :=
  days ≥ 180

/-- 제19조의14. 외국세무자문사의 세무법인에 대한 출자 중 ‘100분의 50 미만’. -/
abbrev ratio19s14 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part < 50 * base

/-- 제19조의14. 외국세무자문사의 세무법인에 대한 출자 중 ‘100분의 10 미만’. -/
abbrev ratio19s14n2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part < 10 * base

/-- 제20조의2제1항. 세무대리업무 등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem20s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제20조의2제3항. 세무대리업무 등록 중 ‘1개월 이상’. -/
abbrev bound20s2p3 (months : Nat) : Prop :=
  months ≥ 1

/-- 제21조. 규제의 재검토 중 ‘3년마다’. -/
abbrev cycle21 (years : Nat) : Prop :=
  years = 3

/-- 제22조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제22조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound22p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제22조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount22p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제22조의2. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem22s2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제22조의2. 벌칙 중 ‘1년 이하’. -/
abbrev bound22s2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제22조의2. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount22s2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제23조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem23 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제23조. 벌칙 중 ‘200만원 이하’(원 단위). -/
abbrev amount23 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제24조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare24 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

end KoreanLaw.TaxAgents
