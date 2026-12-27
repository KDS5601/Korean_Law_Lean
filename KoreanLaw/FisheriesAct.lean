import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 수산업법 -/

namespace KoreanLaw.FisheriesAct

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«수산업» : LegalTerm .fisheriesAct :=
  ⟨"수산업", "제2조제1호", "“수산업”이란 「수산업ㆍ어촌 발전 기본법」 제3조제1호 각 목에 따른 어업ㆍ양식업ㆍ어획물운반업ㆍ수산물가공업 및 수산물유통업을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«어업» : LegalTerm .fisheriesAct :=
  ⟨"어업", "제2조제2호", "“어업”이란 수산동식물을 포획ㆍ채취하는 사업과 염전에서 바닷물을 자연 증발시켜 소금을 생산하는 사업을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«양식업» : LegalTerm .fisheriesAct :=
  ⟨"양식업", "제2조제3호", "“양식업”이란 「양식산업발전법」 제2조제2호에 따라 수산동식물을 양식하는 사업을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«어획물운반업» : LegalTerm .fisheriesAct :=
  ⟨"어획물운반업", "제2조제4호", "“어획물운반업”이란 어업현장에서 양륙지(揚陸地)까지 어획물이나 그 제품을 운반하는 사업을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«수산물가공업» : LegalTerm .fisheriesAct :=
  ⟨"수산물가공업", "제2조제5호", "“수산물가공업”이란 수산동식물을 직접 원료 또는 재료로 하여 식료ㆍ사료ㆍ비료ㆍ호료(糊料)ㆍ유지(油脂) 또는 가죽을 제조하거나 가공하는 사업을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«어장» : LegalTerm .fisheriesAct :=
  ⟨"어장", "제2조제6호", "“어장(漁場)”이란 제7조에 따라 면허를 받아 어업을 하는 일정한 수면을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«어업권» : LegalTerm .fisheriesAct :=
  ⟨"어업권", "제2조제7호", "“어업권”이란 제7조에 따라 면허를 받아 어업을 경영할 수 있는 권리를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«입어» : LegalTerm .fisheriesAct :=
  ⟨"입어", "제2조제8호", "“입어(入漁)”란 입어자가 마을어업의 어장에서 수산동식물을 포획ㆍ채취하는 것을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«입어자» : LegalTerm .fisheriesAct :=
  ⟨"입어자", "제2조제9호", "“입어자(入漁者)”란 제48조에 따라 어업신고를 한 자로서 마을어업권이 설정되기 전부터 해당 수면에서 계속하여 수산동식물을 포획ㆍ채취하여 온 사실이 대다수 사람들에게 인정되는 자 중 대통령령으로 정하는 바에 따라 어업권원부(漁業權原簿)에 등록된 자를 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«어업인» : LegalTerm .fisheriesAct :=
  ⟨"어업인", "제2조제10호", "“어업인”이란 어업자 및 어업종사자를 말하며, 「양식산업발전법」 제2조제12호의 양식업자와 같은 조 제13호의 양식업종사자를 포함한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«어업자» : LegalTerm .fisheriesAct :=
  ⟨"어업자", "제2조제11호", "“어업자”란 어업을 경영하는 자를 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«어업종사자» : LegalTerm .fisheriesAct :=
  ⟨"어업종사자", "제2조제12호", "“어업종사자”란 어업자를 위하여 수산동식물을 포획ㆍ채취하는 일에 종사하는 자와 염전에서 바닷물을 자연 증발시켜 소금을 생산하는 일에 종사하는 자를 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«어획물운반업자» : LegalTerm .fisheriesAct :=
  ⟨"어획물운반업자", "제2조제13호", "“어획물운반업자”란 어획물운반업을 경영하는 자를 말한다."⟩

/-- 제2조제14호. 정의 선언. -/
def «정의».«어획물운반업종사자» : LegalTerm .fisheriesAct :=
  ⟨"어획물운반업종사자", "제2조제14호", "“어획물운반업종사자”란 어획물운반업자를 위하여 어업현장에서 양륙지까지 어획물이나 그 제품을 운반하는 일에 종사하는 자를 말한다."⟩

/-- 제2조제15호. 정의 선언. -/
def «정의».«수산물가공업자» : LegalTerm .fisheriesAct :=
  ⟨"수산물가공업자", "제2조제15호", "“수산물가공업자”란 수산물가공업을 경영하는 자를 말한다."⟩

/-- 제2조제16호. 정의 선언. -/
def «정의».«바닷가» : LegalTerm .fisheriesAct :=
  ⟨"바닷가", "제2조제16호", "“바닷가”란 「해양조사와 해양정보 활용에 관한 법률」 제8조제1항제3호에 따른 해안선으로부터 지적공부(地籍公簿)에 등록된 지역까지의 사이를 말한다."⟩

/-- 제2조제17호. 정의 선언. -/
def «정의».«유어» : LegalTerm .fisheriesAct :=
  ⟨"유어", "제2조제17호", "“유어(遊漁)”란 낚시 등을 이용하여 놀이를 목적으로 수산동식물을 포획ㆍ채취하는 행위를 말한다."⟩

/-- 제2조제18호. 정의 선언. -/
def «정의».«어구» : LegalTerm .fisheriesAct :=
  ⟨"어구", "제2조제18호", "“어구(漁具)”란 수산동식물을 포획ㆍ채취하는 데 직접 사용되는 도구를 말한다."⟩

/-- 제2조제19호. 정의 선언. -/
def «정의».«부속선» : LegalTerm .fisheriesAct :=
  ⟨"부속선", "제2조제19호", "“부속선”이란 허가받은 어선의 어업활동을 보조하기 위해 허가받은 어선 외에 부가하여 허가받은 운반선, 가공선, 등선(燈船), 어업보조선 등을 말한다."⟩

/-- 제2조제20호. 정의 선언. -/
def «정의».«부표» : LegalTerm .fisheriesAct :=
  ⟨"부표", "제2조제20호", "“부표”란 어업인 또는 양식업자가 어구와 양식시설물 등을 「어장관리법」 제2조제1호에 따른 어장에 설치할 때 사용하는 어장부표를 말한다."⟩

/-- 제83조제1항. 설치 선언. -/
def «설치».«어구보증금관리센터» : Institution .fisheriesAct :=
  ⟨"어구보증금관리센터", "제83조제1항", .required, "해양수산부장관은 어구보증금의 체계적인 관리를 위하여 어구보증금관리센터를 설치ㆍ운영하여야 한다."⟩

/-- 제95조. 설치 선언. -/
def «설치».«시ㆍ군ㆍ구수산조정위원회» : Institution .fisheriesAct :=
  ⟨"시ㆍ군ㆍ구수산조정위원회", "제95조", .required, "어업에 관한 조정ㆍ보상ㆍ재결 또는 양식업 등에 관한 사항을 심의하기 위하여 해양수산부에 중앙수산조정위원회를, 시ㆍ도 및 시ㆍ군ㆍ자치구에 시ㆍ도수산조정위원회 및 시ㆍ군ㆍ구수산조정위원회를 각각 둔다."⟩

/-- 제95조. 설치 선언. -/
def «설치».«시ㆍ도수산조정위원회» : Institution .fisheriesAct :=
  ⟨"시ㆍ도수산조정위원회", "제95조", .required, "어업에 관한 조정ㆍ보상ㆍ재결 또는 양식업 등에 관한 사항을 심의하기 위하여 해양수산부에 중앙수산조정위원회를, 시ㆍ도 및 시ㆍ군ㆍ자치구에 시ㆍ도수산조정위원회 및 시ㆍ군ㆍ구수산조정위원회를 각각 둔다."⟩

/-- 제97조제5항. 설치 선언. -/
def «설치».«어업조정위원회» : Institution .fisheriesAct :=
  ⟨"어업조정위원회", "제97조제5항", .optional, "제96조제1항제1호 및 제2호에 따른 분쟁의 효율적이고 전문적인 조정을 위하여 중앙수산조정위원회에 어업조정위원회를 둘 수 있다. 이 경우 어업조정위원회의 조정은 중앙수산조정위원회의 조정으로 본다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제97조제2항. 중앙수산조정위원회 구성. -/
abbrev officers (seats chairs vice : Nat) : Prop :=
  chairs = 1 ∧ vice = 1 ∧ 2 ≤ seats ∧ seats ≤ 23

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항. 공동신청 중 ‘2명 이상’. -/
abbrev bound6p1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제7조제1항. 면허어업 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조. 면허의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem9 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제9조제5호. 면허의 결격사유 중 ‘100만원 이상’(원 단위). -/
abbrev amount9i5 (won : Nat) : Prop :=
  won ≥ 1000000

/-- 제11조제2항. 면허의 금지 중 ‘2년 이내’. -/
abbrev bound11p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제13조제5항. 면허의 우선순위 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제14조제1항. 면허의 유효기간 중 ‘10년 이내’. -/
abbrev bound14p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제19조제3항. 어업권의 이전ㆍ분할 또는 변경 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제23조제3항. 공유자의 동의 중 ‘30일 이내’. -/
abbrev bound23p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제26조제1항. 어업권의 경매 중 ‘30일 이내’. -/
abbrev bound26p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제29조제1항. 휴업 신고 및 어업권 포기의 신고 중 ‘1년 이상’. -/
abbrev bound29p1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제29조제1항. 휴업 신고 및 어업권 포기의 신고 중 ‘2년 이상’. -/
abbrev bound29p1n2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제30조제1항. 어업의 개시 등 중 ‘1년 이내’. -/
abbrev bound30p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제33조제1항. 공익의 필요에 의한 면허어업의 제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제34조. 면허어업의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem34 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제41조제1항. 어업허가의 우선순위 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제41조제2항. 어업허가의 우선순위 중 ‘2회 이상’. -/
abbrev bound41p2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제41조제3항제2호. 어업허가의 우선순위 중 ‘1년 이상’. -/
abbrev bound41p3i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제41조제3항제3호. 어업허가의 우선순위 중 ‘5년 이상’. -/
abbrev bound41p3i3 (years : Nat) : Prop :=
  years ≥ 5

/-- 제41조제3항제4호. 어업허가의 우선순위 중 ‘1년 이상 5년 미만’. -/
abbrev bound41p3i4 (years : Nat) : Prop :=
  years ≥ 1 ∧ years < 5

/-- 제41조제3항제4호. 어업허가의 우선순위 중 ‘5년 이상’. -/
abbrev bound41p3i4n2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제43조제1항제4호. 한시어업허가 중 ‘3개월 이내’. -/
abbrev bound43p1i4 (months : Nat) : Prop :=
  months ≤ 3

/-- 제43조제3항. 한시어업허가 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제45조제2항. 어업허가를 받은 자의 지위 승계 중 ‘90일 이내’. -/
abbrev bound45p2 (days : Nat) : Prop :=
  days ≤ 90

/-- 제48조제1항. 신고어업 중 ‘6개월 이상’. -/
abbrev bound48p1 (months : Nat) : Prop :=
  months ≥ 6

/-- 제48조제6항제1호. 신고어업 중 ‘60일 이상’. -/
abbrev bound48p6i1 (days : Nat) : Prop :=
  days ≥ 60

/-- 제48조제8항. 신고어업 중 각 호의 결합(어느 하나). -/
abbrev anyItem48p8 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제48조제8항제1호. 신고어업 중 ‘3회 이상’. -/
abbrev bound48p8i1 (times : Nat) : Prop :=
  times ≥ 3

/-- 제48조제8항제2호. 신고어업 중 ‘2회 이상’. -/
abbrev bound48p8i2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제52조제1항. 어획물운반업의 제한ㆍ정지 또는 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem52p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제52조제1항. 어획물운반업의 제한ㆍ정지 또는 취소 중 ‘6개월 이내’. -/
abbrev bound52p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제62조제4항. 유어장의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem62p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제65조의2제1항. 행정대집행의 적용 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem65s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제71조제2항. 어구생산업 및 어구판매업의 신고 중 ‘30일 이내’. -/
abbrev bound71p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제73조제1항. 영업정지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem73p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제73조제1항. 영업정지 등 중 ‘3개월 이내’. -/
abbrev bound73p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제74조제1항. 어구 판매량 등의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem74p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제75조제2항. 실태조사 등 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation75p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제77조제4항. 어구 수거 해역 및 수거 기간 지정 등 중 ‘15일 이내’. -/
abbrev bound77p4 (days : Nat) : Prop :=
  days ≤ 15

/-- 제82조제1항. 미환급보증금의 처리 중 각 호의 결합(어느 하나). -/
abbrev anyItem82p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제82조제2항. 미환급보증금의 처리 중 ‘매년’의 주기. -/
abbrev annual82p2 (years : Nat) : Prop :=
  years = 1

/-- 제88조제1항. 보상 중 각 호의 결합(어느 하나). -/
abbrev anyItem88p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제89조제1항. 수질오염에 따른 손해배상 중 각 호의 결합(어느 하나). -/
abbrev anyItem89p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제90조제1항. 보상금의 공탁 중 각 호의 결합(어느 하나). -/
abbrev anyItem90p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제96조제5항. 수산조정위원회의 기능 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation96p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제97조제2항. 수산조정위원회의 구성과 운영 중 ‘23명 이내’. -/
abbrev bound97p2 (people : Nat) : Prop :=
  people ≤ 23

/-- 제99조제1항. 과징금 처분 중 ‘1억원 이하’(원 단위). -/
abbrev amount99p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제103조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem103 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제104조제3항. 수산데이터베이스의 구축 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation104p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제106조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem106p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제106조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound106p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제106조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount106p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제107조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem107 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제107조. 벌칙 중 ‘2년 이하’. -/
abbrev bound107 (years : Nat) : Prop :=
  years ≤ 2

/-- 제107조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount107 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제108조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem108 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제108조. 벌칙 중 ‘1년 이하’. -/
abbrev bound108 (years : Nat) : Prop :=
  years ≤ 1

/-- 제108조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount108 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제109조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem109 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제109조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount109 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제110조제1항. 몰수 중 ‘5년 이내’. -/
abbrev bound110p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제110조제1항. 몰수 중 ‘2회 이상’. -/
abbrev bound110p1n2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제111조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare111 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제112조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem112p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제112조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount112p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제112조제1항제2호. 과태료 중 ‘90일 이내’. -/
abbrev bound112p1i2 (days : Nat) : Prop :=
  days ≤ 90

/-- 제112조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem112p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제112조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount112p2 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제112조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem112p3 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13

/-- 제112조제3항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount112p3 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제112조제4항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem112p4 (item1 item2 item3 item4 item5 item6 item7 item8 item8s2 item8s3 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item8s2 ∨ item8s3 ∨ item9 ∨ item10 ∨ item11

/-- 제112조제4항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount112p4 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.FisheriesAct
