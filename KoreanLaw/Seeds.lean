import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 종자산업법 -/

namespace KoreanLaw.Seeds

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«종자» : LegalTerm .seeds :=
  ⟨"종자", "제2조제1호", "“종자”란 증식용 또는 재배용으로 쓰이는 씨앗, 버섯 종균(種菌), 묘목(苗木), 포자(胞子) 또는 영양체(營養體)인 잎ㆍ줄기ㆍ뿌리 등을 말한다."⟩

/-- 제2조제1호의2. 정의 선언. -/
def «정의».«묘» : LegalTerm .seeds :=
  ⟨"묘", "제2조제1호의2", "“묘”(苗)란 재배용으로 쓰이는 씨앗을 뿌려 발아시킨 어린식물체와 그 어린식물체를 서로 접목(接木)시킨 어린식물체를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«종자산업» : LegalTerm .seeds :=
  ⟨"종자산업", "제2조제2호", "“종자산업”이란 종자와 묘를 연구개발ㆍ육성ㆍ증식ㆍ생산ㆍ가공ㆍ유통ㆍ수출ㆍ수입 또는 전시 등을 하거나 이와 관련된 산업을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«작물» : LegalTerm .seeds :=
  ⟨"작물", "제2조제3호", "“작물”이란 농산물 또는 임산물의 생산을 위하여 재배되는 모든 식물을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«품종» : LegalTerm .seeds :=
  ⟨"품종", "제2조제4호", "“품종”이란 「식물신품종 보호법」 제2조제2호의 품종을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«품종성능» : LegalTerm .seeds :=
  ⟨"품종성능", "제2조제5호", "“품종성능”이란 품종이 이 법에서 정하는 일정 수준 이상의 재배 및 이용상의 가치를 생산하는 능력을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«보증종자» : LegalTerm .seeds :=
  ⟨"보증종자", "제2조제6호", "“보증종자”란 이 법에 따라 해당 품종의 진위성(眞僞性)과 해당 품종 종자의 품질이 보증된 채종(採種) 단계별 종자를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«종자관리사» : LegalTerm .seeds :=
  ⟨"종자관리사", "제2조제7호", "“종자관리사”란 제27조에 따라 등록한 사람으로서 종자업자가 생산하여 판매ㆍ수출하거나 수입하려는 종자를 보증하는 사람을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«종자업» : LegalTerm .seeds :=
  ⟨"종자업", "제2조제8호", "“종자업”이란 종자를 생산ㆍ가공 또는 다시 포장(包裝)하여 판매하는 행위를 업(業)으로 하는 것을 말한다."⟩

/-- 제2조제8호의2. 정의 선언. -/
def «정의».«육묘업» : LegalTerm .seeds :=
  ⟨"육묘업", "제2조제8호의2", "“육묘업”이란 묘를 생산하여 판매하는 행위를 업으로 하는 것을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«종자업자» : LegalTerm .seeds :=
  ⟨"종자업자", "제2조제9호", "“종자업자”란 이 법에 따라 종자업을 경영하는 자를 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«육묘업자» : LegalTerm .seeds :=
  ⟨"육묘업자", "제2조제10호", "“육묘업자”란 이 법에 따라 육묘업을 경영하는 자를 말한다."⟩

/-- 제48조제2항. 설치 선언. -/
def «설치».«분쟁조정협의회» : Institution .seeds :=
  ⟨"분쟁조정협의회", "제48조제2항", .required, "제1항에 따른 분쟁조정에 관한 사항을 심의하기 위하여 농림축산식품부령으로 정하는 기관에 분쟁조정협의회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조제1항. 종합계획 등. 5년 단위의 수립 및 시행 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp implemented : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp ∧ implemented

/-- 제50조제1항. 전문인력 양성기관의 지정을 취소하려는 경우 청문을 해야 한다. 해당 처분의 근거와 권한은 별도로 확인한다. -/
abbrev priorHearing (competentAuthority specifiedDispositionIntended hearingHeld : Prop) : Prop :=
  competentAuthority ∧ specifiedDispositionIntended → hearingHeld

/-- 제55조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제54조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항. 종합계획 등 중 ‘5년마다’. -/
abbrev cycle3p1 (years : Nat) : Prop :=
  years = 5

/-- 제3조제2항. 종합계획 등 중 각 호의 결합(모두). -/
abbrev allItems3p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제6조제4항. 전문인력의 양성 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제6조제4항. 전문인력의 양성 중 ‘3개월 이내’. -/
abbrev bound6p4 (months : Nat) : Prop :=
  months ≤ 3

/-- 제6조제4항제4호. 전문인력의 양성 중 ‘1년 이상’. -/
abbrev bound6p4i4 (years : Nat) : Prop :=
  years ≥ 1

/-- 제12조제4항. 종자산업진흥센터의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제12조제4항. 종자산업진흥센터의 지정 등 중 ‘3개월 이내’. -/
abbrev bound12p4 (months : Nat) : Prop :=
  months ≤ 3

/-- 제12조제4항제4호. 종자산업진흥센터의 지정 등 중 ‘1년 이상’. -/
abbrev bound12p4i4 (years : Nat) : Prop :=
  years ≥ 1

/-- 제19조제3항. 품종목록 등재의 유효기간 중 ‘1년 이내’. -/
abbrev bound19p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제20조제1항. 품종목록 등재의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제22조. 품종목록 등재품종 등의 종자생산 중 각 호의 결합(어느 하나). -/
abbrev anyItem22 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제23조제3항. 종자결함으로 인한 피해 보상 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation23p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제25조제1항. 국가보증의 대상 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제26조. 자체보증의 대상 중 각 호의 결합(어느 하나). -/
abbrev anyItem26 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제27조제4항. 종자관리사의 자격기준 등 중 ‘1년 이내’. -/
abbrev bound27p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제28조제1항. 포장검사 중 ‘1회 이상’. -/
abbrev bound28p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제34조. 보증의 실효 중 각 호의 결합(어느 하나). -/
abbrev anyItem34 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제36조의4제1항. 무병화인증의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem36s4p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제36조의5제6항. 무병화인증기관의 지정 등 중 ‘10일 이내’. -/
abbrev bound36s5p6 (days : Nat) : Prop :=
  days ≤ 10

/-- 제36조의6제1항. 무병화인증기관의 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem36s6p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제36조의6제1항. 무병화인증기관의 지정취소 등 중 ‘6개월 이내’. -/
abbrev bound36s6p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제36조의6제1항제6호. 무병화인증기관의 지정취소 등 중 ‘1년 이상’. -/
abbrev bound36s6p1i6 (years : Nat) : Prop :=
  years ≥ 1

/-- 제37조제2항. 종자업의 등록 등 중 ‘1명 이상’. -/
abbrev bound37p2 (people : Nat) : Prop :=
  people ≥ 1

/-- 제38조제1항. 품종의 생산ㆍ수입 판매 신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제38조제5항. 품종의 생산ㆍ수입 판매 신고 중 ‘20일 이내’. -/
abbrev bound38p5 (days : Nat) : Prop :=
  days ≤ 20

/-- 제38조제5항. 품종의 생산ㆍ수입 판매 신고 중 ‘7일 이내’. -/
abbrev bound38p5n2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제39조제1항. 종자업 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12

/-- 제39조제1항. 종자업 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound39p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제39조제1항제2호. 종자업 등록의 취소 등 중 ‘1년 이내’. -/
abbrev bound39p1i2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제39조제1항제2호. 종자업 등록의 취소 등 중 ‘1년 이상’. -/
abbrev bound39p1i2n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제39조의2제1항. 육묘업 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem39s2p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제39조의2제1항. 육묘업 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound39s2p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제39조의2제1항제2호. 육묘업 등록의 취소 등 중 ‘1년 이내’. -/
abbrev bound39s2p1i2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제39조의2제1항제2호. 육묘업 등록의 취소 등 중 ‘1년 이상’. -/
abbrev bound39s2p1i2n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제39조의3제2항. 종자의 생산 또는 판매 이력의 기록ㆍ보관 등 중 각 호의 결합(모두). -/
abbrev allItems39s3p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제39조의3제3항. 종자의 생산 또는 판매 이력의 기록ㆍ보관 등 중 각 호의 결합(모두). -/
abbrev allItems39s3p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제39조의5제2항. 종자이력 관리 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation39s5p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제46조제1항. 종자시료의 보관 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제47조제4항. 분쟁대상 종자 및 묘의 시험ㆍ분석 등 중 ‘7일 이내’. -/
abbrev bound47p4 (days : Nat) : Prop :=
  days ≤ 7

/-- 제52조제5항. 수수료의 면제 및 반환 중 ‘3년 이내’. -/
abbrev bound52p5 (years : Nat) : Prop :=
  years ≤ 3

/-- 제54조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound54p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제54조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount54p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제54조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound54p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제54조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount54p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제54조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound54p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제54조제3항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount54p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제55조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare55 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제56조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount56p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제56조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount56p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제56조제3항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount56p3 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제56조제4항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount56p4 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.Seeds
