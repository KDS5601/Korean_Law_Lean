import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 유료도로법 -/

namespace KoreanLaw.TollRoads

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«도로» : LegalTerm .tollRoads :=
  ⟨"도로", "제2조제1호", "“도로”란 「도로법」 제2조제1호에 따른 도로를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«유료도로» : LegalTerm .tollRoads :=
  ⟨"유료도로", "제2조제2호", "“유료도로”란 다음 각 목의 도로를 말한다.\n가. 이 법에 따라 통행료 또는 사용료를 받는 도로\n나. 「사회기반시설에 대한 민간투자법」 제26조에 따라 통행료 또는 사용료를 받는 도로(이하 “민자도로”라 한다)"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«도로관리청» : LegalTerm .tollRoads :=
  ⟨"도로관리청", "제2조제3호", "“도로관리청”이란 「도로법」 제23조 및 제24조에 따른 도로의 관리청을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«지방도로관리청» : LegalTerm .tollRoads :=
  ⟨"지방도로관리청", "제2조제4호", "“지방도로관리청”이란 지방자치단체인 도로관리청을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«유료도로관리청» : LegalTerm .tollRoads :=
  ⟨"유료도로관리청", "제2조제5호", "“유료도로관리청”이란 제4조에 따라 도로관리청이 유료도로를 신설 또는 개축하는 경우에는 해당 도로관리청을 말하고, 제5조에 따라 국토교통부장관이 유료도로를 신설 또는 개축하는 경우에는 국토교통부장관을 말하며, 제6조에 따라 도로관리청이 아닌 자가 유료도로를 신설 또는 개축하는 경우에는 허가권자인 도로관리청을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«차량» : LegalTerm .tollRoads :=
  ⟨"차량", "제2조제6호", "“차량”이란 「자동차관리법」 제2조제1호에 따른 자동차와 「건설기계관리법」 제2조제1항제1호에 따른 건설기계 중 도로를 운행할 수 있는 것으로서 대통령령으로 정하는 것을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제23조의5제2항. 민자도로사업자에 대한 요구일부터 소명 또는 해소 대책 수립 기한. -/
abbrev response (days : Nat) (explained planPrepared : Prop) : Prop :=
  days ≤ 30 ∧ (explained ∨ planPrepared)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제2항. 도로관리청의 유료도로 신설 또는 개축 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조제1항. 통합채산제 중 각 호의 결합(모두). -/
abbrev allItems18p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제20조의2제1항. 부가통행료 부과에 대한 이의제기 및 처리절차 등 중 ‘30일 이내’. -/
abbrev bound20s2p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제23조. 수납한 통행료 등의 사용제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem23 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제23조의2제3항. 정부 등의 책무 중 ‘매년’의 주기. -/
abbrev annual23s2p3 (years : Nat) : Prop :=
  years = 1

/-- 제23조의3제5항. 민자도로사업자의 의무 중 각 호의 결합(모두). -/
abbrev allItems23s3p5 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제23조의3제8항. 민자도로사업자의 의무 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation23s3p8 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제23조의4제1항. 국회에 대한 보고 등 중 ‘매년’의 주기. -/
abbrev annual23s4p1 (years : Nat) : Prop :=
  years = 1

/-- 제23조의5제1항. 사정변경 등에 따른 실시협약의 변경 요구 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23s5p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제23조의5제2항. 사정변경 등에 따른 실시협약의 변경 요구 등 중 ‘30일 이내’. -/
abbrev bound23s5p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제23조의5제3항. 사정변경 등에 따른 실시협약의 변경 요구 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23s5p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조의7제1항. 민자도로 관리지원센터의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23s7p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제23조의7제5항. 민자도로 관리지원센터의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23s7p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제23조의8제1항. 민간 사용기간이 종료된 민자도로의 관리방법 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23s8p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제24조제2항. 특별회계 등 중 ‘90일 이내’. -/
abbrev bound24p2 (days : Nat) : Prop :=
  days ≤ 90

/-- 제25조의2제1항. 과징금 중 각 호의 결합(어느 하나). -/
abbrev anyItem25s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제26조제1항. 벌칙 중 ‘2년 이하’. -/
abbrev bound26p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제26조제1항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount26p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제26조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound26p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제26조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount26p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제27조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare27 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제28조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item2 item2s2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3

/-- 제28조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount28p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.TollRoads
