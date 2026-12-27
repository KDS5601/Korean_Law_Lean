import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 집합건물의 소유 및 관리에 관한 법률 -/

namespace KoreanLaw.UnitOwnership

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«구분소유권» : LegalTerm .unitOwnership :=
  ⟨"구분소유권", "제2조제1호", "“구분소유권”이란 제1조 또는 제1조의2에 규정된 건물부분[제3조제2항 및 제3항에 따라 공용부분(共用部分)으로 된 것은 제외한다]을 목적으로 하는 소유권을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«구분소유자» : LegalTerm .unitOwnership :=
  ⟨"구분소유자", "제2조제2호", "“구분소유자”란 구분소유권을 가지는 자를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«전유부분» : LegalTerm .unitOwnership :=
  ⟨"전유부분", "제2조제3호", "“전유부분”(專有部分)이란 구분소유권의 목적인 건물부분을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«공용부분» : LegalTerm .unitOwnership :=
  ⟨"공용부분", "제2조제4호", "“공용부분”이란 전유부분 외의 건물부분, 전유부분에 속하지 아니하는 건물의 부속물 및 제3조제2항 및 제3항에 따라 공용부분으로 된 부속의 건물을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«건물의 대지» : LegalTerm .unitOwnership :=
  ⟨"건물의 대지", "제2조제5호", "“건물의 대지”란 전유부분이 속하는 1동의 건물이 있는 토지 및 제4조에 따라 건물의 대지로 된 토지를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«대지사용권» : LegalTerm .unitOwnership :=
  ⟨"대지사용권", "제2조제6호", "“대지사용권”이란 구분소유자가 전유부분을 소유하기 위하여 건물의 대지에 대하여 가지는 권리를 말한다."⟩

/-- 제26조의3제1항. 설치 선언. -/
def «설치».«관리위원회» : Institution .unitOwnership :=
  ⟨"관리위원회", "제26조의3제1항", .optional, "관리단에는 규약으로 정하는 바에 따라 관리위원회를 둘 수 있다."⟩

/-- 제52조의2제1항. 설치 선언. -/
def «설치».«집합건물분쟁조정위원회» : Institution .unitOwnership :=
  ⟨"집합건물분쟁조정위원회", "제52조의2제1항", .required, "이 법을 적용받는 건물과 관련된 분쟁을 심의ㆍ조정하기 위하여 특별시ㆍ광역시ㆍ특별자치시ㆍ도 또는 특별자치도(이하 “시ㆍ도”라 한다)에 집합건물분쟁조정위원회(이하 “조정위원회”라 한다)를 둔다."⟩

/-- 제52조의3제4항. 설치 선언. -/
def «설치».«소위원회» : Institution .unitOwnership :=
  ⟨"소위원회", "제52조의3제4항", .optional, "조정위원회에는 분쟁을 효율적으로 심의ㆍ조정하기 위하여 3명 이내의 위원으로 구성되는 소위원회를 둘 수 있다. 이 경우 소위원회에는 제2항제1호 및 제2호에 해당하는 사람이 각각 1명 이상 포함되어야 한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 구분소유자의 건물 보존에 해로운 행위와 관리ㆍ사용상 공동이익 침해행위의 금지. -/
abbrev commonInterest (harmsPreservation violatesCommonInterest : Prop) : Prop :=
  ¬harmsPreservation ∧ ¬violatesCommonInterest

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제9조의2제3항. 담보책임의 존속기간 중 ‘1년 이내’. -/
abbrev bound9s2p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제9조의3제3항. 분양자의 관리의무 등 중 ‘3개월 이내’. -/
abbrev bound9s3p3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제9조의3제3항. 분양자의 관리의무 등 중 ‘2분의 1 이상’. -/
abbrev ratio9s3p3 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제9조의3제4항. 분양자의 관리의무 등 중 ‘3개월 이내’. -/
abbrev bound9s3p4 (months : Nat) : Prop :=
  months ≤ 3

/-- 제15조제1항. 공용부분의 변경 중 ‘3분의 2 이상’. -/
abbrev ratio15p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제15조제1항. 공용부분의 변경 중 ‘3분의 2 이상’. -/
abbrev ratio15p1n2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제15조의2제1항. 권리변동 있는 공용부분의 변경 중 ‘5분의 4 이상’. -/
abbrev ratio15s2p1 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 4 * base

/-- 제15조의2제1항. 권리변동 있는 공용부분의 변경 중 ‘5분의 4 이상’. -/
abbrev ratio15s2p1n2 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 4 * base

/-- 제15조의2제1항. 권리변동 있는 공용부분의 변경 중 ‘3분의 2 이상’. -/
abbrev ratio15s2p1n3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제15조의2제1항. 권리변동 있는 공용부분의 변경 중 ‘3분의 2 이상’. -/
abbrev ratio15s2p1n4 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제24조제1항. 관리인의 선임 등 중 ‘10인 이상’. -/
abbrev bound24p1 (people : Nat) : Prop :=
  people ≥ 10

/-- 제24조의2제2항. 임시관리인의 선임 등 중 ‘6개월 이내’. -/
abbrev bound24s2p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제26조제1항. 관리인의 보고의무 등 중 ‘1회 이상’. -/
abbrev bound26p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제26조제1항. 관리인의 보고의무 등 중 ‘매년’의 주기. -/
abbrev annual26p1 (years : Nat) : Prop :=
  years = 1

/-- 제26조의2제1항. 회계감사 중 ‘1회 이상’. -/
abbrev bound26s2p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제26조의2제1항. 회계감사 중 ‘3분의 2 이상’. -/
abbrev ratio26s2p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제26조의2제1항. 회계감사 중 ‘3분의 2 이상’. -/
abbrev ratio26s2p1n2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제26조의2제1항. 회계감사 중 ‘매년’의 주기. -/
abbrev annual26s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제26조의2제3항. 회계감사 중 ‘5분의 1 이상’. -/
abbrev ratio26s2p3 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 1 * base

/-- 제26조의2제6항. 회계감사 중 각 호의 결합(어느 하나). -/
abbrev anyItem26s2p6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제29조제1항. 규약의 설정ㆍ변경ㆍ폐지 중 ‘4분의 3 이상’. -/
abbrev ratio29p1 (part base : Nat) : Prop :=
  0 < base ∧ 4 * part ≥ 3 * base

/-- 제29조제1항. 규약의 설정ㆍ변경ㆍ폐지 중 ‘4분의 3 이상’. -/
abbrev ratio29p1n2 (part base : Nat) : Prop :=
  0 < base ∧ 4 * part ≥ 3 * base

/-- 제32조. 정기 관리단집회 중 ‘3개월 이내’. -/
abbrev bound32 (months : Nat) : Prop :=
  months ≤ 3

/-- 제32조. 정기 관리단집회 중 ‘매년’의 주기. -/
abbrev annual32 (years : Nat) : Prop :=
  years = 1

/-- 제33조제2항. 임시 관리단집회 중 ‘5분의 1 이상’. -/
abbrev ratio33p2 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 1 * base

/-- 제33조제4항. 임시 관리단집회 중 ‘5분의 1 이상’. -/
abbrev ratio33p4 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 1 * base

/-- 제39조제3항. 집회의 의장과 의사록 중 ‘2인 이상’. -/
abbrev bound39p3 (people : Nat) : Prop :=
  people ≥ 2

/-- 제41조제1항. 서면 또는 전자적 방법에 의한 결의 등 중 ‘4분의 3 이상’. -/
abbrev ratio41p1 (part base : Nat) : Prop :=
  0 < base ∧ 4 * part ≥ 3 * base

/-- 제41조제1항. 서면 또는 전자적 방법에 의한 결의 등 중 ‘4분의 3 이상’. -/
abbrev ratio41p1n2 (part base : Nat) : Prop :=
  0 < base ∧ 4 * part ≥ 3 * base

/-- 제41조제2항제2호. 서면 또는 전자적 방법에 의한 결의 등 중 ‘5분의 4 이상’. -/
abbrev ratio41p2i2 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 4 * base

/-- 제41조제2항제2호. 서면 또는 전자적 방법에 의한 결의 등 중 ‘5분의 4 이상’. -/
abbrev ratio41p2i2n2 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 4 * base

/-- 제41조제2항제3호. 서면 또는 전자적 방법에 의한 결의 등 중 ‘3분의 2 이상’. -/
abbrev ratio41p2i3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제41조제2항제3호. 서면 또는 전자적 방법에 의한 결의 등 중 ‘3분의 2 이상’. -/
abbrev ratio41p2i3n2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제42조의2. 결의취소의 소 중 각 호의 결합(어느 하나). -/
abbrev anyItem42s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제42조의2. 결의취소의 소 중 ‘6개월 이내’. -/
abbrev bound42s2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제42조의2. 결의취소의 소 중 ‘1년 이내’. -/
abbrev bound42s2n2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제44조제2항. 사용금지의 청구 중 ‘4분의 3 이상’. -/
abbrev ratio44p2 (part base : Nat) : Prop :=
  0 < base ∧ 4 * part ≥ 3 * base

/-- 제44조제2항. 사용금지의 청구 중 ‘4분의 3 이상’. -/
abbrev ratio44p2n2 (part base : Nat) : Prop :=
  0 < base ∧ 4 * part ≥ 3 * base

/-- 제45조제2항. 구분소유권의 경매 중 ‘4분의 3 이상’. -/
abbrev ratio45p2 (part base : Nat) : Prop :=
  0 < base ∧ 4 * part ≥ 3 * base

/-- 제45조제2항. 구분소유권의 경매 중 ‘4분의 3 이상’. -/
abbrev ratio45p2n2 (part base : Nat) : Prop :=
  0 < base ∧ 4 * part ≥ 3 * base

/-- 제47조제2항. 재건축 결의 중 ‘5분의 4 이상’. -/
abbrev ratio47p2 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 4 * base

/-- 제47조제2항. 재건축 결의 중 ‘5분의 4 이상’. -/
abbrev ratio47p2n2 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 4 * base

/-- 제47조제2항. 재건축 결의 중 ‘3분의 2 이상’. -/
abbrev ratio47p2n3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제47조제2항. 재건축 결의 중 ‘3분의 2 이상’. -/
abbrev ratio47p2n4 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제48조제2항. 구분소유권 등의 매도청구 등 중 ‘2개월 이내’. -/
abbrev bound48p2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제48조제4항. 구분소유권 등의 매도청구 등 중 ‘2개월 이내’. -/
abbrev bound48p4 (months : Nat) : Prop :=
  months ≤ 2

/-- 제48조제6항. 구분소유권 등의 매도청구 등 중 ‘2년 이내’. -/
abbrev bound48p6 (years : Nat) : Prop :=
  years ≤ 2

/-- 제48조제6항. 구분소유권 등의 매도청구 등 중 ‘6개월 이내’. -/
abbrev bound48p6n2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제48조제7항. 구분소유권 등의 매도청구 등 중 ‘6개월 이내’. -/
abbrev bound48p7 (months : Nat) : Prop :=
  months ≤ 6

/-- 제48조제7항. 구분소유권 등의 매도청구 등 중 ‘6개월 이내’. -/
abbrev bound48p7n2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제50조제1항. 건물이 일부 멸실된 경우의 복구 중 ‘2분의 1 이하’. -/
abbrev ratio50p1 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≤ 1 * base

/-- 제50조제4항. 건물이 일부 멸실된 경우의 복구 중 ‘5분의 4 이상’. -/
abbrev ratio50p4 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 4 * base

/-- 제50조제4항. 건물이 일부 멸실된 경우의 복구 중 ‘5분의 4 이상’. -/
abbrev ratio50p4n2 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 4 * base

/-- 제50조제7항. 건물이 일부 멸실된 경우의 복구 중 ‘6개월 이내’. -/
abbrev bound50p7 (months : Nat) : Prop :=
  months ≤ 6

/-- 제51조제3항. 단지관리단 중 ‘4분의 3 이상’. -/
abbrev ratio51p3 (part base : Nat) : Prop :=
  0 < base ∧ 4 * part ≥ 3 * base

/-- 제51조제3항. 단지관리단 중 ‘4분의 3 이상’. -/
abbrev ratio51p3n2 (part base : Nat) : Prop :=
  0 < base ∧ 4 * part ≥ 3 * base

/-- 제52조의3제1항. 조정위원회의 구성과 운영 중 ‘10명 이내’. -/
abbrev bound52s3p1 (people : Nat) : Prop :=
  people ≤ 10

/-- 제52조의3제2항. 조정위원회의 구성과 운영 중 각 호의 결합(어느 하나). -/
abbrev anyItem52s3p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제52조의3제2항. 조정위원회의 구성과 운영 중 ‘2명 이상’. -/
abbrev bound52s3p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제52조의3제2항제1호. 조정위원회의 구성과 운영 중 ‘3년 이상’. -/
abbrev bound52s3p2i1 (years : Nat) : Prop :=
  years ≥ 3

/-- 제52조의3제2항제2호. 조정위원회의 구성과 운영 중 ‘3년 이상’. -/
abbrev bound52s3p2i2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제52조의3제2항제3호. 조정위원회의 구성과 운영 중 ‘3년 이상’. -/
abbrev bound52s3p2i3 (years : Nat) : Prop :=
  years ≥ 3

/-- 제52조의3제2항제4호. 조정위원회의 구성과 운영 중 ‘3년 이상’. -/
abbrev bound52s3p2i4 (years : Nat) : Prop :=
  years ≥ 3

/-- 제52조의3제4항. 조정위원회의 구성과 운영 중 ‘3명 이내’. -/
abbrev bound52s3p4 (people : Nat) : Prop :=
  people ≤ 3

/-- 제52조의3제4항. 조정위원회의 구성과 운영 중 ‘1명 이상’. -/
abbrev bound52s3p4n2 (people : Nat) : Prop :=
  people ≥ 1

/-- 제52조의3제5항. 조정위원회의 구성과 운영 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes52s3p5 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제52조의4제1항. 위원의 제척 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem52s4p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제52조의5제2항. 분쟁조정신청과 통지 등 중 ‘7일 이내’. -/
abbrev bound52s5p2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제52조의6제1항. 조정의 절차 중 ‘60일 이내’. -/
abbrev bound52s6p1 (days : Nat) : Prop :=
  days ≤ 60

/-- 제52조의6제5항. 조정의 절차 중 ‘14일 이내’. -/
abbrev bound52s6p5 (days : Nat) : Prop :=
  days ≤ 14

/-- 제56조제1항. 건축물대장의 신규 등록신청 중 ‘1개월 이내’. -/
abbrev bound56p1 (months : Nat) : Prop :=
  months ≤ 1

/-- 제57조제1항. 건축물대장의 변경등록신청 중 ‘1개월 이내’. -/
abbrev bound57p1 (months : Nat) : Prop :=
  months ≤ 1

/-- 제58조. 신청의무의 승계 중 ‘1개월 이내’. -/
abbrev bound58 (months : Nat) : Prop :=
  months ≤ 1

/-- 제60조제2항. 조사 후 처리 중 ‘7일 이내’. -/
abbrev bound60p2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제65조제1항. 벌금 중 ‘3년 이하’. -/
abbrev bound65p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제65조제1항. 벌금 중 ‘1천만원 이하’(원 단위). -/
abbrev amount65p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제65조제2항. 벌금 중 ‘2년 이하’. -/
abbrev bound65p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제65조제2항. 벌금 중 ‘500만원 이하’(원 단위). -/
abbrev amount65p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제66조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem66p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제66조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount66p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제66조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem66p2 (item1 item1s2 item2 item3 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3

/-- 제66조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount66p2 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제66조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem66p3 (item1 item2 item3 item4 item4s2 item4s3 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item4s3 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제66조제3항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount66p3 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.UnitOwnership
