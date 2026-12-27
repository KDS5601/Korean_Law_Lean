import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 소음ㆍ진동관리법 -/

namespace KoreanLaw.NoiseVibration

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«소음» : LegalTerm .noiseVibration :=
  ⟨"소음", "제2조제1호", "\"소음(騷音)\"이란 기계ㆍ기구ㆍ시설, 그 밖의 물체의 사용 또는 공동주택(「주택법」 제2조제3호에 따른 공동주택을 말한다. 이하 같다) 등 기후에너지환경부령으로 정하는 장소에서 사람의 활동으로 인하여 발생하는 강한 소리를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«진동» : LegalTerm .noiseVibration :=
  ⟨"진동", "제2조제2호", "\"진동(振動)\"이란 기계ㆍ기구ㆍ시설, 그 밖의 물체의 사용으로 인하여 발생하는 강한 흔들림을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«소음ㆍ진동배출시설» : LegalTerm .noiseVibration :=
  ⟨"소음ㆍ진동배출시설", "제2조제3호", "\"소음ㆍ진동배출시설\"이란 소음ㆍ진동을 발생시키는 공장의 기계ㆍ기구ㆍ시설, 그 밖의 물체로서 기후에너지환경부령으로 정하는 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«소음ㆍ진동방지시설» : LegalTerm .noiseVibration :=
  ⟨"소음ㆍ진동방지시설", "제2조제4호", "\"소음ㆍ진동방지시설\"이란 소음ㆍ진동배출시설로부터 배출되는 소음ㆍ진동을 없애거나 줄이는 시설로서 기후에너지환경부령으로 정하는 것을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«방음시설» : LegalTerm .noiseVibration :=
  ⟨"방음시설", "제2조제5호", "\"방음시설(防音施設)\"이란 소음ㆍ진동배출시설이 아닌 물체로부터 발생하는 소음을 없애거나 줄이는 시설로서 기후에너지환경부령으로 정하는 것을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«방진시설» : LegalTerm .noiseVibration :=
  ⟨"방진시설", "제2조제6호", "\"방진시설\"이란 소음ㆍ진동배출시설이 아닌 물체로부터 발생하는 진동을 없애거나 줄이는 시설로서 기후에너지환경부령으로 정하는 것을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«공장» : LegalTerm .noiseVibration :=
  ⟨"공장", "제2조제7호", "\"공장\"이란 「산업집적활성화 및 공장설립에 관한 법률」 제2조제1호의 공장을 말한다. 다만, 「도시계획법」 제12조제1항에 따라 결정된 공항시설 안의 항공기 정비공장은 제외한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«교통기관» : LegalTerm .noiseVibration :=
  ⟨"교통기관", "제2조제8호", "\"교통기관\"이란 기차ㆍ자동차ㆍ전차ㆍ도로 및 철도 등을 말한다. 다만, 항공기와 선박은 제외한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«자동차» : LegalTerm .noiseVibration :=
  ⟨"자동차", "제2조제9호", "\"자동차\"란 「자동차관리법」 제2조제1호에 따른 자동차와 「건설기계관리법」 제2조제1호에 따른 건설기계 중 기후에너지환경부령으로 정하는 것을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«소음발생건설기계» : LegalTerm .noiseVibration :=
  ⟨"소음발생건설기계", "제2조제10호", "\"소음발생건설기계\"란 건설공사에 사용하는 기계 중 소음이 발생하는 기계로서 기후에너지환경부령으로 정하는 것을 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«휴대용음향기기» : LegalTerm .noiseVibration :=
  ⟨"휴대용음향기기", "제2조제11호", "\"휴대용음향기기\"란 휴대가 쉬운 소형 음향재생기기(음악재생기능이 있는 이동전화를 포함한다)로서 기후에너지환경부령으로 정하는 것을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조의3제1항. 종합계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle2s3p1 (years : Nat) : Prop :=
  years = 5

/-- 제2조의3제2항. 종합계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems2s3p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제17조. 허가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17 (item1 item3 item4 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item3 ∨ item4 ∨ item6 ∨ item7 ∨ item8

/-- 제17조. 허가의 취소 등 중 ‘6개월 이내’. -/
abbrev bound17 (months : Nat) : Prop :=
  months ≤ 6

/-- 제22조제3항. 특정공사의 사전신고 등 중 ‘4일 이내’. -/
abbrev bound22p3 (days : Nat) : Prop :=
  days ≤ 4

/-- 제31조의2제2항. 인증시험대행기관의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem31s2p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제31조의3. 인증시험대행기관의 지정 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem31s3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제31조의3. 인증시험대행기관의 지정 취소 중 ‘6개월 이내’. -/
abbrev bound31s3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제31조의4제1항. 과징금 처분 중 ‘5천만원 이하’(원 단위). -/
abbrev amount31s4p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제34조제1항. 인증의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제38조제1항. 운행차의 개선명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제38조제2항. 운행차의 개선명령 중 ‘10일 이내’. -/
abbrev bound38p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제42조. 결격 사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem42 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제43조. 등록취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem43 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제43조. 등록취소 등 중 ‘6개월 이내’. -/
abbrev bound43 (months : Nat) : Prop :=
  months ≤ 6

/-- 제43조제1호. 등록취소 등 중 ‘6개월 이내’. -/
abbrev bound43i1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제43조제4호. 등록취소 등 중 ‘2회 이상’. -/
abbrev bound43i4 (times : Nat) : Prop :=
  times ≥ 2

/-- 제43조제6호. 등록취소 등 중 ‘2년 이내’. -/
abbrev bound43i6 (years : Nat) : Prop :=
  years ≤ 2

/-- 제43조제6호. 등록취소 등 중 ‘2년 이상’. -/
abbrev bound43i6n2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제45조제5항. 소음도 검사기관의 지정 및 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem45p5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제45조제5항. 소음도 검사기관의 지정 및 취소 등 중 ‘6개월 이내’. -/
abbrev bound45p5 (months : Nat) : Prop :=
  months ≤ 6

/-- 제51조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem51 (item1 item2 item2s2 item3 item3s2 item4 item4s2 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item4s2 ∨ item5

/-- 제52조제1항. 연차 보고서의 제출 중 ‘매년’의 주기. -/
abbrev annual52p1 (years : Nat) : Prop :=
  years = 1

/-- 제56조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem56 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제56조. 벌칙 중 ‘3년 이하’. -/
abbrev bound56 (years : Nat) : Prop :=
  years ≤ 3

/-- 제56조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount56 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제57조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem57 (item1 item2 item3 item4 item5 item5s2 item5s3 item5s4 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item5s2 ∨ item5s3 ∨ item5s4 ∨ item6

/-- 제57조. 벌칙 중 ‘1년 이하’. -/
abbrev bound57 (years : Nat) : Prop :=
  years ≤ 1

/-- 제57조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount57 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제58조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem58 (item1 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item4 ∨ item5 ∨ item6

/-- 제58조. 벌칙 중 ‘6개월 이하’. -/
abbrev bound58 (months : Nat) : Prop :=
  months ≤ 6

/-- 제58조. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount58 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제59조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare59 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제60조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem60p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제60조제1항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount60p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제60조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem60p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제60조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount60p2 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제60조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem60p3 (item1 item2 item2s2 item2s3 item2s4 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item2s3 ∨ item2s4 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제60조제3항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount60p3 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.NoiseVibration
