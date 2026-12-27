import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 초지법 -/

namespace KoreanLaw.Grassland

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«초지» : LegalTerm .grassland :=
  ⟨"초지", "제2조제1호", "“초지”란 다년생개량목초(多年生改良牧草)의 재배에 이용되는 토지 및 사료작물재배지와 목장도로ㆍ진입도로ㆍ축사 및 농림축산식품부령으로 정하는 부대시설을 위한 토지를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«사료작물재배지» : LegalTerm .grassland :=
  ⟨"사료작물재배지", "제2조제2호", "“사료작물재배지”란 조사료(粗飼料)를 생산하기 위하여 일년생작물을 재배하는 토지를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«미개간지» : LegalTerm .grassland :=
  ⟨"미개간지", "제2조제3호", "“미개간지”란 임야, 황무지, 자연생초지(自然生草地), 소택지(沼澤地), 폐염전(廢鹽田), 폐천부지(廢川敷地), 방조제가 구축된 간척지 등 법적 지목(地目)에 상관없이 초지를 조성하는 데에 적합한 토지(초지조성을 위하여 필수적이라고 인정되는 농지를 포함한다)로서 초지로 이용되고 있지 아니하는 토지를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«초지의 전용» : LegalTerm .grassland :=
  ⟨"초지의 전용", "제2조제4호", "“초지의 전용”이란 초지의 형질을 변경하거나 초지의 이용에 장해가 되는 시설 또는 구조물을 설치하는 등 초지를 초지 외의 목적으로 사용하는 것을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«초지조성단가» : LegalTerm .grassland :=
  ⟨"초지조성단가", "제2조제5호", "“초지조성단가”(草地造成單價)란 초지 1제곱미터를 조성하는 데 필요한 비용으로서 농림축산식품부장관이 매년 산출ㆍ고시하는 비용을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제32조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제30조 또는 제31조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제5호. 정의 중 ‘매년’의 주기. -/
abbrev annual2i5 (years : Nat) : Prop :=
  years = 1

/-- 제3조제1항. 초지조성의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제5조제2항. 초지조성의 허가 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제12조. 허가의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem12 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제12조제1호. 허가의 취소 중 ‘1년 이상’. -/
abbrev bound12i1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제15조의2제1항제1호. 사유 미개간지의 임차조성 등 중 ‘5년 이상’. -/
abbrev bound15s2p1i1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제17조제3항. 국유지ㆍ공유지의 대부 중 ‘5년 이상’. -/
abbrev bound17p3 (years : Nat) : Prop :=
  years ≥ 5

/-- 제18조. 국유지ㆍ공유지의 대부료 중 ‘100분의 1 이내’. -/
abbrev ratio18 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 1 * base

/-- 제21조의2제2항. 초지에서의 행위제한 중 ‘5일 이내’. -/
abbrev bound21s2p2 (days : Nat) : Prop :=
  days ≤ 5

/-- 제23조제1항. 초지의 전용 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제23조제6항. 초지의 전용 등 중 ‘35일 이내’. -/
abbrev bound23p6 (days : Nat) : Prop :=
  days ≤ 35

/-- 제23조제10항. 초지의 전용 등 중 ‘매년’의 주기. -/
abbrev annual23p10 (years : Nat) : Prop :=
  years = 1

/-- 제23조의2제1항. 전용허가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제23조의2제1항제3호. 전용허가의 취소 등 중 ‘2년 이상’. -/
abbrev bound23s2p1i3 (years : Nat) : Prop :=
  years ≥ 2

/-- 제23조의2제1항제3호. 전용허가의 취소 등 중 ‘1년 이상’. -/
abbrev bound23s2p1i3n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제24조. 초지관리 실태조사 중 ‘1회 이상’. -/
abbrev bound24 (times : Nat) : Prop :=
  times ≥ 1

/-- 제24조의2제1항. 초지로서의 관리가 불가능한 초지에 대한 조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem24s2p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제24조의2제1항제4호. 초지로서의 관리가 불가능한 초지에 대한 조치 중 ‘2년 이상’. -/
abbrev bound24s2p1i4 (years : Nat) : Prop :=
  years ≥ 2

/-- 제27조제1항. 원상회복 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제29조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem29 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제30조제1항. 벌칙 중 ‘1년 이하’. -/
abbrev bound30p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제30조제1항. 벌칙 중 ‘3배 이하’. -/
abbrev bound30p1n2 (multiple : Nat) : Prop :=
  multiple ≤ 3

/-- 제30조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound30p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제30조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount30p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제31조. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount31 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제32조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare32 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

end KoreanLaw.Grassland
