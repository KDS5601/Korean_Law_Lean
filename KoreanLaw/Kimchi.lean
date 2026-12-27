import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 김치산업 진흥법 -/

namespace KoreanLaw.Kimchi

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«김치» : LegalTerm .kimchi :=
  ⟨"김치", "제2조제1호", "“김치”란 배추 등 채소류를 주원료로 하여 절임과 양념혼합공정을 거쳐 그대로 또는 발효시켜 제조한 것을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«주원료» : LegalTerm .kimchi :=
  ⟨"주원료", "제2조제2호", "“주원료”란 제조하려는 김치의 제품 특성을 나타낼 수 있는 원료(원료가 여러 종류인 경우에는 최종 제품에 혼합된 비율이 높은 순서로 3개 이내의 원료)를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«김치재료» : LegalTerm .kimchi :=
  ⟨"김치재료", "제2조제3호", "“김치재료”란 배추, 무, 고춧가루, 마늘, 생강, 파, 소금, 젓갈 등 김치제조에 사용되는 원료를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«김치산업» : LegalTerm .kimchi :=
  ⟨"김치산업", "제2조제4호", "“김치산업”이란 김치를 생산, 가공, 제조, 조리, 포장, 보관, 수송 또는 판매하는 산업으로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«김치사업자» : LegalTerm .kimchi :=
  ⟨"김치사업자", "제2조제5호", "“김치사업자”란 김치산업과 관련된 경제활동을 하는 자를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«농어업인» : LegalTerm .kimchi :=
  ⟨"농어업인", "제2조제6호", "“농어업인”이란 「농업ㆍ농촌 및 식품산업 기본법」 제3조제2호에 따른 농업인과 「수산업ㆍ어촌 발전 기본법」 제3조제3호에 따른 어업인을 말한다."⟩

/-- 제18조제1항. 설치 선언. -/
def «설치».«사업자단체» : Institution .kimchi :=
  ⟨"사업자단체", "제18조제1항", .optional, "김치사업자는 김치산업의 발전을 위하여 농림축산식품부장관의 인가를 받아 사업자단체를 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제12조제5항. 김치산업 전문인력 양성기관의 지정을 취소하려는 경우 청문을 해야 한다. 해당 처분의 근거와 권한은 별도로 확인한다. -/
abbrev priorHearing (competentAuthority specifiedDispositionIntended hearingHeld : Prop) : Prop :=
  competentAuthority ∧ specifiedDispositionIntended → hearingHeld

/-- 제28조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
농림축산식품부장관이 제27조제2항에 따라 위탁한 업무에 종사하는 생산자단체 및 김치사업을 하는 법인ㆍ단체의 임직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 종합계획의 수립 중 ‘5년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 5

/-- 제4조제2항. 종합계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems4p2 (item1 item2 item3 item4 item4s2 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item4s2 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제4조제6항. 종합계획의 수립 중 ‘매년’의 주기. -/
abbrev annual4p6 (years : Nat) : Prop :=
  years = 1

/-- 제12조제4항. 전문인력 양성 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제12조제4항. 전문인력 양성 중 ‘6개월 이내’. -/
abbrev bound12p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제20조의2제1항. 김치의 날 중 ‘매년’의 주기. -/
abbrev annual20s2p1 (years : Nat) : Prop :=
  years = 1

end KoreanLaw.Kimchi
