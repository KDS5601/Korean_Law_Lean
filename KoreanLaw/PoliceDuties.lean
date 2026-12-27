import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 경찰관 직무집행법 -/

namespace KoreanLaw.PoliceDuties

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제10조제2항. 정의 선언. -/
def «정의».«경찰장비» : LegalTerm .policeDuties :=
  ⟨"경찰장비", "제10조제2항", "제1항 본문에서 \"경찰장비\"란 무기, 경찰장구(警察裝具), 경찰착용기록장치, 최루제(催淚劑)와 그 발사장치, 살수차, 감식기구(鑑識機具), 해안 감시기구, 통신기기, 차량ㆍ선박ㆍ항공기 등 경찰이 직무를 수행할 때 필요한 장치와 기구를 말한다."⟩

/-- 제10조의2제2항. 정의 선언. -/
def «정의».«경찰장구» : LegalTerm .policeDuties :=
  ⟨"경찰장구", "제10조의2제2항", "제1항에서 \"경찰장구\"란 경찰관이 휴대하여 범인 검거와 범죄 진압 등의 직무 수행에 사용하는 수갑, 포승(捕繩), 경찰봉, 방패 등을 말한다."⟩

/-- 제10조의4제2항. 정의 선언. -/
def «정의».«무기» : LegalTerm .policeDuties :=
  ⟨"무기", "제10조의4제2항", "제1항에서 \"무기\"란 사람의 생명이나 신체에 위해를 끼칠 수 있도록 제작된 권총ㆍ소총ㆍ도검 등을 말한다."⟩

/-- 제10조의5제2항. 정의 선언. -/
def «정의».«경찰착용기록장치» : LegalTerm .policeDuties :=
  ⟨"경찰착용기록장치", "제10조의5제2항", "이 법에서 \"경찰착용기록장치\"란 경찰관이 신체에 착용 또는 휴대하여 직무수행 과정을 근거리에서 영상ㆍ음성으로 기록할 수 있는 기록장치 또는 그 밖에 이와 유사한 기능을 갖춘 기계장치를 말한다."⟩

/-- 제11조의2제3항. 설치 선언. -/
def «설치».«손실보상심의위원회» : Institution .policeDuties :=
  ⟨"손실보상심의위원회", "제11조의2제3항", .required, "제1항에 따른 손실보상신청 사건을 심의하기 위하여 손실보상심의위원회를 둔다."⟩

/-- 제11조의3제2항. 설치 선언. -/
def «설치».«보상금심사위원회» : Institution .policeDuties :=
  ⟨"보상금심사위원회", "제11조의3제2항", .required, "경찰청장등은 제1항에 따른 보상금 지급의 심사를 위하여 대통령령으로 정하는 바에 따라 각각 보상금심사위원회를 설치ㆍ운영하여야 한다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항. 불심검문 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제4조제1항. 보호조치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제6조의2. 접경지역에서의 범죄의 예방과 제지 중 각 호의 결합(어느 하나). -/
abbrev anyItem6s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제10조의2제1항제1호. 경찰장구의 사용 중 ‘3년 이상’. -/
abbrev bound10s2p1i1 (years : Nat) : Prop :=
  years ≥ 3

/-- 제10조의5제1항. 경찰착용기록장치의 사용 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s5p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제11조의2제1항. 손실보상 중 각 호의 결합(어느 하나). -/
abbrev anyItem11s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조의3제1항. 범인검거 등 공로자 보상 중 각 호의 결합(어느 하나). -/
abbrev anyItem11s3p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제11조의3제3항. 범인검거 등 공로자 보상 중 ‘5명 이내’. -/
abbrev bound11s3p3 (people : Nat) : Prop :=
  people ≤ 5

/-- 제12조. 벌칙 중 ‘1년 이하’. -/
abbrev bound12 (years : Nat) : Prop :=
  years ≤ 1

/-- 제12조. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount12 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.PoliceDuties
