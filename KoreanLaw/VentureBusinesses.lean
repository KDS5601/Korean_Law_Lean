import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 벤처기업육성에 관한 특별법 -/

namespace KoreanLaw.VentureBusinesses

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항. 정의 선언. -/
def «정의».«벤처기업» : LegalTerm .ventureBusinesses :=
  ⟨"벤처기업", "제2조제1항", "“벤처기업”이란 제2조의2의 요건을 갖춘 기업을 말한다."⟩

/-- 제2조제2항. 정의 선언. -/
def «정의».«투자» : LegalTerm .ventureBusinesses :=
  ⟨"투자", "제2조제2항", "“투자”란 「벤처투자 촉진에 관한 법률」 제2조제1호에 따른 투자를 말한다."⟩

/-- 제2조제4항. 정의 선언. -/
def «정의».«벤처기업집적시설» : LegalTerm .ventureBusinesses :=
  ⟨"벤처기업집적시설", "제2조제4항", "“벤처기업집적시설”이란 벤처기업 및 대통령령으로 정하는 지원시설을 집중적으로 입주하게 함으로써 벤처기업의 영업활동을 활성화하기 위하여 제18조에 따라 지정된 건축물을 말한다."⟩

/-- 제2조제5항. 정의 선언. -/
def «정의».«실험실공장» : LegalTerm .ventureBusinesses :=
  ⟨"실험실공장", "제2조제5항", "“실험실공장”이란 벤처기업의 창업을 촉진하기 위하여 대학이나 연구기관이 보유하고 있는 연구시설에 「산업집적활성화 및 공장설립에 관한 법률」 제28조에 따른 도시형공장에 해당하는 업종의 생산시설을 갖춘 사업장을 말한다."⟩

/-- 제2조제6항. 정의 선언. -/
def «정의».«벤처기업육성촉진지구» : LegalTerm .ventureBusinesses :=
  ⟨"벤처기업육성촉진지구", "제2조제6항", "“벤처기업육성촉진지구”란 벤처기업의 밀집도가 다른 지역보다 높은 지역으로 집단화ㆍ협업화(協業化)를 통한 벤처기업의 영업활동을 활성화하기 위하여 제18조의4에 따라 지정된 지역을 말한다."⟩

/-- 제2조제7항. 정의 선언. -/
def «정의».«전략적제휴» : LegalTerm .ventureBusinesses :=
  ⟨"전략적제휴", "제2조제7항", "“전략적제휴”란 벤처기업이 생산성 향상과 경쟁력 강화 등을 목적으로 기술ㆍ시설ㆍ정보ㆍ인력 또는 자본 등의 분야에서 다른 기업의 주주 또는 다른 벤처기업과 협력관계를 형성하는 것을 말한다."⟩

/-- 제2조제8항. 정의 선언. -/
def «정의».«신기술창업전문회사» : LegalTerm .ventureBusinesses :=
  ⟨"신기술창업전문회사", "제2조제8항", "“신기술창업전문회사”란 대학이나 연구기관이 보유하고 있는 기술의 사업화와 이를 통한 창업 촉진을 주된 업무로 하는 회사로서 제11조의2에 따라 등록된 회사를 말한다."⟩

/-- 제2조제9항. 정의 선언. -/
def «정의».«신기술창업집적지역» : LegalTerm .ventureBusinesses :=
  ⟨"신기술창업집적지역", "제2조제9항", "“신기술창업집적지역”이란 대학이나 연구기관이 보유하고 있는 교지나 부지로서 「중소기업창업 지원법」 제2조제3호에 따른 창업기업(이하 “창업기업”이라 한다)과 벤처기업 등에 사업화 공간을 제공하기 위하여 제17조의2에 따라 지정된 지역을 말한다."⟩

/-- 제2조제10항. 정의 선언. -/
def «정의».«소셜벤처기업» : LegalTerm .ventureBusinesses :=
  ⟨"소셜벤처기업", "제2조제10항", "“소셜벤처기업”이란 사회적 가치와 경제적 가치를 통합적으로 추구하는 기업으로서 제16조의10제1항에 따른 요건을 갖춘 기업을 말한다."⟩

/-- 제25조의4제1항. 설치 선언. -/
def «설치».«벤처기업확인위원회» : Institution .ventureBusinesses :=
  ⟨"벤처기업확인위원회", "제25조의4제1항", .required, "벤처기업확인기관은 다음 각 호의 사항을 공정하고 객관적으로 심의하기 위하여 민간 전문가 등으로 구성된 벤처기업확인위원회를 둔다.\n1. 제25조에 따른 벤처기업 해당 여부 확인\n2. 제25조의2에 따른 벤처기업 확인 취소\n3. 그 밖에 벤처기업 확인 및 확인 취소에 필요한 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제2조의2제1항. 중소기업 요건과 제2호 각 목의 투자ㆍ연구개발ㆍ혁신성 평가 경로 중 하나. -/
abbrev ventureCriteria (smallOrMedium investmentRoute researchRoute innovationRoute : Prop) : Prop
    :=
  smallOrMedium ∧ (investmentRoute ∨ researchRoute ∨ innovationRoute)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조의2제1항. 벤처기업 육성계획의 수립 등 중 ‘3년마다’. -/
abbrev cycle3s2p1 (years : Nat) : Prop :=
  years = 3

/-- 제3조의2제2항. 벤처기업 육성계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems3s2p2 (item1 item2 item3 item4 item5 item5s2 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item5s2 ∧ item6

/-- 제3조의3제1항. 실태조사 중 ‘매년’의 주기. -/
abbrev annual3s3p1 (years : Nat) : Prop :=
  years = 1

/-- 제3조의4제2항. 종합관리시스템 구축ㆍ운영 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation3s4p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제3조의6제4항. 벤처기업지원전문기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem3s6p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제3조의6제4항. 벤처기업지원전문기관의 지정 등 중 ‘6개월 이내’. -/
abbrev bound3s6p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제9조제1항. 외국인의 주식취득 제한에 대한 특례 중 ‘6개월 이상’. -/
abbrev bound9p1 (months : Nat) : Prop :=
  months ≥ 6

/-- 제11조의2제1항. 신기술창업전문회사의 설립 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제11조의2제3항. 신기술창업전문회사의 설립 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11s2p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제11조의3제1항. 전문회사의 운영 등 중 ‘100분의 10 이상’. -/
abbrev ratio11s3p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제11조의5제3항. 전문회사 등에 대한 특례 중 ‘30일 이내’. -/
abbrev bound11s5p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제11조의6제1항. 전문회사의 행위제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11s6p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제11조의7. 전문회사 등록의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem11s7 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제11조의7제3호. 전문회사 등록의 취소 중 ‘3개월 이내’. -/
abbrev bound11s7i3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제15조제1항. 벤처기업의 주식교환 중 ‘100분의 10 이상’. -/
abbrev ratio15p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제15조제5항. 벤처기업의 주식교환 중 ‘1년 이상’. -/
abbrev bound15p5 (years : Nat) : Prop :=
  years ≥ 1

/-- 제15조제6항. 벤처기업의 주식교환 중 ‘6개월 이내’. -/
abbrev bound15p6 (months : Nat) : Prop :=
  months ≤ 6

/-- 제15조의2제1항. 반대주주의 주식매수청구권 중 ‘10일 이내’. -/
abbrev bound15s2p1 (days : Nat) : Prop :=
  days ≤ 10

/-- 제15조의2제2항. 반대주주의 주식매수청구권 중 ‘2개월 이내’. -/
abbrev bound15s2p2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제15조의2제2항. 반대주주의 주식매수청구권 중 ‘6개월 이내’. -/
abbrev bound15s2p2n2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제15조의3제1항. 합병 절차의 간소화 등 중 ‘10일 이상’. -/
abbrev bound15s3p1 (days : Nat) : Prop :=
  days ≥ 10

/-- 제15조의3제5항. 합병 절차의 간소화 등 중 ‘2개월 이내’. -/
abbrev bound15s3p5 (months : Nat) : Prop :=
  months ≤ 2

/-- 제15조의6제3항. 주식교환의 특례 중 ‘2주 이내’. -/
abbrev bound15s6p3 (weeks : Nat) : Prop :=
  weeks ≤ 2

/-- 제15조의6제4항. 주식교환의 특례 중 ‘2주 이내’. -/
abbrev bound15s6p4 (weeks : Nat) : Prop :=
  weeks ≤ 2

/-- 제15조의6제4항. 주식교환의 특례 중 ‘100분의 20 이상’. -/
abbrev ratio15s6p4 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 20 * base

/-- 제15조의8제3항. 다른 주식회사의 영업양수의 특례 중 ‘2주 이내’. -/
abbrev bound15s8p3 (weeks : Nat) : Prop :=
  weeks ≤ 2

/-- 제15조의8제4항. 다른 주식회사의 영업양수의 특례 중 ‘2주 이내’. -/
abbrev bound15s8p4 (weeks : Nat) : Prop :=
  weeks ≤ 2

/-- 제15조의8제4항. 다른 주식회사의 영업양수의 특례 중 ‘100분의 20 이상’. -/
abbrev ratio15s8p4 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 20 * base

/-- 제15조의9제1항. 벤처기업 소규모합병의 특례 중 ‘100분의 20 이하’. -/
abbrev ratio15s9p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 20 * base

/-- 제15조의10제1항. 벤처기업 간이합병의 특례 중 ‘100분의 80 이상’. -/
abbrev ratio15s10p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 80 * base

/-- 제15조의11제1항. 간이영업양도 중 ‘100분의 90 이상’. -/
abbrev ratio15s11p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 90 * base

/-- 제15조의11제3항. 간이영업양도 중 ‘2주 이내’. -/
abbrev bound15s11p3 (weeks : Nat) : Prop :=
  weeks ≤ 2

/-- 제15조의11제4항. 간이영업양도 중 ‘2주 이내’. -/
abbrev bound15s11p4 (weeks : Nat) : Prop :=
  weeks ≤ 2

/-- 제15조의11제4항. 간이영업양도 중 ‘20일 이내’. -/
abbrev bound15s11p4n2 (days : Nat) : Prop :=
  days ≤ 20

/-- 제15조의14제3호. 지원센터의 지정취소 중 ‘3개월 이상’. -/
abbrev bound15s14i3 (months : Nat) : Prop :=
  months ≥ 3

/-- 제16조제1항. 교육공무원등의 휴직 허용 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제16조제2항. 교육공무원등의 휴직 허용 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조제4항. 교육공무원등의 휴직 허용 중 ‘6개월 이상’. -/
abbrev bound16p4 (months : Nat) : Prop :=
  months ≥ 6

/-- 제16조의2제1항. 교육공무원등의 겸임이나 겸직에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조의3제2항. 벤처기업의 주식매수선택권 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s3p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조의4제1항. 벤처기업 주식매수선택권의 부여 중 각 호의 결합(모두). -/
abbrev allItems16s4p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제16조의4제3항. 벤처기업 주식매수선택권의 부여 중 ‘100분의 20 이내’. -/
abbrev ratio16s4p3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 20 * base

/-- 제16조의5제1항. 주식매수선택권의 행사 중 ‘2년 이상’. -/
abbrev bound16s5p1 (years : Nat) : Prop :=
  years ≥ 2

/-- 제16조의11제1항. 복수의결권주식의 발행 중 각 호의 결합(모두). -/
abbrev allItems16s11p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제16조의11제1항. 복수의결권주식의 발행 중 ‘10년 이내’. -/
abbrev bound16s11p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제16조의11제4항. 복수의결권주식의 발행 중 ‘4분의 3 이상’. -/
abbrev ratio16s11p4 (part base : Nat) : Prop :=
  0 < base ∧ 4 * part ≥ 3 * base

/-- 제16조의11제5항. 복수의결권주식의 발행 중 각 호의 결합(모두). -/
abbrev allItems16s11p5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제16조의11제5항제4호. 복수의결권주식의 발행 중 ‘100분의 30 이상’. -/
abbrev ratio16s11p5i4 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 30 * base

/-- 제16조의11제6항. 복수의결권주식의 발행 중 ‘100분의 50 이상’. -/
abbrev ratio16s11p6 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제16조의12제1항. 복수의결권주식의 전환 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s12p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제16조의13. 복수의결권주식의 의결권 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s13 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제16조의17제2항. 벤처기업의 성과조건부주식교부계약 중 각 호의 결합(모두). -/
abbrev allItems16s17p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제16조의17제5항. 벤처기업의 성과조건부주식교부계약 중 ‘2년 이상’. -/
abbrev bound16s17p5 (years : Nat) : Prop :=
  years ≥ 2

/-- 제16조의19제1항. 성과조건부주식교부계약의 신고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s19p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제17조의6. 집적지역의 지정취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem17s6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조제2항. 벤처기업집적시설의 지정 등 중 ‘1년 이내’. -/
abbrev bound18p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제18조제4항. 벤처기업집적시설의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조의2제1항. 실험실공장에 대한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem18s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제18조의2제2항. 실험실공장에 대한 특례 중 ‘7일 이내’. -/
abbrev bound18s2p2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제18조의3제1항. 창업보육센터에 입주한 벤처기업과 창업기업에 대한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem18s3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조의4제3항. 벤처기업육성촉진지구의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18s4p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제24조제1항제6호. 벤처기업이었던 기업에 대한 주식발행 등의 특례 중 ‘50명 이상 300명 이하’. -/
abbrev bound24p1i6 (people : Nat) : Prop :=
  people ≥ 50 ∧ people ≤ 300

/-- 제25조의2제1항. 벤처기업 확인의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem25s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제25조의3제3항. 벤처기업확인기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25s3p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조의3제3항. 벤처기업확인기관의 지정 등 중 ‘3개월 이내’. -/
abbrev bound25s3p3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제25조의3제3항. 벤처기업확인기관의 지정 등 중 ‘6개월 이내’. -/
abbrev bound25s3p3n2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제25조의4제2항. 벤처기업확인위원회 중 ‘200명 이내’. -/
abbrev bound25s4p2 (people : Nat) : Prop :=
  people ≤ 200

/-- 제25조의4제2항. 벤처기업확인위원회 중 ‘10명 이내’. -/
abbrev bound25s4p2n2 (people : Nat) : Prop :=
  people ≤ 10

/-- 제25조의4제2항. 벤처기업확인위원회 중 ‘3분의 2 이상’. -/
abbrev ratio25s4p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제25조의5제1항. 벤처기업 확인 결과 통지에 대한 이의신청 특례 중 ‘30일 이내’. -/
abbrev bound25s5p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제25조의5제2항. 벤처기업 확인 결과 통지에 대한 이의신청 특례 중 ‘15일 이내’. -/
abbrev bound25s5p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제29조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem29 (item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제30조의2. 벌칙 적용 시의 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem30s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조의2. 규제의 재검토 중 ‘3년마다’. -/
abbrev cycle31s2 (years : Nat) : Prop :=
  years = 3

/-- 제32조. 허위발행죄 중 ‘10년 이하’. -/
abbrev bound32 (years : Nat) : Prop :=
  years ≤ 10

/-- 제32조. 허위발행죄 중 ‘5천만원 이하’(원 단위). -/
abbrev amount32 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제33조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount33p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제33조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount33p2 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.VentureBusinesses
