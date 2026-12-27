import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 식물방역법 -/

namespace KoreanLaw.PlantQuarantine

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«식물» : LegalTerm .plantQuarantine :=
  ⟨"식물", "제2조제1호", "“식물”이란 다음 각 목의 어느 하나에 해당하는 것으로서 제2호의 병해충을 제외한 것을 말한다.\n가. 종자식물(種子植物)ㆍ양치식물(羊齒植物)ㆍ이끼식물ㆍ버섯류\n나. 가목에 규정된 것의 씨앗ㆍ과실 및 가공품(병해충이 잠복할 수 없도록 가공한 것으로서 농림축산식품부령으로 정하는 것은 제외한다)"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«병해충» : LegalTerm .plantQuarantine :=
  ⟨"병해충", "제2조제2호", "“병해충”이란 다음 각 목의 것을 말한다.\n가. 진균(眞菌)ㆍ점균(粘菌)ㆍ세균(細菌)ㆍ바이러스 등의 미생물로서 식물에 해를 끼치는 것\n나. 곤충, 응애, 선충(線蟲), 달팽이와 그 밖의 무척추동물로서 식물에 해를 끼치는 것\n다. 잡초(그 씨앗을 포함한다)로서 농림축산식품부장관이 정하여 고시하는 것"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«식물검역대상물품» : LegalTerm .plantQuarantine :=
  ⟨"식물검역대상물품", "제2조제3호", "“식물검역대상물품”이란 식물과 그 식물을 넣거나 싸는 용기ㆍ포장, 병해충 및 농림축산식품부령으로 정하는 흙(이하 “흙”이라 한다)을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«규제병해충» : LegalTerm .plantQuarantine :=
  ⟨"규제병해충", "제2조제4호", "“규제병해충”이란 소독ㆍ폐기 등의 조치를 취하지 아니할 경우 식물에 해를 끼치는 정도가 크다고 인정되는 것으로서 검역병해충 및 규제비검역병해충을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«검역병해충» : LegalTerm .plantQuarantine :=
  ⟨"검역병해충", "제2조제5호", "“검역병해충”이란 잠재적으로 큰 경제적 피해를 줄 우려가 있는 다음 각 목의 병해충으로서 농림축산식품부령으로 정하는 것을 말한다.\n가. 국내에 분포되어 있지 아니한 병해충\n나. 국내의 일부 지역에 분포되어 있지만 발생예찰(發生豫察) 등 조치를 취하고 있는 병해충"⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«규제비검역병해충» : LegalTerm .plantQuarantine :=
  ⟨"규제비검역병해충", "제2조제6호", "“규제비검역병해충”이란 검역병해충이 아닌 병해충 중에서 재식용(栽植用) 식물에 대하여 경제적으로 수용할 수 없는 정도의 해를 끼쳐 국내에서 규제되는 병해충으로서 농림축산식품부령으로 정하는 것을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«잠정규제병해충» : LegalTerm .plantQuarantine :=
  ⟨"잠정규제병해충", "제2조제7호", "“잠정규제병해충”이란 수입검역 과정에서 처음 발견되었거나 제6조에 따른 병해충위험분석을 실시 중인 병해충으로서 규제병해충에 준하여 잠정적으로 소독ㆍ폐기 등의 조치를 취하는 병해충을 말한다."⟩

/-- 제2조제7호의2. 정의 선언. -/
def «정의».«병해충 전염우려물품» : LegalTerm .plantQuarantine :=
  ⟨"병해충 전염우려물품", "제2조제7호의2", "“병해충 전염우려물품”이란 식물검역대상물품이 아닌 물품 중 제6조에 따른 병해충위험분석 결과 검역하지 아니하고 수입할 경우 병해충이 해당 물품에 섞여 들어와 국내 식물에 피해를 입힐 우려가 있다고 인정되는 것으로서 목재가구ㆍ폐지 등 농림축산식품부령으로 정하는 물품을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«분포조사» : LegalTerm .plantQuarantine :=
  ⟨"분포조사", "제2조제8호", "“분포조사”란 병해충이 발생하였거나 발생할 우려가 있다고 인정되는 경우에 그 병해충의 예방과 확산방지 등을 위하여 수행하는 다음 각 목의 조사활동을 말한다.\n가. 병해충의 분포지역에 대한 조사활동\n나. 병해충의 발생밀도 및 피해 정도에 대한 조사활동"⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«역학조사» : LegalTerm .plantQuarantine :=
  ⟨"역학조사", "제2조제9호", "“역학조사”란 병해충이 발생하였거나 발생할 우려가 있다고 인정되는 경우에 그 병해충의 예방 및 확산방지 등을 위하여 수행하는 다음 각 목의 활동을 말한다.\n가. 병해충의 감염원 추적을 위한 활동\n나. 병해충의 유입경로 규명을 위한 활동"⟩

/-- 제31조의4제1항. 설치 선언. -/
def «설치».«병해충예찰ㆍ방제대책본부» : Institution .plantQuarantine :=
  ⟨"병해충예찰ㆍ방제대책본부", "제31조의4제1항", .optional, "병해충의 예찰과 방제에 관한 정책을 수립하고 제2항에 따른 중앙병해충예찰ㆍ방제단, 시ㆍ도병해충예찰ㆍ방제단 및 시ㆍ군ㆍ구병해충예찰ㆍ방제단을 지원하기 위하여 농림축산식품부에 병해충예찰ㆍ방제대책본부를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제12조의4제5항. 등록 취소일부터 재등록 제한. -/
abbrev registration (revokedUnderParagraphFour withinTwoYears mayRegister : Prop) : Prop :=
  revokedUnderParagraphFour ∧ withinTwoYears → ¬mayRegister

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조의2제2항. 국가식물병해충통합정보시스템의 구축ㆍ운영 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation3s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제8조제3항. 식물검역증명서 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조제1항. 수입 금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제10조제2항. 수입 금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제12조제2항. 식물검역대상물품의 검역 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제12조의2제1항. 목재포장재의 신고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제12조의4제4항. 식물검역신고 대행자 등록 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12s4p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제12조의4제4항. 식물검역신고 대행자 등록 등 중 ‘6개월 이내’. -/
abbrev bound12s4p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제13조의2제1항. 금지품등의 유통 금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13s2p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제15조제1항. 검역장소의 지정 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제15조제2항. 검역장소의 지정 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제15조제2항. 검역장소의 지정 취소 등 중 ‘6개월 이내’. -/
abbrev bound15p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제15조의2제4항. 식물 병해충 전문검사 기관의 지정 등 중 ‘1개월 이내’. -/
abbrev bound15s2p4 (months : Nat) : Prop :=
  months ≤ 1

/-- 제15조의2제5항. 식물 병해충 전문검사 기관의 지정 등 중 ‘매년’의 주기. -/
abbrev annual15s2p5 (years : Nat) : Prop :=
  years = 1

/-- 제15조의3제1항. 전문검사기관의 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15s3p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제15조의3제1항. 전문검사기관의 지정취소 등 중 ‘6개월 이내’. -/
abbrev bound15s3p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제15조의3제1항제5호. 전문검사기관의 지정취소 등 중 ‘1개월 이내’. -/
abbrev bound15s3p1i5 (months : Nat) : Prop :=
  months ≤ 1

/-- 제15조의3제2항. 전문검사기관의 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15s3p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조제1항. 검역 결과 처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제16조제2항. 검역 결과 처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조제4항. 검역 결과 처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조제1항. 국외 생산지검역 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제27조제1항. 소독ㆍ폐기 등 처분명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제27조제2항. 소독ㆍ폐기 등 처분명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제29조의2제5항. 국제식물검역인증원 중 각 호의 결합(모두). -/
abbrev allItems29s2p5 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제30조의2제1항. 방제 대상 병해충 등의 발생 신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem30s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제30조의2제2항. 방제 대상 병해충 등의 발생 신고 중 각 호의 결합(모두). -/
abbrev allItems30s2p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제30조의3제4항. 병해충 정밀검사기관의 지정 등 중 ‘1개월 이내’. -/
abbrev bound30s3p4 (months : Nat) : Prop :=
  months ≤ 1

/-- 제30조의3제5항. 병해충 정밀검사기관의 지정 등 중 ‘매년’의 주기. -/
abbrev annual30s3p5 (years : Nat) : Prop :=
  years = 1

/-- 제30조의4제1항. 정밀검사기관의 지정 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem30s4p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제30조의4제1항. 정밀검사기관의 지정 취소 등 중 ‘6개월 이내’. -/
abbrev bound30s4p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제30조의4제2항. 정밀검사기관의 지정 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem30s4p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제32조제1항. 방제계획 중 ‘5년마다’. -/
abbrev cycle32p1 (years : Nat) : Prop :=
  years = 5

/-- 제33조제3항. 병해충 발생의 예찰 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation33p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제33조의2제4항. 병해충 예찰조사기관의 지정 등 중 ‘1개월 이내’. -/
abbrev bound33s2p4 (months : Nat) : Prop :=
  months ≤ 1

/-- 제33조의3제1항. 예찰조사기관의 지정 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem33s3p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제33조의3제1항. 예찰조사기관의 지정 취소 등 중 ‘6개월 이내’. -/
abbrev bound33s3p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제33조의3제2항. 예찰조사기관의 지정 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem33s3p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제33조의4제1항. 자료ㆍ정보 제공의 요청 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation33s4p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제33조의5제2항. 예방 교육 및 예방 수칙의 준수 등 중 ‘1회 이상’. -/
abbrev bound33s5p2 (times : Nat) : Prop :=
  times ≥ 1

/-- 제37조의2제1항. 발굴의 금지 중 ‘20년 이내’. -/
abbrev bound37s2p1 (years : Nat) : Prop :=
  years ≤ 20

/-- 제38조제1항제3호. 손실보상 중 ‘1회 이상’. -/
abbrev bound38p1i3 (times : Nat) : Prop :=
  times ≥ 1

/-- 제38조제1항제7호. 손실보상 중 ‘2회 이상’. -/
abbrev bound38p1i7 (times : Nat) : Prop :=
  times ≥ 2

/-- 제40조의2. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem40s2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제40조의3제1항. 지위승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem40s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제40조의3제2항. 지위승계 중 ‘6개월 이내’. -/
abbrev bound40s3p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제41조제2항. 등록취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제41조제2항. 등록취소 등 중 ‘2년 이내’. -/
abbrev bound41p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제41조제2항제2호. 등록취소 등 중 ‘1년 이상’. -/
abbrev bound41p2i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제41조제2항제6호. 등록취소 등 중 ‘6개월 이내’. -/
abbrev bound41p2i6 (months : Nat) : Prop :=
  months ≤ 6

/-- 제43조제1항. 포상금 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p1 (item1 item2 item3 item3s2 item3s3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item3s3 ∨ item4 ∨ item5 ∨ item6

/-- 제45조의2제2항. 행정기관 간 업무협조 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation45s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제45조의3. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem45s3 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제45조의4제1항. 식물검역 안내ㆍ교육 중 각 호의 결합(어느 하나). -/
abbrev anyItem45s4p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제45조의4제2항. 식물검역 안내ㆍ교육 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation45s4p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제46조의2. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem46s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제46조의2. 벌칙 중 ‘3년 이하’. -/
abbrev bound46s2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제46조의2. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount46s2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제47조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem47 (item1 item2 item3 item4 item4s2 item4s3 item5 item6 item6s2 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item4s3 ∨ item5 ∨ item6 ∨ item6s2 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제47조. 벌칙 중 ‘3년 이하’. -/
abbrev bound47 (years : Nat) : Prop :=
  years ≤ 3

/-- 제47조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount47 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제47조의2. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem47s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제47조의2. 벌칙 중 ‘1년 이하’. -/
abbrev bound47s2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제47조의2. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount47s2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제48조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem48 (item1 item2 item3 item3s2 item3s3 item3s4 item3s5 item3s6 item4 item5 item6 item7 item8 item8s2 item8s3 item8s4 item8s5 item8s6 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item3s3 ∨ item3s4 ∨ item3s5 ∨ item3s6 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item8s2 ∨ item8s3 ∨ item8s4 ∨ item8s5 ∨ item8s6 ∨ item9 ∨ item10

/-- 제48조. 벌칙 중 ‘1년 이하’. -/
abbrev bound48 (years : Nat) : Prop :=
  years ≤ 1

/-- 제48조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount48 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제48조의2. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem48s2 (item1 item1s2 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4

/-- 제48조의2. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount48s2 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제50조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제50조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount50p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제50조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p2 (item1 item2 item2s2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4

/-- 제50조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount50p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제50조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p3 (item1 item1s2 item2 item3 item3s2 item3s3 item4 item4s2 item4s3 item4s4 item4s5 item4s6 item4s7 item4s8 item5 item6 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item3s2 ∨ item3s3 ∨ item4 ∨ item4s2 ∨ item4s3 ∨ item4s4 ∨ item4s5 ∨ item4s6 ∨ item4s7 ∨ item4s8 ∨ item5 ∨ item6

/-- 제50조제3항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount50p3 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.PlantQuarantine
