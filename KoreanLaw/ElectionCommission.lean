import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 선거관리위원회법 -/

namespace KoreanLaw.ElectionCommission

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제2항. 설치 선언. -/
def «설치».«읍ㆍ면ㆍ동선거관리위원회» : Institution .electionCommission :=
  ⟨"읍ㆍ면ㆍ동선거관리위원회", "제2조제2항", .qualified, "특별시ㆍ광역시ㆍ도(이하 \"市ㆍ道\"라 한다)와 구ㆍ시(區가 設置된 市는 제외한다)ㆍ군 및 읍ㆍ면(「지방자치법」 제7조제3항에 따른 행정면을 말한다. 이하 같다)ㆍ동(「지방자치법」 제7조제4항에 따른 행정동을 말한다. 이하 같다)에 각각 이에 대응하여 특별시ㆍ광역시ㆍ도선거관리위원회(이하 \"市ㆍ道選擧管理委員會\"라 한다)와 구ㆍ시ㆍ군선거관리위원회 및 읍ㆍ면ㆍ동선거관리위원회를 둔다. 다만, 구ㆍ시ㆍ군에는 인구수ㆍ투표구수ㆍ교통 기타 여건을 감안하여 중앙선거관리위원회규칙이 정하는 바에 따라 그 구역안에 2개이상의 구ㆍ시ㆍ군선거관리위원회를 둘 수 있다."⟩

/-- 제2조제2항. 설치 선언. -/
def «설치».«구ㆍ시ㆍ군선거관리위원회» : Institution .electionCommission :=
  ⟨"구ㆍ시ㆍ군선거관리위원회", "제2조제2항", .qualified, "특별시ㆍ광역시ㆍ도(이하 \"市ㆍ道\"라 한다)와 구ㆍ시(區가 設置된 市는 제외한다)ㆍ군 및 읍ㆍ면(「지방자치법」 제7조제3항에 따른 행정면을 말한다. 이하 같다)ㆍ동(「지방자치법」 제7조제4항에 따른 행정동을 말한다. 이하 같다)에 각각 이에 대응하여 특별시ㆍ광역시ㆍ도선거관리위원회(이하 \"市ㆍ道選擧管理委員會\"라 한다)와 구ㆍ시ㆍ군선거관리위원회 및 읍ㆍ면ㆍ동선거관리위원회를 둔다. 다만, 구ㆍ시ㆍ군에는 인구수ㆍ투표구수ㆍ교통 기타 여건을 감안하여 중앙선거관리위원회규칙이 정하는 바에 따라 그 구역안에 2개이상의 구ㆍ시ㆍ군선거관리위원회를 둘 수 있다."⟩

/-- 제2조제2항. 설치 선언. -/
def «설치».«특별시ㆍ광역시ㆍ도선거관리위원회» : Institution .electionCommission :=
  ⟨"특별시ㆍ광역시ㆍ도선거관리위원회", "제2조제2항", .qualified, "특별시ㆍ광역시ㆍ도(이하 \"市ㆍ道\"라 한다)와 구ㆍ시(區가 設置된 市는 제외한다)ㆍ군 및 읍ㆍ면(「지방자치법」 제7조제3항에 따른 행정면을 말한다. 이하 같다)ㆍ동(「지방자치법」 제7조제4항에 따른 행정동을 말한다. 이하 같다)에 각각 이에 대응하여 특별시ㆍ광역시ㆍ도선거관리위원회(이하 \"市ㆍ道選擧管理委員會\"라 한다)와 구ㆍ시ㆍ군선거관리위원회 및 읍ㆍ면ㆍ동선거관리위원회를 둔다. 다만, 구ㆍ시ㆍ군에는 인구수ㆍ투표구수ㆍ교통 기타 여건을 감안하여 중앙선거관리위원회규칙이 정하는 바에 따라 그 구역안에 2개이상의 구ㆍ시ㆍ군선거관리위원회를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제12항. 위원의 임명 및 위촉 중 ‘24시간이내’. -/
abbrev bound4p12 (hours : Nat) : Prop :=
  hours ≤ 24

/-- 제4조제12항. 위원의 임명 및 위촉 중 ‘24시간이내’. -/
abbrev bound4p12n2 (hours : Nat) : Prop :=
  hours ≤ 24

/-- 제4조제13항. 위원의 임명 및 위촉 중 ‘3인이내’. -/
abbrev bound4p13 (people : Nat) : Prop :=
  people ≤ 3

/-- 제6조제3항제1호. 상임위원 중 ‘5년이상’. -/
abbrev bound6p3i1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제6조제3항제2호. 상임위원 중 ‘5년이상’. -/
abbrev bound6p3i2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제6조제3항제3호. 상임위원 중 ‘2년이상’. -/
abbrev bound6p3i3 (years : Nat) : Prop :=
  years ≥ 2

/-- 제11조제1항. 회의소집 중 ‘3분의 1이상’. -/
abbrev ratio11p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제11조제1항. 회의소집 중 ‘3분의 1이상’. -/
abbrev ratio11p1n2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제15조의4제2항. 친족 채용사실의 신고 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation15s4p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제15조의5. 국회 보고 중 각 호의 결합(어느 하나). -/
abbrev anyItem15s5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제15조의5. 국회 보고 중 ‘매년’의 주기. -/
abbrev annual15s5 (years : Nat) : Prop :=
  years = 1

/-- 제17조제2항. 법령에 관한 의견표시등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

end KoreanLaw.ElectionCommission
