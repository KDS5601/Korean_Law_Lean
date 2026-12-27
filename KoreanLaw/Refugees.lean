import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 난민법 -/

namespace KoreanLaw.Refugees

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«난민» : LegalTerm .refugees :=
  ⟨"난민", "제2조제1호", "\"난민\"이란 인종, 종교, 국적, 특정 사회집단의 구성원인 신분 또는 정치적 견해를 이유로 박해를 받을 수 있다고 인정할 충분한 근거가 있는 공포로 인하여 국적국의 보호를 받을 수 없거나 보호받기를 원하지 아니하는 외국인 또는 그러한 공포로 인하여 대한민국에 입국하기 전에 거주한 국가(이하 \"상주국\"이라 한다)로 돌아갈 수 없거나 돌아가기를 원하지 아니하는 무국적자인 외국인을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«난민으로 인정된 사람» : LegalTerm .refugees :=
  ⟨"난민으로 인정된 사람", "제2조제2호", "\"난민으로 인정된 사람\"(이하 \"난민인정자\"라 한다)이란 이 법에 따라 난민으로 인정을 받은 외국인을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«인도적 체류 허가를 받은 사람» : LegalTerm .refugees :=
  ⟨"인도적 체류 허가를 받은 사람", "제2조제3호", "\"인도적 체류 허가를 받은 사람\"(이하 \"인도적체류자\"라 한다)이란 제1호에는 해당하지 아니하지만 고문 등의 비인도적인 처우나 처벌 또는 그 밖의 상황으로 인하여 생명이나 신체의 자유 등을 현저히 침해당할 수 있다고 인정할 만한 합리적인 근거가 있는 사람으로서 대통령령으로 정하는 바에 따라 법무부장관으로부터 체류허가를 받은 외국인을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«난민인정을 신청한 사람» : LegalTerm .refugees :=
  ⟨"난민인정을 신청한 사람", "제2조제4호", "\"난민인정을 신청한 사람\"(이하 \"난민신청자\"라 한다)이란 대한민국에 난민인정을 신청한 외국인으로서 다음 각 목의 어느 하나에 해당하는 사람을 말한다.\n가. 난민인정 신청에 대한 심사가 진행 중인 사람\n나. 난민불인정결정이나 난민불인정결정에 대한 이의신청의 기각결정을 받고 이의신청의 제기기간이나 행정심판 또는 행정소송의 제기기간이 지나지 아니한 사람\n다. 난민불인정결정에 대한 행정심판 또는 행정소송이 진행 중인 사람"⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«재정착희망난민» : LegalTerm .refugees :=
  ⟨"재정착희망난민", "제2조제5호", "\"재정착희망난민\"이란 대한민국 밖에 있는 난민 중 대한민국에서 정착을 희망하는 외국인을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«외국인» : LegalTerm .refugees :=
  ⟨"외국인", "제2조제6호", "\"외국인\"이란 대한민국의 국적을 가지지 아니한 사람을 말한다."⟩

/-- 제25조제1항. 설치 선언. -/
def «설치».«난민위원회» : Institution .refugees :=
  ⟨"난민위원회", "제25조제1항", .required, "제21조에 따른 이의신청에 대한 심의를 하기 위하여 법무부에 난민위원회(이하 \"위원회\"라 한다)를 둔다."⟩

/-- 제25조제3항. 설치 선언. -/
def «설치».«분과위원회» : Institution .refugees :=
  ⟨"분과위원회", "제25조제3항", .optional, "위원회에 분과위원회를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제3항. 출입국항에서 하는 신청 중 ‘7일 이내’. -/
abbrev bound6p3 (days : Nat) : Prop :=
  days ≤ 7

/-- 제8조제5항. 난민인정 심사 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제8조제5항제3호. 난민인정 심사 중 ‘1년 이상’. -/
abbrev bound8p5i3 (years : Nat) : Prop :=
  years ≥ 1

/-- 제8조제6항. 난민인정 심사 중 ‘3회 이상’. -/
abbrev bound8p6 (times : Nat) : Prop :=
  times ≥ 3

/-- 제18조제2항. 난민의 인정 등 중 ‘30일 이내’. -/
abbrev bound18p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제19조. 난민인정의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem19 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제20조제2항. 신원확인을 위한 보호 중 ‘10일 이내’. -/
abbrev bound20p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제21조제1항. 이의신청 중 ‘30일 이내’. -/
abbrev bound21p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제21조제7항. 이의신청 중 ‘6개월 이내’. -/
abbrev bound21p7 (months : Nat) : Prop :=
  months ≤ 6

/-- 제22조제2항. 난민인정결정의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제22조제3항. 난민인정결정의 취소 등 중 ‘30일 이내’. -/
abbrev bound22p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제25조제2항. 난민위원회의 설치 및 구성 중 ‘15명 이하’. -/
abbrev bound25p2 (people : Nat) : Prop :=
  people ≤ 15

/-- 제26조제1항. 위원의 임명 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제47조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem47 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제47조. 벌칙 중 ‘1년 이하’. -/
abbrev bound47 (years : Nat) : Prop :=
  years ≤ 1

/-- 제47조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount47 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.Refugees
