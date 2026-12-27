import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 토지이용규제 기본법 -/

namespace KoreanLaw.LandRegulation

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«지역ㆍ지구등» : LegalTerm .landRegulation :=
  ⟨"지역ㆍ지구등", "제2조제1호", "“지역ㆍ지구등”이란 지역ㆍ지구ㆍ구역ㆍ권역ㆍ단지ㆍ도시ㆍ군계획시설 등 명칭에 관계없이 개발행위를 제한하거나 토지이용과 관련된 인가ㆍ허가 등을 받도록 하는 등 토지의 이용 및 보전에 관한 제한을 하는 일단(一團)의 토지(토지와 연접한 해수면으로서 토지와 같이 제한되는 경우에는 그 해수면을 포함한다. 이하 같다)로서 제5조 각 호에 규정된 것을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«규제안내서» : LegalTerm .landRegulation :=
  ⟨"규제안내서", "제2조제2호", "“규제안내서”란 국민이 주택ㆍ공장 등 대통령령으로 정하는 시설을 설치하기 위하여 관계 법령 또는 자치법규에 따라 받아야 하는 인가ㆍ허가 등의 기준, 절차, 구비서류 등을 적은 안내서를 말한다."⟩

/-- 제15조제1항. 설치 선언. -/
def «설치».«토지이용규제심의위원회» : Institution .landRegulation :=
  ⟨"토지이용규제심의위원회", "제15조제1항", .required, "지역ㆍ지구등의 신설 등에 관한 사항을 심의하기 위하여 국토교통부에 토지이용규제심의위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제16조제1항. 위원회 규모와 위원장ㆍ부위원장. -/
abbrev officers (seats chairs vice : Nat) : Prop :=
  chairs = 1 ∧ vice = 1 ∧ 2 ≤ seats ∧ seats ≤ 20

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조의3제1항. 직권심의 및 권고 중 각 호의 결합(어느 하나). -/
abbrev anyItem6s3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조제2항. 규제안내서 중 ‘30일 이내’. -/
abbrev bound11p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제11조제4항. 규제안내서 중 각 호의 결합(모두). -/
abbrev allItems11p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제13조제1항. 지역ㆍ지구등의 지정과 운영 실적 등의 평가 중 ‘2년마다’. -/
abbrev cycle13p1 (years : Nat) : Prop :=
  years = 2

/-- 제14조. 행위제한 내용 및 절차에 대한 평가 중 ‘매년’의 주기. -/
abbrev annual14 (years : Nat) : Prop :=
  years = 1

/-- 제16조제1항. 위원회의 구성 등 중 ‘20명 이내’. -/
abbrev bound16p1 (people : Nat) : Prop :=
  people ≤ 20

/-- 제17조제1항. 위원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제19조제2항. 회의의 소집 및 의결정족수 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes19p2 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제24조. 벌칙 적용 시의 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem24 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

end KoreanLaw.LandRegulation
