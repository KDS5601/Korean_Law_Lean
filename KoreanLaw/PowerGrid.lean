import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국가기간 전력망 확충 특별법 -/

namespace KoreanLaw.PowerGrid

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«송전ㆍ변전설비» : LegalTerm .powerGrid :=
  ⟨"송전ㆍ변전설비", "제2조제1호", "“송전ㆍ변전설비”란 송전탑, 송전선로, 변전소 등 송전(送電) 및 변전(變電)을 위한 전기사업용 전기설비와 그 부대시설을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«국가기간 전력망 설비» : LegalTerm .powerGrid :=
  ⟨"국가기간 전력망 설비", "제2조제2호", "“국가기간 전력망 설비”란 「전기사업법」 제25조제6항제3호에 따른 주요 송전ㆍ변전설비계획에 포함된 34만5천볼트 이상인 송전ㆍ변전설비로서 다음 각 목의 어느 하나에 해당하는 설비 중 제8조제2항제1호에 따라 지정받은 설비를 말한다.\n가. 「국가첨단전략산업 경쟁력 강화 및 보호에 관한 특별조치법」 제2조제3호에 따른 국가첨단전략산업 특화단지에 전기를 공급하기 위한 송전ㆍ변전설비\n나. 「재생에너지 개발ㆍ이용ㆍ보급 촉진법」 제2조제2호에 따른 재생에너지(이하 “재생에너지”라 한다)를 이용하여 생산된 전기를 공급하기 위한 송전ㆍ변전설비\n다. 「원자력안전법」 제2조제1호에 따른 원자력을 사용하여 생산된 전기를 공급하기 위한 송전ㆍ변전설비"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«국가기간 전력망 개발사업» : LegalTerm .powerGrid :=
  ⟨"국가기간 전력망 개발사업", "제2조제3호", "“국가기간 전력망 개발사업”(이하 “개발사업”이라 한다)이란 국가기간 전력망 설비를 설치하는 사업과 이와 관련한 시설의 조성 등을 위하여 대통령령으로 정하는 사업을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«전력계통» : LegalTerm .powerGrid :=
  ⟨"전력계통", "제2조제4호", "“전력계통”이란 「전기사업법」 제2조제14호에 따른 전력계통을 말한다."⟩

/-- 제8조제1항. 설치 선언. -/
def «설치».«국가기간 전력망확충위원회» : Institution .powerGrid :=
  ⟨"국가기간 전력망확충위원회", "제8조제1항", .required, "국가기간 전력망 설비 확충에 대한 중요사항을 심의ㆍ의결하기 위하여 국무총리 소속으로 국가기간 전력망확충위원회(이하 “전력망위원회”라 한다)를 둔다."⟩

/-- 제9조제5항. 설치 선언. -/
def «설치».«전력망확충실무위원회» : Institution .powerGrid :=
  ⟨"전력망확충실무위원회", "제9조제5항", .required, "전력망위원회에서 심의ㆍ의결하는 사항을 미리 검토ㆍ조정하고 대통령령으로 정하는 바에 따라 전력망위원회로부터 위임된 사항을 처리하기 위하여 국가기간 전력망확충실무위원회(이하 “실무위원회”라 한다)를 두며, 실무위원회의 위원장은 기후에너지환경부장관이 지명하는 기후에너지환경부차관이 된다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조제1항. 국가기간 전력망 확충 기본계획. 5년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항. 국가기간 전력망 확충 기본계획 중 ‘5년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 5

/-- 제6조제2항. 국가기간 전력망 확충 기본계획 중 각 호의 결합(모두). -/
abbrev allItems6p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제6조제8항. 국가기간 전력망 확충 기본계획 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6p8 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제8조제5항. 국가기간 전력망확충위원회 설치 중 ‘매년’의 주기. -/
abbrev annual8p5 (years : Nat) : Prop :=
  years = 1

/-- 제11조제5항. 실시계획의 수립 및 승인 중 ‘60일 이내’. -/
abbrev bound11p5 (days : Nat) : Prop :=
  days ≤ 60

/-- 제12조제2항. 실시계획의 공고ㆍ열람 및 주민등의 의견청취 중 ‘14일 이상’. -/
abbrev bound12p2 (days : Nat) : Prop :=
  days ≥ 14

/-- 제13조제3항. 다른 법률에 따른 인허가등의 의제 중 ‘30일 이내’. -/
abbrev bound13p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제14조제2항. 국가기간 전력망 설비의 입지선정에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제15조제1항. 「환경영향평가법」의 적용 특례 중 ‘45일 이내’. -/
abbrev bound15p1 (days : Nat) : Prop :=
  days ≤ 45

/-- 제15조제4항. 「환경영향평가법」의 적용 특례 중 ‘2회 이하’. -/
abbrev bound15p4 (times : Nat) : Prop :=
  times ≤ 2

/-- 제16조제2항. 「자연재해대책법」의 적용 특례 중 ‘20일 이내’. -/
abbrev bound16p2 (days : Nat) : Prop :=
  days ≤ 20

/-- 제17조제3항. 부대공사인허가등의 신속처리 특례 중 ‘30일 이내’. -/
abbrev bound17p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제18조제2항. 규제개선의 신청 등 중 ‘15일 이내’. -/
abbrev bound18p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제18조제3항. 규제개선의 신청 등 중 ‘45일 이내’. -/
abbrev bound18p3 (days : Nat) : Prop :=
  days ≤ 45

/-- 제18조제3항. 규제개선의 신청 등 중 ‘30일 이내’. -/
abbrev bound18p3n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제18조제5항. 규제개선의 신청 등 중 ‘1개월 이내’. -/
abbrev bound18p5 (months : Nat) : Prop :=
  months ≤ 1

/-- 제18조제5항. 규제개선의 신청 등 중 ‘30일 이내’. -/
abbrev bound18p5n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제19조제2항. 규제개선 관리 및 감독 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제31조. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem31 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제32조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound32p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제32조제1항. 벌칙 중 ‘3배 이상 5배 이하’. -/
abbrev bound32p1n2 (multiple : Nat) : Prop :=
  multiple ≥ 3 ∧ multiple ≤ 5

/-- 제32조제1항. 벌칙 중 ‘10억원 이하’(원 단위). -/
abbrev amount32p1 (won : Nat) : Prop :=
  won ≤ 1000000000

/-- 제32조제2항. 벌칙 중 ‘5억원 이상’(원 단위). -/
abbrev amount32p2 (won : Nat) : Prop :=
  won ≥ 500000000

/-- 제32조제2항제1호. 벌칙 중 ‘5년 이상’. -/
abbrev bound32p2i1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제32조제2항제1호. 벌칙 중 ‘50억원 이상’(원 단위). -/
abbrev amount32p2i1 (won : Nat) : Prop :=
  won ≥ 5000000000

/-- 제32조제2항제2호. 벌칙 중 ‘3년 이상’. -/
abbrev bound32p2i2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제32조제2항제2호. 벌칙 중 ‘5억원 이상’(원 단위). -/
abbrev amount32p2i2 (won : Nat) : Prop :=
  won ≥ 500000000

/-- 제32조제2항제2호. 벌칙 중 ‘50억원 미만’(원 단위). -/
abbrev amount32p2i2n2 (won : Nat) : Prop :=
  won < 5000000000

/-- 제33조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount33p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.PowerGrid
