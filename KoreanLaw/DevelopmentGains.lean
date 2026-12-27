import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 개발이익 환수에 관한 법률 -/

namespace KoreanLaw.DevelopmentGains

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«개발이익» : LegalTerm .developmentGains :=
  ⟨"개발이익", "제2조제1호", "\"개발이익\"이란 개발사업의 시행이나 토지이용계획의 변경, 그 밖에 사회적ㆍ경제적 요인에 따라 정상지가(正常地價)상승분을 초과하여 개발사업을 시행하는 자(이하 \"사업시행자\"라 한다)나 토지 소유자에게 귀속되는 토지 가액의 증가분을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«개발사업» : LegalTerm .developmentGains :=
  ⟨"개발사업", "제2조제2호", "\"개발사업\"이란 국가나 지방자치단체로부터 인가ㆍ허가ㆍ면허 등(신고를 포함하며, 이하 \"인가등\"이라 한다)을 받아 시행하는 택지개발사업이나 산업단지개발사업 등 제5조에 따른 사업을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«정상지가상승분» : LegalTerm .developmentGains :=
  ⟨"정상지가상승분", "제2조제3호", "\"정상지가상승분\"이란 금융기관의 정기예금 이자율 또는 「부동산 거래신고 등에 관한 법률」 제19조에 따라 국토교통부장관이 조사한 평균지가변동률(그 개발사업 대상 토지가 속하는 해당 시ㆍ군ㆍ자치구의 평균지가변동률을 말한다) 등을 고려하여 대통령령으로 정하는 기준에 따라 산정한 금액을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«개발부담금» : LegalTerm .developmentGains :=
  ⟨"개발부담금", "제2조제4호", "\"개발부담금\"이란 개발이익 중 이 법에 따라 특별자치시장ㆍ특별자치도지사ㆍ시장ㆍ군수 또는 구청장(구청장은 자치구의 구청장을 말하며, 이하 \"시장ㆍ군수ㆍ구청장\"이라 한다)이 부과ㆍ징수하는 금액을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 대상 사업 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제6조제2항. 납부 의무자 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제7조제2항. 부과 제외 및 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제7조제3항. 부과 제외 및 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제9조제1항제1호. 기준 시점 중 ‘5년 이내’. -/
abbrev bound9p1i1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제9조제1항제1호. 기준 시점 중 ‘2년 이상’. -/
abbrev bound9p1i1n2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제14조제1항. 부담금의 결정ㆍ부과 중 ‘5개월 이내’. -/
abbrev bound14p1 (months : Nat) : Prop :=
  months ≤ 5

/-- 제17조제2항. 시효 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제17조제3항. 시효 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제18조제1항. 납부 중 ‘6개월 이내’. -/
abbrev bound18p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제19조제1항. 납부 기일 전 징수 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제20조제1항. 납부의 연기 및 분할 납부 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제20조제3항. 납부의 연기 및 분할 납부 중 ‘1년 이상’. -/
abbrev bound20p3 (years : Nat) : Prop :=
  years ≥ 1

/-- 제21조제1항. 납부 독촉 및 가산금 중 ‘10일 이내’. -/
abbrev bound21p1 (days : Nat) : Prop :=
  days ≤ 10

/-- 제23조제1항. 결손처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제25조제1항. 자료의 통보 중 ‘15일 이내’. -/
abbrev bound25p1 (days : Nat) : Prop :=
  days ≤ 15

/-- 제25조제2항. 자료의 통보 중 ‘15일 이내’. -/
abbrev bound25p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제28조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound28p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제28조제1항. 벌칙 중 ‘3배 이하’. -/
abbrev bound28p1n2 (multiple : Nat) : Prop :=
  multiple ≤ 3

/-- 제29조제1항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount29p1 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.DevelopmentGains
