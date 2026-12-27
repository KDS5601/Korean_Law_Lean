import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 집회 및 시위에 관한 법률 -/

namespace KoreanLaw.Assembly

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«옥외집회» : LegalTerm .assembly :=
  ⟨"옥외집회", "제2조제1호", "\"옥외집회\"란 천장이 없거나 사방이 폐쇄되지 아니한 장소에서 여는 집회를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«시위» : LegalTerm .assembly :=
  ⟨"시위", "제2조제2호", "\"시위\"란 여러 사람이 공동의 목적을 가지고 도로, 광장, 공원 등 일반인이 자유로이 통행할 수 있는 장소를 행진하거나 위력(威力) 또는 기세(氣勢)를 보여, 불특정한 여러 사람의 의견에 영향을 주거나 제압(制壓)을 가하는 행위를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«주최자» : LegalTerm .assembly :=
  ⟨"주최자", "제2조제3호", "\"주최자(主催者)\"란 자기 이름으로 자기 책임 아래 집회나 시위를 여는 사람이나 단체를 말한다. 주최자는 주관자(主管者)를 따로 두어 집회 또는 시위의 실행을 맡아 관리하도록 위임할 수 있다. 이 경우 주관자는 그 위임의 범위 안에서 주최자로 본다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«질서유지인» : LegalTerm .assembly :=
  ⟨"질서유지인", "제2조제4호", "\"질서유지인\"이란 주최자가 자신을 보좌하여 집회 또는 시위의 질서를 유지하게 할 목적으로 임명한 자를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«질서유지선» : LegalTerm .assembly :=
  ⟨"질서유지선", "제2조제5호", "\"질서유지선\"이란 관할 경찰서장이나 시ㆍ도경찰청장이 적법한 집회 및 시위를 보호하고 질서유지나 원활한 교통 소통을 위하여 집회 또는 시위의 장소나 행진 구간을 일정하게 구획하여 설정한 띠, 방책(防柵), 차선(車線) 등의 경계 표지(標識)를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«경찰관서» : LegalTerm .assembly :=
  ⟨"경찰관서", "제2조제6호", "\"경찰관서\"란 국가경찰관서를 말한다."⟩

/-- 제21조제1항. 설치 선언. -/
def «설치».«집회ㆍ시위자문위원회» : Institution .assembly :=
  ⟨"집회ㆍ시위자문위원회", "제21조제1항", .optional, "집회 및 시위의 자유와 공공의 안녕 질서가 조화를 이루도록 하기 위하여 각급 경찰관서에 다음 각 호의 사항에 관하여 각급 경찰관서장의 자문 등에 응하는 집회ㆍ시위자문위원회(이하 이 조에서 \"위원회\"라 한다)를 둘 수 있다.\n1. 제8조에 따른 집회 또는 시위의 금지 또는 제한 통고\n2. 제9조제2항에 따른 이의 신청에 관한 재결\n3. 집회 또는 시위에 대한 사례 검토\n4. 집회 또는 시위 업무의 처리와 관련하여 필요한 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조제1항. 옥외집회ㆍ시위 개시 전 신고서 제출 시간 범위. -/
abbrev filingWindow (hoursBeforeStart : Nat) : Prop :=
  48 ≤ hoursBeforeStart ∧ hoursBeforeStart ≤ 720

/-- 제6조제2항. 신고서 접수 즉시 접수 일시를 적은 접수증 교부. -/
abbrev receipt (accepted issuedImmediately timeRecorded : Prop) : Prop :=
  accepted → issuedImmediately ∧ timeRecorded

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 집회 및 시위의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제7조제1항. 신고서의 보완 등 중 ‘12시간 이내’. -/
abbrev bound7p1 (hours : Nat) : Prop :=
  hours ≤ 12

/-- 제8조제1항. 집회 및 시위의 금지 또는 제한 통고 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제8조제1항. 집회 및 시위의 금지 또는 제한 통고 중 ‘48시간 이내’. -/
abbrev bound8p1 (hours : Nat) : Prop :=
  hours ≤ 48

/-- 제8조제5항. 집회 및 시위의 금지 또는 제한 통고 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조제1항. 집회 및 시위의 금지 통고에 대한 이의 신청 등 중 ‘10일 이내’. -/
abbrev bound9p1 (days : Nat) : Prop :=
  days ≤ 10

/-- 제9조제2항. 집회 및 시위의 금지 통고에 대한 이의 신청 등 중 ‘24시간 이내’. -/
abbrev bound9p2 (hours : Nat) : Prop :=
  hours ≤ 24

/-- 제9조제2항. 집회 및 시위의 금지 통고에 대한 이의 신청 등 중 ‘24시간 이내’. -/
abbrev bound9p2n2 (hours : Nat) : Prop :=
  hours ≤ 24

/-- 제11조. 옥외집회와 시위의 금지 장소 중 각 호의 결합(어느 하나). -/
abbrev anyItem11 (item1 item2 item3 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item5

/-- 제16조제2항. 주최자의 준수 사항 중 ‘18세 이상’. -/
abbrev bound16p2 (age : Nat) : Prop :=
  age ≥ 18

/-- 제16조제4항. 주최자의 준수 사항 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제20조제1항. 집회 또는 시위의 해산 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제21조제2항. 집회ㆍ시위자문위원회 중 ‘5명 이상 7명 이하’. -/
abbrev bound21p2 (people : Nat) : Prop :=
  people ≥ 5 ∧ people ≤ 7

/-- 제22조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound22p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제22조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound22p1n2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제22조제1항. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount22p1 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제22조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound22p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제22조제2항. 벌칙 중 ‘200만원 이하’(원 단위). -/
abbrev amount22p2 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제22조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound22p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제22조제3항. 벌칙 중 ‘100만원 이하’(원 단위). -/
abbrev amount22p3 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제22조제4항. 벌칙 중 ‘6개월 이하’. -/
abbrev bound22p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제22조제4항. 벌칙 중 ‘50만원 이하’(원 단위). -/
abbrev amount22p4 (won : Nat) : Prop :=
  won ≤ 500000

/-- 제23조제1호. 벌칙 중 ‘1년 이하’. -/
abbrev bound23i1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제23조제1호. 벌칙 중 ‘100만원 이하’(원 단위). -/
abbrev amount23i1 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제23조제2호. 벌칙 중 ‘6개월 이하’. -/
abbrev bound23i2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제23조제2호. 벌칙 중 ‘50만원 이하’(원 단위). -/
abbrev amount23i2 (won : Nat) : Prop :=
  won ≤ 500000

/-- 제23조제3호. 벌칙 중 ‘50만원 이하’(원 단위). -/
abbrev amount23i3 (won : Nat) : Prop :=
  won ≤ 500000

/-- 제24조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem24 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제24조. 벌칙 중 ‘6개월 이하’. -/
abbrev bound24 (months : Nat) : Prop :=
  months ≤ 6

/-- 제24조. 벌칙 중 ‘50만원 이하’(원 단위). -/
abbrev amount24 (won : Nat) : Prop :=
  won ≤ 500000

/-- 제26조제1항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount26p1 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.Assembly
