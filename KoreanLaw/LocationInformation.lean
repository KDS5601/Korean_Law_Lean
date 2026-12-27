import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 위치정보의 보호 및 이용 등에 관한 법률 -/

namespace KoreanLaw.LocationInformation

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«위치정보» : LegalTerm .locationInformation :=
  ⟨"위치정보", "제2조제1호", "\"위치정보\"라 함은 이동성이 있는 물건 또는 개인이 특정한 시간에 존재하거나 존재하였던 장소에 관한 정보로서 「전기통신사업법」 제2조제2호 및 제3호에 따른 전기통신설비 및 전기통신회선설비를 이용하여 측위(測位)된 것을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«개인위치정보» : LegalTerm .locationInformation :=
  ⟨"개인위치정보", "제2조제2호", "\"개인위치정보\"라 함은 특정 개인의 위치정보(위치정보만으로는 특정 개인의 위치를 알 수 없는 경우에도 다른 정보와 용이하게 결합하여 특정 개인의 위치를 알수 있는 것을 포함한다)를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«개인위치정보주체» : LegalTerm .locationInformation :=
  ⟨"개인위치정보주체", "제2조제3호", "\"개인위치정보주체\"라 함은 개인위치정보에 의하여 식별되는 자를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«위치정보 수집사실 확인자료» : LegalTerm .locationInformation :=
  ⟨"위치정보 수집사실 확인자료", "제2조제4호", "\"위치정보 수집사실 확인자료\"라 함은 위치정보의 수집요청인, 수집일시 및 수집방법에 관한 자료(위치정보는 제외한다)를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«위치정보 이용ㆍ제공사실 확인자료» : LegalTerm .locationInformation :=
  ⟨"위치정보 이용ㆍ제공사실 확인자료", "제2조제5호", "\"위치정보 이용ㆍ제공사실 확인자료\"라 함은 위치정보를 제공받는 자, 취득경로, 이용ㆍ제공일시 및 이용ㆍ제공방법에 관한 자료(위치정보는 제외한다)를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«위치정보사업» : LegalTerm .locationInformation :=
  ⟨"위치정보사업", "제2조제6호", "\"위치정보사업\"이라 함은 위치정보를 수집하여 위치기반서비스사업을 하는 자에게 제공하는 것을 사업으로 영위하는 것을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«위치기반서비스사업» : LegalTerm .locationInformation :=
  ⟨"위치기반서비스사업", "제2조제7호", "\"위치기반서비스사업\"이라 함은 위치정보를 이용한 서비스(이하 \"위치기반서비스\"라 한다)를 제공하는 것을 사업으로 영위하는 것을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«위치정보시스템» : LegalTerm .locationInformation :=
  ⟨"위치정보시스템", "제2조제8호", "\"위치정보시스템\"이라 함은 위치정보사업 및 위치기반서비스사업을 위하여 「정보통신망 이용촉진 및 정보보호 등에 관한 법률」 제2조제1항제1호에 따른 정보통신망을 통하여 위치정보를 수집ㆍ저장ㆍ분석ㆍ이용 및 제공할 수 있도록 서로 유기적으로 연계된 컴퓨터의 하드웨어, 소프트웨어, 데이터베이스 및 인적자원의 결합체를 말한다."⟩

/-- 제35조의2제1항. 설치 선언. -/
def «설치».«한국위치정보산업협회» : Institution .locationInformation :=
  ⟨"한국위치정보산업협회", "제35조의2제1항", .optional, "위치정보사업 및 위치정보기반서비스사업과 관련된 사업을 경영하는 자는 위치정보산업의 발전을 위하여 방송미디어통신위원회의 인가를 받아 한국위치정보산업협회(이하 이 조에서 \"협회\"라 한다)를 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제2호. 위치정보의 보호 및 이용 등을 위한 시책의 강구 중 ‘14세 미만’. -/
abbrev bound3i2 (age : Nat) : Prop :=
  age < 14

/-- 제5조의2제3항. 개인위치정보를 대상으로 하지 아니하는 위치정보사업의 신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem5s2p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제6조제1항. 임원 또는 종업원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제7조제3항. 위치정보사업의 양수 및 법인의 합병 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제9조제3항. 위치기반서비스사업의 신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조의2제1항. 소상공인 등의 위치기반서비스사업의 신고 중 ‘1개월 이내’. -/
abbrev bound9s2p1 (months : Nat) : Prop :=
  months ≤ 1

/-- 제9조의2제3항. 소상공인 등의 위치기반서비스사업의 신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem9s2p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조의2제3항. 소상공인 등의 위치기반서비스사업의 신고 중 ‘1개월 이내’. -/
abbrev bound9s2p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제9조의2제4항. 소상공인 등의 위치기반서비스사업의 신고 중 ‘1개월 이내’. -/
abbrev bound9s2p4 (months : Nat) : Prop :=
  months ≤ 1

/-- 제12조제1항. 이용약관의 공개 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제13조제1항. 등록의 취소 및 사업의 폐지ㆍ정지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item1s2 item2 item3 item4 item4s2 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2

/-- 제13조제1항. 등록의 취소 및 사업의 폐지ㆍ정지 등 중 ‘6개월 이내’. -/
abbrev bound13p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제13조제1항제3호. 등록의 취소 및 사업의 폐지ㆍ정지 등 중 ‘6개월 이상’. -/
abbrev bound13p1i3 (months : Nat) : Prop :=
  months ≥ 6

/-- 제14조제1항. 과징금의 부과 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제14조제1항. 과징금의 부과 등 중 ‘100분의 3 이하’. -/
abbrev ratio14p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 3 * base

/-- 제14조제2항. 과징금의 부과 등 중 ‘100분의 3 이하’. -/
abbrev ratio14p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 3 * base

/-- 제14조제3항. 과징금의 부과 등 중 ‘4억원 이하’(원 단위). -/
abbrev amount14p3 (won : Nat) : Prop :=
  won ≤ 400000000

/-- 제21조. 개인위치정보 등의 이용ㆍ제공의 제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제21조의2. 개인위치정보 처리방침의 공개 중 각 호의 결합(모두). -/
abbrev allItems21s2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제22조. 사업의 양도 등의 통지 중 ‘30일 이내’. -/
abbrev bound22 (days : Nat) : Prop :=
  days ≤ 30

/-- 제24조제3항. 개인위치정보주체의 권리 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제25조제1항. 법정대리인의 권리 중 ‘14세 미만’. -/
abbrev bound25p1 (age : Nat) : Prop :=
  age < 14

/-- 제26조제1항. 8세 이하의 아동등의 보호를 위한 위치정보 이용 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제26조제1항. 8세 이하의 아동등의 보호를 위한 위치정보 이용 중 ‘8세 이하’. -/
abbrev bound26p1 (age : Nat) : Prop :=
  age ≤ 8

/-- 제26조제1항. 8세 이하의 아동등의 보호를 위한 위치정보 이용 중 ‘8세 이하’. -/
abbrev bound26p1n2 (age : Nat) : Prop :=
  age ≤ 8

/-- 제26조제1항. 8세 이하의 아동등의 보호를 위한 위치정보 이용 중 ‘8세 이하’. -/
abbrev bound26p1n3 (age : Nat) : Prop :=
  age ≤ 8

/-- 제26조제2항. 8세 이하의 아동등의 보호를 위한 위치정보 이용 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제26조제2항. 8세 이하의 아동등의 보호를 위한 위치정보 이용 중 ‘8세 이하’. -/
abbrev bound26p2 (age : Nat) : Prop :=
  age ≤ 8

/-- 제26조제2항. 8세 이하의 아동등의 보호를 위한 위치정보 이용 중 ‘8세 이하’. -/
abbrev bound26p2n2 (age : Nat) : Prop :=
  age ≤ 8

/-- 제29조제2항. 긴급구조를 위한 개인위치정보의 이용 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제36조제1항. 자료제출 요구 및 검사 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제36조제3항. 자료제출 요구 및 검사 중 ‘1회 이상’. -/
abbrev bound36p3 (times : Nat) : Prop :=
  times ≥ 1

/-- 제39조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem39 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제39조. 벌칙 중 ‘5년 이하’. -/
abbrev bound39 (years : Nat) : Prop :=
  years ≤ 5

/-- 제39조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount39 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제40조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem40 (item1 item1s2 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제40조. 벌칙 중 ‘3년 이하’. -/
abbrev bound40 (years : Nat) : Prop :=
  years ≤ 3

/-- 제40조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount40 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제40조의2. 벌칙 중 ‘2년 이하’. -/
abbrev bound40s2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제40조의2. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount40s2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제41조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem41 (item1 item2 item3 item4 item4s2 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5

/-- 제41조. 벌칙 중 ‘1년 이하’. -/
abbrev bound41 (years : Nat) : Prop :=
  years ≤ 1

/-- 제41조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount41 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제42조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare42 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제43조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p1 (item2 item3 item4 item5 : Prop) : Prop :=
  item2 ∨ item3 ∨ item4 ∨ item5

/-- 제43조제1항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount43p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제43조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p2 (item1 item2 item3 item3s2 item4 item5 item6 item7 item7s2 item8 item8s2 item8s3 item9 item10 item11 item12 item13 item14 item15 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item7s2 ∨ item8 ∨ item8s2 ∨ item8s3 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15

/-- 제43조제2항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount43p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제43조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제43조제3항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount43p3 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.LocationInformation
