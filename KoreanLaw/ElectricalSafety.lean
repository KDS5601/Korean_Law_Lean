import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 전기안전관리법 -/

namespace KoreanLaw.ElectricalSafety

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«전기안전관리» : LegalTerm .electricalSafety :=
  ⟨"전기안전관리", "제2조제1호", "\"전기안전관리\"란 국민의 생명과 재산을 보호하기 위하여 전기설비의 공사ㆍ유지ㆍ관리 및 운용에 필요한 조치를 하는 것을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«전기재해» : LegalTerm .electricalSafety :=
  ⟨"전기재해", "제2조제2호", "\"전기재해\"란 전기화재, 감전사고 등으로 인하여 사람의 생명과 재산의 피해가 발생하는 경우를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«전기사업자» : LegalTerm .electricalSafety :=
  ⟨"전기사업자", "제2조제3호", "\"전기사업자\"란 「전기사업법」 제2조제2호에 따른 전기사업자를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«전기판매사업자» : LegalTerm .electricalSafety :=
  ⟨"전기판매사업자", "제2조제4호", "\"전기판매사업자\"란 「전기사업법」 제2조제10호에 따른 전기판매사업자를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«구역전기사업자» : LegalTerm .electricalSafety :=
  ⟨"구역전기사업자", "제2조제5호", "\"구역전기사업자\"란 「전기사업법」 제2조제12호에 따른 구역전기사업자를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«전기설비» : LegalTerm .electricalSafety :=
  ⟨"전기설비", "제2조제6호", "\"전기설비\"란 「전기사업법」 제2조제16호에 따른 전기설비를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«전기사업용전기설비» : LegalTerm .electricalSafety :=
  ⟨"전기사업용전기설비", "제2조제7호", "\"전기사업용전기설비\"란 「전기사업법」 제2조제17호에 따른 전기사업용전기설비를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«일반용전기설비» : LegalTerm .electricalSafety :=
  ⟨"일반용전기설비", "제2조제8호", "\"일반용전기설비\"란 「전기사업법」 제2조제18호에 따른 일반용전기설비를 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«자가용전기설비» : LegalTerm .electricalSafety :=
  ⟨"자가용전기설비", "제2조제9호", "\"자가용전기설비\"란 「전기사업법」 제2조제19호에 따른 자가용전기설비를 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«원격점검» : LegalTerm .electricalSafety :=
  ⟨"원격점검", "제2조제10호", "\"원격점검\"이란 전기설비의 과전압ㆍ과전류 및 누설 전류 등을 검출하여 이를 데이터로 수집, 분석 및 전송함으로써 전기설비의 안전 상태 등을 점검하는 것을 말한다."⟩

/-- 제12조의2. 설치 선언. -/
def «설치».«관제센터» : Institution .electricalSafety :=
  ⟨"관제센터", "제12조의2", .optional, "기후에너지환경부장관은 원격점검의 효율적 관리를 위하여 원격점검장치와 연결하여 그 측정결과를 전산처리할 수 있는 관제센터를 설치ㆍ운영할 수 있다."⟩

/-- 제30조제1항. 설치 선언. -/
def «설치».«한국전기안전공사» : Institution .electricalSafety :=
  ⟨"한국전기안전공사", "제30조제1항", .required, "전기로 인한 재해를 예방하기 위하여 전기안전에 관한 조사ㆍ연구ㆍ기술개발 및 홍보업무와 전기설비에 대한 검사ㆍ점검업무를 수행하는 한국전기안전공사를 설립한다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 전기안전관리 기본계획 수립 등 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 전기안전관리 기본계획 수립 등 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제5조제4항. 전기안전관리 기본계획 수립 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제7조제1항. 전기안전관리 관련 기술의 연구ㆍ개발 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제12조제9항. 일반용전기설비의 점검 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation12p9 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제12조제10항. 일반용전기설비의 점검 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation12p10 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제17조제2항. 안전등급 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제20조. 적합명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem20 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제21조의2제1항. 전기자동차 충전시설의 신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem21s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조제3항. 전기안전관리자의 선임 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조제3항. 전기안전관리자의 선임 및 해임신고 등 중 ‘30일 이내’. -/
abbrev bound23p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제26조제2항. 전기안전관리업무를 전문으로 하는 자 등의 등록 중 ‘30일 이내’. -/
abbrev bound26p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제27조제1항. 등록의 결격사유 및 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제27조제2항. 등록의 결격사유 및 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제27조제2항. 등록의 결격사유 및 취소 등 중 ‘6개월 이내’. -/
abbrev bound27p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제27조제2항제5호. 등록의 결격사유 및 취소 등 중 ‘6개월 이내’. -/
abbrev bound27p2i5 (months : Nat) : Prop :=
  months ≤ 6

/-- 제29조제1항. 전기안전관리업무에 대한 실태조사 등 중 ‘1회 이상’. -/
abbrev bound29p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제29조제1항. 전기안전관리업무에 대한 실태조사 등 중 ‘매년’의 주기. -/
abbrev annual29p1 (years : Nat) : Prop :=
  years = 1

/-- 제32조제1항. 임원 중 ‘8명 이내’. -/
abbrev bound32p1 (people : Nat) : Prop :=
  people ≤ 8

/-- 제35조. 감독 중 각 호의 결합(어느 하나). -/
abbrev anyItem35 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제38조제2항. 전기안전종합정보시스템의 구축ㆍ운영 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation38p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제42조제1항. 수수료 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제42조제2항. 수수료 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제44조제2항. 관리ㆍ감독 중 ‘6개월 이내’. -/
abbrev bound44p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제44조제3항. 관리ㆍ감독 중 ‘5천만원 이하’(원 단위). -/
abbrev amount44p3 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제46조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem46 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제46조. 벌칙 중 ‘2년 이하’. -/
abbrev bound46 (years : Nat) : Prop :=
  years ≤ 2

/-- 제46조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount46 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제47조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem47 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제47조. 벌칙 중 ‘1년 이하’. -/
abbrev bound47 (years : Nat) : Prop :=
  years ≤ 1

/-- 제47조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount47 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제48조. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount48 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제49조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem49 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제49조. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount49 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제50조. 벌칙 중 ‘100만원 이하’(원 단위). -/
abbrev amount50 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제52조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem52p1 (item1 item1s2 item2 item2s2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제52조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount52p1 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제52조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem52p2 (item1 item2 item3 item3s2 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12

/-- 제52조제2항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount52p2 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.ElectricalSafety
