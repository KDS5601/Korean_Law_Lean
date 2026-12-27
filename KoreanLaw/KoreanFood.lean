import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 한식진흥법 -/

namespace KoreanLaw.KoreanFood

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«한식» : LegalTerm .koreanFood :=
  ⟨"한식", "제2조제1호", "“한식”이란 우리나라에서 사용되어 온 식재료 또는 그와 유사한 식재료를 사용하여 우리나라 고유의 조리방법 또는 그와 유사한 조리방법을 이용하여 만들어진 음식과 그 음식과 관련된 유형ㆍ무형의 자원ㆍ활동 및 음식문화를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«한식산업» : LegalTerm .koreanFood :=
  ⟨"한식산업", "제2조제2호", "“한식산업”이란 한식과 관련된 기획ㆍ개발ㆍ생산ㆍ유통ㆍ소비ㆍ수출 등의 산업을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«한식사업자» : LegalTerm .koreanFood :=
  ⟨"한식사업자", "제2조제3호", "“한식사업자”란 한식산업을 영위하는 자를 말한다."⟩

/-- 제16조제1항. 설치 선언. -/
def «설치».«한식진흥원» : Institution .koreanFood :=
  ⟨"한식진흥원", "제16조제1항", .required, "농림축산식품부장관은 한식과 한식산업의 진흥ㆍ발전에 관한 업무를 효율적으로 수행하기 위하여 한식진흥원(이하 “진흥원”이라 한다)을 설립한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제16조제2항. 진흥원의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

/-- 제17조. 전문인력 양성기관의 지정을 취소하려는 경우 청문을 해야 한다. 해당 처분의 근거와 권한은 별도로 확인한다. -/
abbrev priorHearing (competentAuthority specifiedDispositionIntended hearingHeld : Prop) : Prop :=
  competentAuthority ∧ specifiedDispositionIntended → hearingHeld

/-- 제19조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
제18조제2항에 따라 위탁한 업무에 종사하는 진흥원 또는 기관ㆍ단체의 임직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조의2제1항. 한식의 날 중 ‘매년’의 주기. -/
abbrev annual3s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제11조제4항. 전문인력의 양성 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제15조제3항. 해외 우수 한식당의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

end KoreanLaw.KoreanFood
