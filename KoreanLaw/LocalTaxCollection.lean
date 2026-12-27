import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 지방세징수법 -/

namespace KoreanLaw.LocalTaxCollection

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항제1호. 정의 선언. -/
def «정의».«체납자» : LegalTerm .localTaxCollection :=
  ⟨"체납자", "제2조제1항제1호", "“체납자”란 납세자로서 지방세를 납부기한까지 납부하지 아니한 자를 말한다."⟩

/-- 제2조제1항제2호. 정의 선언. -/
def «정의».«체납액» : LegalTerm .localTaxCollection :=
  ⟨"체납액", "제2조제1항제2호", "“체납액”이란 체납된 지방세와 체납처분비를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제32조제1항. 지방세 미완납자의 납기 경과 후 지자체장 문서 독촉과 제2차 납세의무자·제22조 제외. -/
abbrev demand (secondary unpaid article22 written : Prop) (daysPastDue : Nat) : Prop :=
  ¬secondary ∧ unpaid ∧ ¬article22 → written ∧ daysPastDue ≤ 50

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 납세증명서의 제출 및 발급 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제6조제2항. 미납지방세 등의 열람 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제7조제2항. 관허사업의 제한 중 ‘3회 이상’. -/
abbrev bound7p2 (times : Nat) : Prop :=
  times ≥ 3

/-- 제7조제2항. 관허사업의 제한 중 ‘30만원 이상’(원 단위). -/
abbrev amount7p2 (won : Nat) : Prop :=
  won ≥ 300000

/-- 제7조제3항. 관허사업의 제한 중 ‘30만원 이상’(원 단위). -/
abbrev amount7p3 (won : Nat) : Prop :=
  won ≥ 300000

/-- 제7조제3항. 관허사업의 제한 중 ‘100만원 이하’(원 단위). -/
abbrev amount7p3n2 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제8조제1항. 출국금지 요청 등 중 ‘3천만원 이상’(원 단위). -/
abbrev amount8p1 (won : Nat) : Prop :=
  won ≥ 30000000

/-- 제8조제1항. 출국금지 요청 등 중 ‘3천만원 이상’(원 단위). -/
abbrev amount8p1n2 (won : Nat) : Prop :=
  won ≥ 30000000

/-- 제8조제3항. 출국금지 요청 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제9조제1항. 체납 또는 정리보류 자료의 제공 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조제1항제2호. 체납 또는 정리보류 자료의 제공 중 ‘3회 이상’. -/
abbrev bound9p1i2 (times : Nat) : Prop :=
  times ≥ 3

/-- 제10조제1항. 외국인 체납자료 제공 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제10조제1항제1호. 외국인 체납자료 제공 등 중 ‘100만원 이상’(원 단위). -/
abbrev amount10p1i1 (won : Nat) : Prop :=
  won ≥ 1000000

/-- 제10조제1항제2호. 외국인 체납자료 제공 등 중 ‘3회 이상’. -/
abbrev bound10p1i2 (times : Nat) : Prop :=
  times ≥ 3

/-- 제10조제1항제2호. 외국인 체납자료 제공 등 중 ‘5만원 이상’(원 단위). -/
abbrev amount10p1i2 (won : Nat) : Prop :=
  won ≥ 50000

/-- 제11조제1항. 고액ㆍ상습체납자의 명단공개 중 ‘1천만원 이상’(원 단위). -/
abbrev amount11p1 (won : Nat) : Prop :=
  won ≥ 10000000

/-- 제11조제1항. 고액ㆍ상습체납자의 명단공개 중 ‘1천만원 이상’(원 단위). -/
abbrev amount11p1n2 (won : Nat) : Prop :=
  won ≥ 10000000

/-- 제11조제2항. 고액ㆍ상습체납자의 명단공개 중 ‘1천만원 이상’(원 단위). -/
abbrev amount11p2 (won : Nat) : Prop :=
  won ≥ 10000000

/-- 제11조제2항. 고액ㆍ상습체납자의 명단공개 중 ‘3천만원 이하’(원 단위). -/
abbrev amount11p2n2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제11조의3. 고액체납자의 거래정보등의 제공 요구 중 ‘1천만원 이상’(원 단위). -/
abbrev amount11s3 (won : Nat) : Prop :=
  won ≥ 10000000

/-- 제11조의4제1항. 고액ㆍ상습체납자의 감치 중 각 호의 결합(모두). -/
abbrev allItems11s4p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제11조의4제1항제1호. 고액ㆍ상습체납자의 감치 중 ‘3회 이상’. -/
abbrev bound11s4p1i1 (times : Nat) : Prop :=
  times ≥ 3

/-- 제11조의4제1항제2호. 고액ㆍ상습체납자의 감치 중 ‘1년 이상’. -/
abbrev bound11s4p1i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제11조의4제1항제3호. 고액ㆍ상습체납자의 감치 중 ‘5천만원 이상’(원 단위). -/
abbrev amount11s4p1i3 (won : Nat) : Prop :=
  won ≥ 50000000

/-- 제14조. 납부기한의 지정 중 ‘30일 이내’. -/
abbrev bound14 (days : Nat) : Prop :=
  days ≤ 30

/-- 제19조제2항. 지방자치단체의 징수금에 대한 납부의무 면제 중 ‘30일 이내’. -/
abbrev bound19p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제19조제3항. 지방자치단체의 징수금에 대한 납부의무 면제 중 ‘14일 이내’. -/
abbrev bound19p3 (days : Nat) : Prop :=
  days ≤ 14

/-- 제19조제4항. 지방자치단체의 징수금에 대한 납부의무 면제 중 ‘30일 이내’. -/
abbrev bound19p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제22조제1항. 납기 전 징수 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제24조의2제1항. 가족관계등록 전산정보자료 요청 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation24s2p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제25조. 납기 시작 전의 징수유예 중 각 호의 결합(어느 하나). -/
abbrev anyItem25 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제25조제4호. 납기 시작 전의 징수유예 중 ‘6개월 이상’. -/
abbrev bound25i4 (months : Nat) : Prop :=
  months ≥ 6

/-- 제25조의3제3항. 징수유예등의 신청 및 통지 중 ‘10일 이내’. -/
abbrev bound25s3p3 (days : Nat) : Prop :=
  days ≤ 10

/-- 제29조제1항. 징수유예등의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제32조제1항. 독촉과 최고 중 ‘50일 이내’. -/
abbrev bound32p1 (days : Nat) : Prop :=
  days ≤ 50

/-- 제32조제2항. 독촉과 최고 중 ‘10일 이내’. -/
abbrev bound32p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제32조제3항. 독촉과 최고 중 ‘20일 이내’. -/
abbrev bound32p3 (days : Nat) : Prop :=
  days ≤ 20

/-- 제33조제1항. 압류 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제33조제5항. 압류 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제36조. 체납처분에 따른 질문ㆍ검사권 중 각 호의 결합(어느 하나). -/
abbrev anyItem36 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제37조제2항. 참여자 설정 중 ‘2명 이상’. -/
abbrev bound37p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제38조제1항. 압류조서 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제63조제1항. 압류해제의 요건 중 각 호의 결합(어느 하나). -/
abbrev anyItem63p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제63조제2항. 압류해제의 요건 중 각 호의 결합(어느 하나). -/
abbrev anyItem63p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제68조제5항. 참가압류의 효력 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem68p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제68조제5항. 참가압류의 효력 등 중 ‘3개월 이내’. -/
abbrev bound68p5 (months : Nat) : Prop :=
  months ≤ 3

/-- 제72조제1항. 수의계약 중 각 호의 결합(어느 하나). -/
abbrev anyItem72p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제72조제1항제3호. 수의계약 중 ‘1천만원 미만’(원 단위). -/
abbrev amount72p1i3 (won : Nat) : Prop :=
  won < 10000000

/-- 제72조제1항제5호. 수의계약 중 ‘5회 이상’. -/
abbrev bound72p1i5 (times : Nat) : Prop :=
  times ≥ 5

/-- 제76조제2항. 공매보증금 중 ‘100분의 10 이상’. -/
abbrev ratio76p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제77조제1항. 매수인의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem77p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제83조제1항. 공매의 취소 및 공고 중 각 호의 결합(어느 하나). -/
abbrev anyItem83p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제86조. 공매공고의 등기 또는 등록 말소 중 각 호의 결합(어느 하나). -/
abbrev anyItem86 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제87조. 공매참가의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem87 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제91조제1항. 재공매 중 각 호의 결합(어느 하나). -/
abbrev anyItem91p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제92조제2항. 매각결정 및 매수대금의 납부기한 등 중 ‘10일 이내’. -/
abbrev bound92p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제92조의2제3항. 매수대금의 차액납부 중 각 호의 결합(어느 하나). -/
abbrev anyItem92s2p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제92조의2제5항. 매수대금의 차액납부 중 ‘30일 이내’. -/
abbrev bound92s2p5 (days : Nat) : Prop :=
  days ≤ 30

/-- 제92조의2제5항. 매수대금의 차액납부 중 ‘30일 이내’. -/
abbrev bound92s2p5n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제92조의2제5항. 매수대금의 차액납부 중 ‘30일 이내’. -/
abbrev bound92s2p5n3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제95조제1항. 매각결정의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem95p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제98조제1항. 배분기일의 지정 중 ‘30일 이내’. -/
abbrev bound98p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제98조제1항. 배분기일의 지정 중 ‘30일 이내’. -/
abbrev bound98p1n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제98조제1항. 배분기일의 지정 중 ‘30일 이내’. -/
abbrev bound98p1n3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제103조제1항. 배분금전의 예탁 중 각 호의 결합(어느 하나). -/
abbrev anyItem103p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제103조의2제1항. 예탁금에 대한 배분의 실시 중 각 호의 결합(어느 하나). -/
abbrev anyItem103s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제105조제1항. 체납처분 유예 중 각 호의 결합(어느 하나). -/
abbrev anyItem105p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제106조제1항. 정리보류 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem106p1 (item1 item2 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item4

end KoreanLaw.LocalTaxCollection
