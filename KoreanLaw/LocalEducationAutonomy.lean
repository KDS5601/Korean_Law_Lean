import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 지방교육자치에 관한 법률 -/

namespace KoreanLaw.LocalEducationAutonomy

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제34조제1항. 설치 선언. -/
def «설치».«교육지원청» : Institution .localEducationAutonomy :=
  ⟨"교육지원청", "제34조제1항", .required, "시ㆍ도의 교육ㆍ학예에 관한 사무를 분장하기 위하여 1개 또는 2개 이상의 시ㆍ군 및 자치구를 관할구역으로 하는 하급교육행정기관으로서 교육지원청을 둔다."⟩

/-- 제41조제1항. 설치 선언. -/
def «설치».«지방교육행정협의회» : Institution .localEducationAutonomy :=
  ⟨"지방교육행정협의회", "제41조제1항", .required, "지방자치단체의 교육ㆍ학예에 관한 사무를 효율적으로 처리하기 위하여 지방교육행정협의회를 둔다."⟩

/-- 제50조의2제2항. 설치 선언. -/
def «설치».«교육감직인수위원회» : Institution .localEducationAutonomy :=
  ⟨"교육감직인수위원회", "제50조의2제2항", .optional, "교육감당선인을 보좌하여 교육감직의 인수와 관련된 업무를 담당하기 위하여 해당 시ㆍ도 교육청에 교육감직인수위원회(이하 이 조에서 “인수위원회”라 한다)를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제28조제5항. 제3항 기간 경과 후 제소 지시 기한과 지시받은 교육감의 제소 기한. -/
abbrev litigation (directed filed : Prop) (daysAfterExpiry daysAfterDirection : Nat) : Prop :=
  directed ∧ daysAfterExpiry ≤ 7 ∧ filed ∧ daysAfterDirection ≤ 7

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제23조제1항. 겸직의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제24조제2항. 교육감후보자의 자격 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제24조제2항. 교육감후보자의 자격 중 ‘3년 이상’. -/
abbrev bound24p2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제24조제2항. 교육감후보자의 자격 중 ‘3년 이상’. -/
abbrev bound24p2n2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제24조의3. 교육감의 퇴직 중 각 호의 결합(어느 하나). -/
abbrev anyItem24s3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제28조제1항. 시ㆍ도의회 등의 의결에 대한 재의와 제소 중 ‘20일 이내’. -/
abbrev bound28p1 (days : Nat) : Prop :=
  days ≤ 20

/-- 제28조제2항. 시ㆍ도의회 등의 의결에 대한 재의와 제소 중 ‘3분의 2이상’. -/
abbrev ratio28p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제28조제3항. 시ㆍ도의회 등의 의결에 대한 재의와 제소 중 ‘20일 이내’. -/
abbrev bound28p3 (days : Nat) : Prop :=
  days ≤ 20

/-- 제28조제5항. 시ㆍ도의회 등의 의결에 대한 재의와 제소 중 ‘7일 이내’. -/
abbrev bound28p5 (days : Nat) : Prop :=
  days ≤ 7

/-- 제28조제5항. 시ㆍ도의회 등의 의결에 대한 재의와 제소 중 ‘7일 이내’. -/
abbrev bound28p5n2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제28조제6항. 시ㆍ도의회 등의 의결에 대한 재의와 제소 중 ‘7일 이내’. -/
abbrev bound28p6 (days : Nat) : Prop :=
  days ≤ 7

/-- 제29조제1항. 교육감의 선결처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제29조의2제1항. 의안의 제출 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem29s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제42조제5항. 교육감 협의체 중 ‘2개월 이내’. -/
abbrev bound42p5 (months : Nat) : Prop :=
  months ≤ 2

/-- 제50조의2제5항. 교육감직인수위원회의 설치 중 ‘10명 이내’. -/
abbrev bound50s2p5 (people : Nat) : Prop :=
  people ≤ 10

/-- 제59조. 벌칙 중 ‘2년 이하’. -/
abbrev bound59 (years : Nat) : Prop :=
  years ≤ 2

/-- 제59조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount59 (won : Nat) : Prop :=
  won ≤ 20000000

end KoreanLaw.LocalEducationAutonomy
