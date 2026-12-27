import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 부동산투자회사법 -/

namespace KoreanLaw.RealEstateInvestment

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«부동산투자회사» : LegalTerm .realEstateInvestment :=
  ⟨"부동산투자회사", "제2조제1호", "“부동산투자회사”란 자산을 부동산에 투자하여 운용하는 것을 주된 목적으로 제3조부터 제8조까지, 제11조의2, 제45조 및 제49조의2제1항에 적합하게 설립된 회사로서 다음 각 목의 회사를 말한다.\n가. 자기관리 부동산투자회사: 자산운용 전문인력을 포함한 임직원을 상근으로 두고 자산의 투자ㆍ운용을 직접 수행하는 회사\n나. 위탁관리 부동산투자회사: 자산의 투자ㆍ운용을 자산관리회사에 위탁하는 회사\n다. 기업구조조정 부동산투자회사: 제49조의2제1항 각 호의 부동산을 투자 대상으로 하며 자산의 투자ㆍ운용을 자산관리회사에 위탁하는 회사"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«증권» : LegalTerm .realEstateInvestment :=
  ⟨"증권", "제2조제2호", "“증권”이란 「자본시장과 금융투자업에 관한 법률」 제4조제1항의 증권 및 같은 법 제5조제2항의 장내파생상품을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«부동산관련 증권» : LegalTerm .realEstateInvestment :=
  ⟨"부동산관련 증권", "제2조제3호", "“부동산관련 증권”이란 다음 각 목의 것을 말한다.\n가. 부동산투자회사의 주식 및 사채\n나. 「자본시장과 금융투자업에 관한 법률」 제9조제21항의 집합투자증권 중 부동산과 관련되는 것으로서 대통령령으로 정하는 것\n다. 「자산유동화에 관한 법률」에 따른 유동화증권 중 부동산과 관련되는 것으로서 대통령령으로 정하는 것\n라. 「주택저당채권유동화회사법」 및 「한국주택금융공사법」에 따른 주택저당채권담보부채권 및 주택저당증권\n마. 「주택도시기금법」에 따른 국민주택채권\n바. 「도시철도법」에 따른 도시철도채권\n사. 그 밖에 부동산과 관련되는 증권으로서 대통령령으로 정하는 것"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«부동산개발사업» : LegalTerm .realEstateInvestment :=
  ⟨"부동산개발사업", "제2조제4호", "“부동산개발사업”이란 다음 각 목의 어느 하나에 해당하는 사업을 말한다.\n가. 토지를 택지ㆍ공장용지 등으로 개발하는 사업\n나. 공유수면을 매립하여 토지를 조성하는 사업\n다. 건축물이나 그 밖의 인공구조물을 신축하거나 재축(再築)하는 사업\n라. 그 밖에 가목부터 다목까지의 사업과 유사한 사업으로 대통령령으로 정하는 사업"⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«자산관리회사» : LegalTerm .realEstateInvestment :=
  ⟨"자산관리회사", "제2조제5호", "“자산관리회사”란 위탁관리 부동산투자회사 또는 기업구조조정 부동산투자회사의 위탁을 받아 자산의 투자ㆍ운용업무를 수행하는 것을 목적으로 제22조의3에 따라 설립된 회사를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제31조제1항. 부동산투자회사의 다른 업무 취급에 필요한 법령상 근거. -/
abbrev otherBusiness (undertaken underThisAct underOtherLaw : Prop) : Prop :=
  undertaken → underThisAct ∨ underOtherLaw

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항. 설립 자본금 중 ‘5억원 이상’(원 단위). -/
abbrev amount6p1 (won : Nat) : Prop :=
  won ≥ 500000000

/-- 제6조제2항. 설립 자본금 중 ‘3억원 이상’(원 단위). -/
abbrev amount6p2 (won : Nat) : Prop :=
  won ≥ 300000000

/-- 제7조. 발기인 중 각 호의 결합(어느 하나). -/
abbrev anyItem7 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제8조의2제1항. 자기관리 부동산투자회사의 설립보고 등 중 ‘10일 이내’. -/
abbrev bound8s2p1 (days : Nat) : Prop :=
  days ≤ 10

/-- 제8조의2제4항. 자기관리 부동산투자회사의 설립보고 등 중 ‘6개월 이내’. -/
abbrev bound8s2p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제9조의2제1항제2호. 등록 중 ‘100분의 30 이상’. -/
abbrev ratio9s2p1i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 30 * base

/-- 제9조의2제3항. 등록 중 ‘20일 이내’. -/
abbrev bound9s2p3 (days : Nat) : Prop :=
  days ≤ 20

/-- 제9조의2제5항. 등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem9s2p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제11조제1항. 자기관리 부동산투자회사 주요 출자자의 적격성 심사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조제3항. 자기관리 부동산투자회사 주요 출자자의 적격성 심사 등 중 ‘6개월 이내’. -/
abbrev bound11p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제11조제5항. 자기관리 부동산투자회사 주요 출자자의 적격성 심사 등 중 ‘30일 이내’. -/
abbrev bound11p5 (days : Nat) : Prop :=
  days ≤ 30

/-- 제11조제5항. 자기관리 부동산투자회사 주요 출자자의 적격성 심사 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation11p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제12조제2항. 주주총회의 결의사항 중 ‘2주 이내’. -/
abbrev bound12p2 (weeks : Nat) : Prop :=
  weeks ≤ 2

/-- 제12조제3항. 주주총회의 결의사항 중 ‘3분의 2 이상’. -/
abbrev ratio12p3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제14조제2항. 이사의 자격 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조의2제2항. 감사의 자격 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14s2p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제14조의3제2항. 법인이사 및 감독이사의 선임 중 ‘2명 이상’. -/
abbrev bound14s3p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제14조의5제2항. 법인이사의 직무 중 각 호의 결합(어느 하나). -/
abbrev anyItem14s5p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제14조의5제5항. 법인이사의 직무 중 ‘1회 이상’. -/
abbrev bound14s5p5 (times : Nat) : Prop :=
  times ≥ 1

/-- 제14조의5제5항. 법인이사의 직무 중 ‘3개월마다’. -/
abbrev cycle14s5p5 (months : Nat) : Prop :=
  months = 3

/-- 제14조의6제2항. 감독이사의 자격 중 각 호의 결합(어느 하나). -/
abbrev anyItem14s6p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제14조의6제3항. 감독이사의 자격 중 ‘1명 이상’. -/
abbrev bound14s6p3 (people : Nat) : Prop :=
  people ≥ 1

/-- 제14조의8제2항. 주식의 공모 중 ‘100분의 30 이상’. -/
abbrev ratio14s8p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 30 * base

/-- 제14조의8제3항. 주식의 공모 중 각 호의 결합(어느 하나). -/
abbrev anyItem14s8p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조의8제3항제1호. 주식의 공모 중 ‘100분의 50 이상’. -/
abbrev ratio14s8p3i1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제14조의8제3항제2호. 주식의 공모 중 ‘100분의 70 이상’. -/
abbrev ratio14s8p3i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 70 * base

/-- 제15조제3항. 주식의 분산 중 ‘6개월 이내’. -/
abbrev bound15p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제15조제4항. 주식의 분산 중 ‘1년 이상’. -/
abbrev bound15p4 (years : Nat) : Prop :=
  years ≥ 1

/-- 제16조제3항. 1인당 주식소유한도의 예외 중 ‘100분의 70 이상’. -/
abbrev ratio16p3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 70 * base

/-- 제19조제2항. 현물출자 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제20조의2제1항. 부동산투자회사에 대한 주주의 주식매수청구권 중 각 호의 결합(어느 하나). -/
abbrev anyItem20s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제20조의2제1항. 부동산투자회사에 대한 주주의 주식매수청구권 중 ‘20일 이내’. -/
abbrev bound20s2p1 (days : Nat) : Prop :=
  days ≤ 20

/-- 제20조의2제1항제1호. 부동산투자회사에 대한 주주의 주식매수청구권 중 ‘1년 이내’. -/
abbrev bound20s2p1i1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제20조의2제2항. 부동산투자회사에 대한 주주의 주식매수청구권 중 ‘20일 이내’. -/
abbrev bound20s2p2 (days : Nat) : Prop :=
  days ≤ 20

/-- 제21조제1항. 자산의 투자ㆍ운용 방법 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제21조제2항. 자산의 투자ㆍ운용 방법 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조제1항제1호. 자기관리 부동산투자회사의 자산운용 전문인력 중 ‘5년 이상’. -/
abbrev bound22p1i1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제22조제1항제2호. 자기관리 부동산투자회사의 자산운용 전문인력 중 ‘3년 이상’. -/
abbrev bound22p1i2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제22조제3항. 자기관리 부동산투자회사의 자산운용 전문인력 중 ‘3년마다’. -/
abbrev cycle22p3 (years : Nat) : Prop :=
  years = 3

/-- 제22조제4항. 자기관리 부동산투자회사의 자산운용 전문인력 중 ‘3개월 이내’. -/
abbrev bound22p4 (months : Nat) : Prop :=
  months ≤ 3

/-- 제22조의3제1항제1호. 자산관리회사의 인가 등 중 ‘70억원 이상’(원 단위). -/
abbrev amount22s3p1i1 (won : Nat) : Prop :=
  won ≥ 7000000000

/-- 제22조의4제1항. 자산관리회사의 주식 취득 제한 중 ‘100분의 30 이내’. -/
abbrev ratio22s4p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 30 * base

/-- 제22조의4제3항. 자산관리회사의 주식 취득 제한 중 ‘6개월 이내’. -/
abbrev bound22s4p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제23조제2항제1호. 부동산투자자문회사의 등록 중 ‘5억원 이상’(원 단위). -/
abbrev amount23p2i1 (won : Nat) : Prop :=
  won ≥ 500000000

/-- 제23조제3항. 부동산투자자문회사의 등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제25조제1항. 자산의 구성 중 ‘100분의 80 이상’. -/
abbrev ratio25p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 80 * base

/-- 제25조제1항. 자산의 구성 중 ‘100분의 70 이상’. -/
abbrev ratio25p1n2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 70 * base

/-- 제25조제2항. 자산의 구성 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제26조의3제1항. 보상을 목적으로 제공한 토지에 대한 개발사업 투자의 특례 중 각 호의 결합(모두). -/
abbrev allItems26s3p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제26조의3제1항제3호. 보상을 목적으로 제공한 토지에 대한 개발사업 투자의 특례 중 ‘100분의 80 이상’. -/
abbrev ratio26s3p1i3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 80 * base

/-- 제26조의3제5항. 보상을 목적으로 제공한 토지에 대한 개발사업 투자의 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem26s3p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제26조의3제5항제2호. 보상을 목적으로 제공한 토지에 대한 개발사업 투자의 특례 중 ‘2년 이상’. -/
abbrev bound26s3p5i2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제26조의3제6항. 보상을 목적으로 제공한 토지에 대한 개발사업 투자의 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem26s3p6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제26조의4제1항. 프로젝트 부동산투자회사에 대한 특례 중 각 호의 결합(모두). -/
abbrev allItems26s4p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제26조의4제1항제2호. 프로젝트 부동산투자회사에 대한 특례 중 ‘50억원 이상’(원 단위). -/
abbrev amount26s4p1i2 (won : Nat) : Prop :=
  won ≥ 5000000000

/-- 제26조의4제2항. 프로젝트 부동산투자회사에 대한 특례 중 ‘6개월 이내’. -/
abbrev bound26s4p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제26조의4제2항. 프로젝트 부동산투자회사에 대한 특례 중 ‘20일 이내’. -/
abbrev bound26s4p2n2 (days : Nat) : Prop :=
  days ≤ 20

/-- 제27조제2항. 증권에 대한 투자 중 ‘6개월 이내’. -/
abbrev bound27p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제27조제4항. 증권에 대한 투자 중 ‘6개월 이내’. -/
abbrev bound27p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제28조제1항. 배당 중 ‘100분의 90 이상’. -/
abbrev ratio28p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 90 * base

/-- 제28조제2항. 배당 중 ‘100분의 50 이상’. -/
abbrev ratio28p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제28조제2항제1호. 배당 중 ‘100분의 50 이상’. -/
abbrev ratio28p2i1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제28조제2항제1호. 배당 중 ‘100분의 90 미만’. -/
abbrev ratio28p2i1n2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part < 90 * base

/-- 제28조제2항제2호. 배당 중 ‘100분의 90 이상’. -/
abbrev ratio28p2i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 90 * base

/-- 제30조제1항. 거래의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제30조제1항제2호. 거래의 제한 중 ‘100분의 10 이상’. -/
abbrev ratio30p1i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제30조제2항. 거래의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제32조. 미공개 자산운용정보의 이용 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem32 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제33조. 임직원의 행위준칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem33 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제37조제3항. 투자보고서 및 공시 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p3 (item1 item2 item3 item3s2 item3s3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item3s3 ∨ item4

/-- 제39조제2항. 감독ㆍ조사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제39조제2항제1호. 감독ㆍ조사 등 중 ‘6개월 이내’. -/
abbrev bound39p2i1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제40조제1항. 변경인가 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p1 (item1 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item3 ∨ item4 ∨ item5

/-- 제40조제2항. 변경인가 등 중 각 호의 결합(모두). -/
abbrev allItems40p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제40조제2항제2호. 변경인가 등 중 ‘2회 이상’. -/
abbrev bound40p2i2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제40조제3항. 변경인가 등 중 ‘20일 이내’. -/
abbrev bound40p3 (days : Nat) : Prop :=
  days ≤ 20

/-- 제41조제1항. 보고 사항 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p1 (item1 item2s2 item3s2 item4 : Prop) : Prop :=
  item1 ∨ item2s2 ∨ item3s2 ∨ item4

/-- 제41조제1항. 보고 사항 중 ‘10일 이내’. -/
abbrev bound41p1 (days : Nat) : Prop :=
  days ≤ 10

/-- 제41조제2항. 보고 사항 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p2 (item1 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item3 ∨ item4 ∨ item5

/-- 제41조제2항. 보고 사항 중 ‘10일 이내’. -/
abbrev bound41p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제41조제2항제4호. 보고 사항 중 ‘100분의 10 이상’. -/
abbrev ratio41p2i4 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제42조제1항. 영업인가 등의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p1 (item1 item2 item2s2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제42조제1항제7호. 영업인가 등의 취소 중 ‘2개월 이상’. -/
abbrev bound42p1i7 (months : Nat) : Prop :=
  months ≥ 2

/-- 제42조제1항제7호. 영업인가 등의 취소 중 ‘5천만원 이하’(원 단위). -/
abbrev amount42p1i7 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제43조제1항. 합병 중 각 호의 결합(모두). -/
abbrev allItems43p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제44조. 해산 중 각 호의 결합(어느 하나). -/
abbrev anyItem44 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제44조의2. 청산 시 채권자에 대한 최고 중 ‘1개월 이내’. -/
abbrev bound44s2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제44조의2. 청산 시 채권자에 대한 최고 중 ‘2회 이상’. -/
abbrev bound44s2n2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제44조의2. 청산 시 채권자에 대한 최고 중 ‘1개월 이상’. -/
abbrev bound44s2n3 (months : Nat) : Prop :=
  months ≥ 1

/-- 제45조제1항. 설립등기 중 ‘2주 이내’. -/
abbrev bound45p1 (weeks : Nat) : Prop :=
  weeks ≤ 2

/-- 제48조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem48 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제49조의2제1항. 기업구조조정 부동산투자회사에 관한 특례 중 ‘100분의 70 이상’. -/
abbrev ratio49s2p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 70 * base

/-- 제49조의2제5항. 기업구조조정 부동산투자회사에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem49s2p5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제49조의4제4항. 협회의 설립 등 중 ‘3인 이상’. -/
abbrev bound49s4p4 (people : Nat) : Prop :=
  people ≥ 3

/-- 제49조의4제5항. 협회의 설립 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem49s4p5 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제49조의6제2항. 부동산투자회사 정보시스템의 구축 및 운영 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation49s6p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제49조의9제1항. 부동산투자회사 지원센터 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem49s9p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제50조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem50 (item1 item2 item3 item4 item5 item6 item6s2 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item6s2 ∨ item7

/-- 제50조. 벌칙 중 ‘5년 이하’. -/
abbrev bound50 (years : Nat) : Prop :=
  years ≤ 5

/-- 제50조. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount50 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제51조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem51 (item1 item1s2 item2 item3 item4 item5 item6 item8 item8s2 item9 item10 item11 item11s2 item12 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item8 ∨ item8s2 ∨ item9 ∨ item10 ∨ item11 ∨ item11s2 ∨ item12

/-- 제51조. 벌칙 중 ‘3년 이하’. -/
abbrev bound51 (years : Nat) : Prop :=
  years ≤ 3

/-- 제51조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount51 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제52조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem52 (item1 item2 item2s2 item3 item4 item4s2 item4s3 item5 item6 item7 item8 item8s2 item9 item9s2 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item4s3 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item8s2 ∨ item9 ∨ item9s2 ∨ item10

/-- 제52조. 벌칙 중 ‘1년 이하’. -/
abbrev bound52 (years : Nat) : Prop :=
  years ≤ 1

/-- 제52조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount52 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제52조제4호의2. 벌칙 중 ‘100분의 90 이상’. -/
abbrev ratio52i4s2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 90 * base

/-- 제52조제4호의3. 벌칙 중 ‘100분의 50 이상’. -/
abbrev ratio52i4s3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제53조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare53 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제54조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem54p1 (item1 item3 item4 item4s2 item5 item6 item7 item8 item9 item11 item12 item12s3 item13 item14 : Prop) : Prop :=
  item1 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item11 ∨ item12 ∨ item12s3 ∨ item13 ∨ item14

/-- 제54조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount54p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제54조제1항제4호. 과태료 중 ‘100분의 30 이상’. -/
abbrev ratio54p1i4 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 30 * base

/-- 제54조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem54p2 (item1 item2 item3 item4 item5 item5s2 item6 item7 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item5s2 ∨ item6 ∨ item7 ∨ item10 ∨ item11

/-- 제54조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount54p2 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.RealEstateInvestment
