import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국가경찰과 자치경찰의 조직 및 운영에 관한 법률 -/

namespace KoreanLaw.PoliceOrganization

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제7조제1항. 설치 선언. -/
def «설치».«국가경찰위원회» : Institution .policeOrganization :=
  ⟨"국가경찰위원회", "제7조제1항", .required, "국가경찰행정에 관하여 제10조제1항 각 호의 사항을 심의ㆍ의결하기 위하여 행정안전부에 국가경찰위원회를 둔다."⟩

/-- 제16조제1항. 설치 선언. -/
def «설치».«국가수사본부» : Institution .policeOrganization :=
  ⟨"국가수사본부", "제16조제1항", .required, "경찰청에 국가수사본부를 두며, 국가수사본부장은 치안정감으로 보한다."⟩

/-- 제18조제1항. 설치 선언. -/
def «설치».«시ㆍ도자치경찰위원회» : Institution .policeOrganization :=
  ⟨"시ㆍ도자치경찰위원회", "제18조제1항", .qualified, "자치경찰사무를 관장하게 하기 위하여 특별시장ㆍ광역시장ㆍ특별자치시장ㆍ도지사ㆍ특별자치도지사(이하 \"시ㆍ도지사\"라 한다) 소속으로 시ㆍ도자치경찰위원회를 둔다. 다만, 제13조 후단에 따라 시ㆍ도에 2개의 시ㆍ도경찰청을 두는 경우 시ㆍ도지사 소속으로 2개의 시ㆍ도자치경찰위원회를 둘 수 있다."⟩

/-- 제21조제1항. 설치 선언. -/
def «설치».«시ㆍ도자치경찰위원회 위원추천위원회» : Institution .policeOrganization :=
  ⟨"시ㆍ도자치경찰위원회 위원추천위원회", "제21조제1항", .required, "시ㆍ도자치경찰위원회 위원 추천을 위하여 시ㆍ도지사 소속으로 시ㆍ도자치경찰위원회 위원추천위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제8조제5항. 국가경찰위원회 위원의 임명 및 결격사유 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제11조제2항. 국가경찰위원회의 운영 등 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes11p2 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제16조제6항제2호. 국가수사본부장 중 ‘10년 이상’. -/
abbrev bound16p6i2 (years : Nat) : Prop :=
  years ≥ 10

/-- 제16조제6항제3호. 국가수사본부장 중 ‘10년 이상’. -/
abbrev bound16p6i3 (years : Nat) : Prop :=
  years ≥ 10

/-- 제16조제6항제4호. 국가수사본부장 중 ‘10년 이상’. -/
abbrev bound16p6i4 (years : Nat) : Prop :=
  years ≥ 10

/-- 제16조제6항제5호. 국가수사본부장 중 ‘15년 이상’. -/
abbrev bound16p6i5 (years : Nat) : Prop :=
  years ≥ 15

/-- 제16조제7항. 국가수사본부장 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p7 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제20조제2항. 시ㆍ도자치경찰위원회 위원의 임명 및 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제20조제2항제1호. 시ㆍ도자치경찰위원회 위원의 임명 및 결격사유 중 ‘5년 이상’. -/
abbrev bound20p2i1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제20조제2항제2호. 시ㆍ도자치경찰위원회 위원의 임명 및 결격사유 중 ‘5년 이상’. -/
abbrev bound20p2i2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제20조제2항제3호. 시ㆍ도자치경찰위원회 위원의 임명 및 결격사유 중 ‘5년 이상’. -/
abbrev bound20p2i3 (years : Nat) : Prop :=
  years ≥ 5

/-- 제20조제7항. 시ㆍ도자치경찰위원회 위원의 임명 및 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p7 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제23조제2항. 시ㆍ도자치경찰위원회 위원의 임기 및 신분보장 중 ‘1년 미만’. -/
abbrev bound23p2 (years : Nat) : Prop :=
  years < 1

/-- 제25조제2항. 시ㆍ도자치경찰위원회의 심의ㆍ의결사항 등 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes25p2 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제25조제5항. 시ㆍ도자치경찰위원회의 심의ㆍ의결사항 등 중 ‘7일 이내’. -/
abbrev bound25p5 (days : Nat) : Prop :=
  days ≤ 7

/-- 제25조제5항. 시ㆍ도자치경찰위원회의 심의ㆍ의결사항 등 중 ‘3분의 2 이상’. -/
abbrev ratio25p5 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제26조제1항. 시ㆍ도자치경찰위원회의 운영 등 중 ‘2명 이상’. -/
abbrev bound26p1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제33조제2항. 치안에 필요한 연구개발의 지원 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

end KoreanLaw.PoliceOrganization
