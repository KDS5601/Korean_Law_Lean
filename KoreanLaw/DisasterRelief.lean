import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 재해구호법 -/

namespace KoreanLaw.DisasterRelief

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«이재민» : LegalTerm .disasterRelief :=
  ⟨"이재민", "제2조제1호", "\"이재민\"이란 「재난 및 안전관리 기본법」 제3조제1호에 따른 재난으로 인한 피해(이하 \"재해\"라 한다)를 입은 사람으로서 주거시설의 손실 정도 등 대통령령으로 정하는 기준에 해당되는 재해를 입은 사람을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«일시대피자» : LegalTerm .disasterRelief :=
  ⟨"일시대피자", "제2조제2호", "\"일시대피자\"란 재해가 예상되어 일시대피한 사람을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«구호기관» : LegalTerm .disasterRelief :=
  ⟨"구호기관", "제2조제3호", "\"구호기관\"이란 제3조에 따른 구호 대상자(이하 \"이재민등\"이라 한다)의 거주지 또는 재해 발생지를 관할하는 특별시장ㆍ광역시장ㆍ특별자치시장ㆍ도지사ㆍ특별자치도지사(이하 \"시ㆍ도지사\"라 한다) 및 시장ㆍ군수ㆍ구청장(자치구의 구청장을 말한다. 이하 같다)을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«구호지원기관» : LegalTerm .disasterRelief :=
  ⟨"구호지원기관", "제2조제4호", "\"구호지원기관\"이란 다음 각 목의 어느 하나에 해당하는 기관 또는 단체를 말한다.\n가. 「대한적십자사 조직법」에 따른 대한적십자사\n나. 제29조에 따른 전국재해구호협회\n다. 그 밖에 구호기관의 업무를 지원하기 위하여 필요한 인력ㆍ시설 및 장비를 갖춘 기관 또는 단체로서 대통령령으로 정하는 기관 또는 단체"⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«의연금품» : LegalTerm .disasterRelief :=
  ⟨"의연금품", "제2조제5호", "\"의연금품\"이란 「기부금품의 모집 및 사용에 관한 법률」 제2조제1호에 따른 기부금품 중 「재난 및 안전관리 기본법」 제3조제1호가목에 따른 자연재난으로 인한 피해의 구호를 위하여 반대급부 없이 취득하는 금전 또는 물품을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«모집» : LegalTerm .disasterRelief :=
  ⟨"모집", "제2조제6호", "\"모집\"이란 서신ㆍ광고ㆍ인터넷 또는 그 밖의 방법으로 의연금품을 내도록 타인에게 의뢰하거나 권유하는 행위를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«모집자» : LegalTerm .disasterRelief :=
  ⟨"모집자", "제2조제7호", "\"모집자\"란 제17조에 따라 의연금품의 모집허가를 받은 자를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«모집종사자» : LegalTerm .disasterRelief :=
  ⟨"모집종사자", "제2조제8호", "\"모집종사자\"란 모집자로부터 지시ㆍ의뢰를 받아 의연금품의 모집에 종사하는 자를 말한다."⟩

/-- 제8조제1항. 설치 선언. -/
def «설치».«구호센터» : Institution .disasterRelief :=
  ⟨"구호센터", "제8조제1항", .required, "구호기관은 제4조제1항에 따른 구호활동을 효율적으로 하기 위하여 시ㆍ도 및 시ㆍ군ㆍ구에 구호센터(이하 \"지역구호센터\"라 한다)를 둔다."⟩

/-- 제29조제1항. 설치 선언. -/
def «설치».«전국재해구호협회» : Institution .disasterRelief :=
  ⟨"전국재해구호협회", "제29조제1항", .required, "의연금품의 모집ㆍ관리 및 구호활동 등을 위하여 전국재해구호협회를 설립한다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조의2제1항. 임시주거시설의 사용 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem4s2p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제5조제1항. 재해구호계획의 수립 중 ‘매년’의 주기. -/
abbrev annual5p1 (years : Nat) : Prop :=
  years = 1

/-- 제5조제2항. 재해구호계획의 수립 중 ‘매년’의 주기. -/
abbrev annual5p2 (years : Nat) : Prop :=
  years = 1

/-- 제5조제3항. 재해구호계획의 수립 중 ‘매년’의 주기. -/
abbrev annual5p3 (years : Nat) : Prop :=
  years = 1

/-- 제14조제1항. 재해구호기금의 적립 등 중 ‘매년’의 주기. -/
abbrev annual14p1 (years : Nat) : Prop :=
  years = 1

/-- 제15조제1항. 재해구호기금의 최저적립액 중 ‘매년’의 주기. -/
abbrev annual15p1 (years : Nat) : Prop :=
  years = 1

/-- 제16조의3제2항. 재해구호 전문인력의 양성 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s3p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조의4제1항. 전문인력 양성기관 지정의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s4p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조제1항제2호. 의연금품의 모집허가 중 ‘1년 이내’. -/
abbrev bound17p1i2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제17조제5항. 의연금품의 모집허가 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p5 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제17조제6항. 의연금품의 모집허가 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p6 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제19조제3항. 의연금품의 접수장소 등 중 ‘5일 이내’. -/
abbrev bound19p3 (days : Nat) : Prop :=
  days ≤ 5

/-- 제23조제1항. 허가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제23조제1항제3호. 허가의 취소 등 중 ‘3개월 이내’. -/
abbrev bound23p1i3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제26조제1항. 의연금품의 배분 및 사용 등 중 ‘7일 이내’. -/
abbrev bound26p1 (days : Nat) : Prop :=
  days ≤ 7

/-- 제26조의2제4항. 의연금 회계 중 ‘3개월 이내’. -/
abbrev bound26s2p4 (months : Nat) : Prop :=
  months ≤ 3

/-- 제32조제1항. 협회의 정관 중 각 호의 결합(모두). -/
abbrev allItems32p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제33조의4제1항. 시정명령 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem33s4p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제34조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p1 (item1 item2 item3 item4 item5 item5s2 item6 item6s2 item7 item7s2 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item5s2 ∨ item6 ∨ item6s2 ∨ item7 ∨ item7s2 ∨ item8

/-- 제34조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound34p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제34조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount34p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제34조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제34조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound34p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제34조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount34p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제35조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare35 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제36조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제36조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount36p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.DisasterRelief
