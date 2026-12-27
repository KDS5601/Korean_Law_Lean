import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 승강기 안전관리법 -/

namespace KoreanLaw.ElevatorSafety

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«승강기» : LegalTerm .elevatorSafety :=
  ⟨"승강기", "제2조제1호", "“승강기”란 건축물이나 고정된 시설물에 설치되어 일정한 경로에 따라 사람이나 화물을 승강장으로 옮기는 데에 사용되는 설비(「주차장법」에 따른 기계식주차장치 등 대통령령으로 정하는 것은 제외한다)로서 구조나 용도 등의 구분에 따라 대통령령으로 정하는 설비를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«승강기부품» : LegalTerm .elevatorSafety :=
  ⟨"승강기부품", "제2조제2호", "“승강기부품”이란 승강기를 구성하는 제품이나 그 부분품 또는 부속품을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«제조» : LegalTerm .elevatorSafety :=
  ⟨"제조", "제2조제3호", "“제조”란 승강기나 승강기부품을 판매ㆍ대여하거나 설치할 목적으로 생산ㆍ조립하거나 가공하는 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«설치» : LegalTerm .elevatorSafety :=
  ⟨"설치", "제2조제4호", "“설치”란 승강기의 설계도면 등 기술도서(技術圖書)에 따라 승강기를 건축물이나 고정된 시설물에 장착(행정안전부령으로 정하는 범위에서의 승강기 교체를 포함한다)하는 것을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«유지관리» : LegalTerm .elevatorSafety :=
  ⟨"유지관리", "제2조제5호", "“유지관리”란 제28조제1항에 따른 설치검사를 받은 승강기가 그 설계에 따른 기능 및 안전성을 유지할 수 있도록 하는 다음 각 목의 안전관리 활동을 말한다.\n가. 주기적인 점검\n나. 승강기 또는 승강기부품의 수리\n다. 승강기부품의 교체\n라. 그 밖에 행정안전부장관이 승강기의 기능 및 안전성의 유지를 위하여 필요하다고 인정하여 고시하는 안전관리 활동"⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«승강기사업자» : LegalTerm .elevatorSafety :=
  ⟨"승강기사업자", "제2조제6호", "“승강기사업자”란 다음 각 목의 어느 하나에 해당하는 자를 말한다.\n가. 제6조제1항 전단에 따라 승강기나 승강기부품의 제조업 또는 수입업을 하기 위하여 등록을 한 자\n나. 제39조제1항 전단에 따라 승강기의 유지관리를 업(業)으로 하기 위하여 등록을 한 자\n다. 「건설산업기본법」 제9조제1항에 따라 건설업의 등록을 한 자로서 대통령령으로 정하는 승강기설치공사업에 종사하는 자(이하 “설치공사업자”라 한다)"⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«관리주체» : LegalTerm .elevatorSafety :=
  ⟨"관리주체", "제2조제7호", "“관리주체”란 다음 각 목의 어느 하나에 해당하는 자를 말한다.\n가. 승강기 소유자\n나. 다른 법령에 따라 승강기 관리자로 규정된 자\n다. 가목 또는 나목에 해당하는 자와의 계약에 따라 승강기를 안전하게 관리할 책임과 권한을 부여받은 자"⟩

/-- 제55조제1항. 설치 선언. -/
def «설치».«한국승강기안전공단» : Institution .elevatorSafety :=
  ⟨"한국승강기안전공단", "제55조제1항", .required, "행정안전부장관의 업무를 위탁받거나 대행하여 승강기 안전관리에 관한 사업의 추진과 승강기 안전에 관한 기술의 연구ㆍ개발 및 보급 등을 위하여 한국승강기안전공단(이하 “공단”이라 한다)을 설립한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제29조제1항. 승강기 안전관리자 선임 및 관리 의무. 관리주체의 직접 관리 예외. -/
abbrev manager (selfManaged knowledgeable appointed manages : Prop) : Prop :=
  ¬selfManaged → knowledgeable ∧ appointed ∧ manages

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조의2제1항. 승강기 안전관리 기본계획 등의 수립ㆍ시행 중 ‘5년마다’. -/
abbrev cycle3s2p1 (years : Nat) : Prop :=
  years = 5

/-- 제3조의2제4항. 승강기 안전관리 기본계획 등의 수립ㆍ시행 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation3s2p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제6조제3항. 승강기 등의 제조업 또는 수입업의 등록 등 중 ‘30일 이내’. -/
abbrev bound6p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제6조제4항. 승강기 등의 제조업 또는 수입업의 등록 등 중 ‘30일 이내’. -/
abbrev bound6p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제7조. 제조업 또는 수입업 등록의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem7 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제8조제2항. 제조ㆍ수입업자의 사후관리 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제8조제2항. 제조ㆍ수입업자의 사후관리 중 ‘2일 이내’. -/
abbrev bound8p2 (days : Nat) : Prop :=
  days ≤ 2

/-- 제9조제1항. 제조업 또는 수입업 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제9조제1항. 제조업 또는 수입업 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound9p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제9조제1항제8호. 제조업 또는 수입업 등록의 취소 등 중 ‘3년 이상’. -/
abbrev bound9p1i8 (years : Nat) : Prop :=
  years ≥ 3

/-- 제10조제1항. 제조업 또는 수입업의 사업정지 처분을 갈음하여 부과하는 과징금 중 ‘1억원 이하’(원 단위). -/
abbrev amount10p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제11조제3항. 승강기부품의 안전인증 중 각 호의 결합(모두). -/
abbrev allItems11p3 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제12조. 부품안전인증의 면제 중 각 호의 결합(어느 하나). -/
abbrev anyItem12 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제14조제3항. 부품안전인증의 표시 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제16조제1항. 부품안전인증의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제16조제1항. 부품안전인증의 취소 등 중 ‘6개월 이내’. -/
abbrev bound16p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제16조제3항. 부품안전인증의 취소 등 중 ‘1년 이내’. -/
abbrev bound16p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제17조제3항. 승강기의 안전인증 중 각 호의 결합(모두). -/
abbrev allItems17p3 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제18조. 승강기안전인증의 면제 중 각 호의 결합(어느 하나). -/
abbrev anyItem18 (item1 item2 item3 item4 item5 item6 item6s2 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item6s2 ∨ item7

/-- 제20조제3항. 승강기안전인증의 표시 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제21조제1항. 승강기안전인증의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제21조제1항. 승강기안전인증의 취소 등 중 ‘6개월 이내’. -/
abbrev bound21p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제21조제3항. 승강기안전인증의 취소 등 중 ‘1년 이내’. -/
abbrev bound21p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제23조제2항. 지정인증기관의 지정 및 지정 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제23조제2항. 지정인증기관의 지정 및 지정 취소 등 중 ‘1년 이내’. -/
abbrev bound23p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제23조제4항. 지정인증기관의 지정 및 지정 취소 등 중 ‘1년 이내’. -/
abbrev bound23p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제24조제1항. 지정인증기관에 대한 업무정지 처분을 갈음하여 부과하는 과징금 중 ‘3억원 이하’(원 단위). -/
abbrev amount24p1 (won : Nat) : Prop :=
  won ≤ 300000000

/-- 제25조제1항. 개선ㆍ파기ㆍ수거 또는 판매중지명령 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제25조제2항. 개선ㆍ파기ㆍ수거 또는 판매중지명령 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제29조제3항. 승강기 안전관리자 중 ‘30일 이내’. -/
abbrev bound29p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제31조제1항. 승강기의 자체점검 중 ‘1회 이상’. -/
abbrev bound31p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제31조제3항. 승강기의 자체점검 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제32조제1항제1호. 승강기의 안전검사 중 ‘2년 이하’. -/
abbrev bound32p1i1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제32조제1항제3호. 승강기의 안전검사 중 ‘3년마다’. -/
abbrev cycle32p1i3 (years : Nat) : Prop :=
  years = 3

/-- 제37조제2항. 지정검사기관의 지정 및 지정 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제37조제2항. 지정검사기관의 지정 및 지정 취소 등 중 ‘1년 이내’. -/
abbrev bound37p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제37조제4항. 지정검사기관의 지정 및 지정 취소 등 중 ‘1년 이내’. -/
abbrev bound37p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제38조제1항. 지정검사기관에 대한 업무정지 처분을 갈음하여 부과하는 과징금 중 ‘3억원 이하’(원 단위). -/
abbrev amount38p1 (won : Nat) : Prop :=
  won ≤ 300000000

/-- 제39조제3항. 승강기 유지관리업의 등록 중 ‘30일 이내’. -/
abbrev bound39p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제39조제4항. 승강기 유지관리업의 등록 중 ‘30일 이내’. -/
abbrev bound39p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제40조. 유지관리업 등록의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem40 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제44조제1항. 유지관리업 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제44조제1항. 유지관리업 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound44p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제44조제1항제10호. 유지관리업 등록의 취소 등 중 ‘3년 이상’. -/
abbrev bound44p1i10 (years : Nat) : Prop :=
  years ≥ 3

/-- 제45조제1항. 유지관리업의 사업정지 처분을 갈음하여 부과하는 과징금 중 ‘1억원 이하’(원 단위). -/
abbrev amount45p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제48조제1항. 사고 보고 및 사고 조사 중 각 호의 결합(어느 하나). -/
abbrev anyItem48p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제50조제1항. 승강기의 운행정지명령 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제50조제2항. 승강기의 운행정지명령 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제51조제1항. 기술자의 경력 신고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem51p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제53조제2항. 교육기관의 지정 및 지정 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem53p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제53조제2항. 교육기관의 지정 및 지정 취소 등 중 ‘1년 이내’. -/
abbrev bound53p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제53조제3항. 교육기관의 지정 및 지정 취소 등 중 ‘1년 이내’. -/
abbrev bound53p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제54조제1항. 안전관리기술자의 업무정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem54p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제54조제1항. 안전관리기술자의 업무정지 중 ‘6개월 이내’. -/
abbrev bound54p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제58조제1항. 임원 중 ‘10명 이하’. -/
abbrev bound58p1 (people : Nat) : Prop :=
  people ≤ 10

/-- 제74조제1항. 실태조사 중 각 호의 결합(어느 하나). -/
abbrev anyItem74p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제74조제1항. 실태조사 중 ‘매년’의 주기. -/
abbrev annual74p1 (years : Nat) : Prop :=
  years = 1

/-- 제74조제2항. 실태조사 중 각 호의 결합(어느 하나). -/
abbrev anyItem74p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제74조제2항. 실태조사 중 ‘매년’의 주기. -/
abbrev annual74p2 (years : Nat) : Prop :=
  years = 1

/-- 제76조제1항. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem76p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12

/-- 제76조제2항. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem76p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제77조제1항. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem77p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제77조제2항. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem77p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제79조. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem79 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제80조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound80p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제80조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount80p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제80조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem80p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제80조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound80p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제80조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount80p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제81조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare81 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제82조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem82p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제82조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount82p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제82조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem82p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 item17 item18 item19 item20 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16 ∨ item17 ∨ item18 ∨ item19 ∨ item20

/-- 제82조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount82p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제82조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem82p3 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제82조제3항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount82p3 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제82조제4항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem82p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제82조제4항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount82p4 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.ElevatorSafety
