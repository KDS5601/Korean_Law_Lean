import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 사행행위 등 규제 및 처벌 특례법 -/

namespace KoreanLaw.SpeculativeActs

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항제1호. 정의 선언. -/
def «정의».«사행행위» : LegalTerm .speculativeActs :=
  ⟨"사행행위", "제2조제1항제1호", "“사행행위”란 여러 사람으로부터 재물이나 재산상의 이익(이하 “재물등”이라 한다)을 모아 우연적(偶然的) 방법으로 득실(得失)을 결정하여 재산상의 이익이나 손실을 주는 행위를 말한다."⟩

/-- 제2조제1항제2호. 정의 선언. -/
def «정의».«사행행위영업» : LegalTerm .speculativeActs :=
  ⟨"사행행위영업", "제2조제1항제2호", "“사행행위영업”이란 다음 각 목의 어느 하나에 해당하는 영업을 말한다.\n가. 복권발행업(福券發行業): 특정한 표찰(컴퓨터프로그램 등 정보처리능력을 가진 장치에 의한 전자적 형태를 포함한다)을 이용하여 여러 사람으로부터 재물등을 모아 추첨 등의 방법으로 당첨자에게 재산상의 이익을 주고 다른 참가자에게 손실을 주는 행위를 하는 영업\n나. 현상업(懸賞業): 특정한 설문 또는 예측에 대하여 그 답을 제시하거나 예측이 적중하면 이익을 준다는 조건으로 응모자로부터 재물등을 모아 그 정답자나 적중자의 전부 또는 일부에게 재산상의 이익을 주고 다른 참가자에게 손실을 주는 행위를 하는 영업\n다. 그 밖의 사행행위업: 가목 및 나목 외에 영리를 목적으로 회전판돌리기, 추첨, 경품(景品) 등 사행심을 유발할 우려가 있는 기구 또는 방법 등을 이용하는 영업으로서 대통령령으로 정하는 영업"⟩

/-- 제2조제1항제3호. 정의 선언. -/
def «정의».«사행기구 제조업» : LegalTerm .speculativeActs :=
  ⟨"사행기구 제조업", "제2조제1항제3호", "“사행기구 제조업”이란 사행행위영업에 이용되는 기계, 기판(機板), 용구(用具) 또는 컴퓨터프로그램(이하 “사행기구”라 한다)을 제작ㆍ개조하거나 수리하는 영업을 말한다."⟩

/-- 제2조제1항제4호. 정의 선언. -/
def «정의».«사행기구 판매업» : LegalTerm .speculativeActs :=
  ⟨"사행기구 판매업", "제2조제1항제4호", "“사행기구 판매업”이란 사행기구를 판매하거나 수입(輸入)하는 영업을 말한다."⟩

/-- 제2조제1항제5호. 정의 선언. -/
def «정의».«투전기» : LegalTerm .speculativeActs :=
  ⟨"투전기", "제2조제1항제5호", "“투전기”란 동전ㆍ지폐 또는 그 대용품(代用品)을 넣으면 우연의 결과에 따라 재물등이 배출되어 이용자에게 재산상 이익이나 손실을 주는 기기를 말한다."⟩

/-- 제2조제1항제6호. 정의 선언. -/
def «정의».«사행성 유기기구» : LegalTerm .speculativeActs :=
  ⟨"사행성 유기기구", "제2조제1항제6호", "“사행성 유기기구”란 제5호의 투전기 외에 기계식 구슬치기 기구와 사행성 전자식 유기기구 등 사행심을 유발할 우려가 있는 기계ㆍ기구 등을 말한다."⟩

/-- 제26조제1항. 설치 선언. -/
def «설치».«영업자단체» : Institution .speculativeActs :=
  ⟨"영업자단체", "제26조제1항", .optional, "영업자등은 그 영업의 건전한 발전을 도모하기 위하여 영업의 종류별로 전국적 조직을 가지는 영업자단체(이하 “단체”라 한다)를 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제15조제3항. 사행기구 제조·판매업자의 해당 제품 검사일부터 3년간 기록 보존. -/
abbrev inspectionRecord (inspected keptForThreeYears : Prop) : Prop :=
  inspected → keptForThreeYears

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 허가의 요건 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제6조. 허가의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조제1항. 영업의 승계 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조제2항. 영업의 승계 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제9조제3항. 영업의 승계 등 중 ‘1개월 이내’. -/
abbrev bound9p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제19조제2항. 행정지도 및 시정명령 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제21조제1항. 행정처분 중 ‘3개월 이상’. -/
abbrev bound21p1 (months : Nat) : Prop :=
  months ≥ 3

/-- 제21조제2항. 행정처분 중 ‘6개월 이내’. -/
abbrev bound21p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제24조제2항. 폐쇄조치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem28 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제30조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제30조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound30p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제30조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount30p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제30조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제30조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound30p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제30조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount30p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제30조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p3 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14

/-- 제30조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound30p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제30조제3항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount30p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제31조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare31 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

end KoreanLaw.SpeculativeActs
