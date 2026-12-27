import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 해양이용영향평가법 -/

namespace KoreanLaw.MarineImpact

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«해양» : LegalTerm .marineImpact :=
  ⟨"해양", "제2조제1호", "“해양”이란 「해양수산발전 기본법」 제3조제1호에 따른 해양을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«해양수산자원» : LegalTerm .marineImpact :=
  ⟨"해양수산자원", "제2조제2호", "“해양수산자원”이란 「해양수산발전 기본법」 제3조제2호에 따른 해양수산자원을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«해양이용ㆍ개발사업» : LegalTerm .marineImpact :=
  ⟨"해양이용ㆍ개발사업", "제2조제3호", "“해양이용ㆍ개발사업”이란 해양수산자원을 이용하거나 개발하는 과정에서 해양환경이나 기존의 해양이용에 영향을 미치거나 영향을 줄 것으로 예상되는 행위 또는 사업을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«해양이용협의» : LegalTerm .marineImpact :=
  ⟨"해양이용협의", "제2조제4호", "“해양이용협의”란 해양이용ㆍ개발사업에 대한 면허, 허가, 협의, 승인 또는 지정 등(이하 “면허등”이라 한다)을 하려는 행정기관(이하 “처분기관”이라 한다)의 장이 해당 행위 또는 사업에 대한 해양이용의 적정성과 해양환경에 미치는 영향에 관하여 해양수산부장관과 협의하는 일련의 절차를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«해양이용영향평가» : LegalTerm .marineImpact :=
  ⟨"해양이용영향평가", "제2조제5호", "“해양이용영향평가”란 해양환경에 미치는 영향이 크거나 사회적 갈등을 유발할 우려가 있는 해양이용ㆍ개발사업에 대하여 해양환경에 미치는 영향을 사전에 조사, 예측 및 평가하여 해양환경에 미치는 부정적인 영향을 줄이기 위한 방안을 마련하고, 해당 해양이용ㆍ개발사업에 대한 이해관계자의 수용성을 확보하기 위한 일련의 절차를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제53조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제52조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제9조제1항. 해양이용협의의 대상 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제9조제4항. 해양이용협의의 대상 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p4 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제12조제4항. 협의서의 검토 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제12조제4항. 협의서의 검토 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation12p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제12조제5항. 협의서의 검토 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조제1항. 해양이용영향평가의 대상 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제16조제5항. 평가서 초안에 대한 의견 청취 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제24조제1항. 사업계획 변경에 따른 협의 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제26조. 사업 진행상황 통보 중 ‘3개월 이상’. -/
abbrev bound26 (months : Nat) : Prop :=
  months ≥ 3

/-- 제26조. 사업 진행상황 통보 중 ‘3개월 이상’. -/
abbrev bound26n2 (months : Nat) : Prop :=
  months ≥ 3

/-- 제30조제3항. 조치명령 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조제4항. 해양이용영향평가서등의 작성의 대행 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제34조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem34 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제36조제2항. 권리ㆍ의무의 승계 중 ‘1개월 이내’. -/
abbrev bound36p2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제38조제1항. 평가대행자의 등록취소 또는 업무정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제38조제1항. 평가대행자의 등록취소 또는 업무정지 중 ‘6개월 이내’. -/
abbrev bound38p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제38조제1항제4호. 평가대행자의 등록취소 또는 업무정지 중 ‘6개월 이내’. -/
abbrev bound38p1i4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제38조제1항제5호. 평가대행자의 등록취소 또는 업무정지 중 ‘2년 이내’. -/
abbrev bound38p1i5 (years : Nat) : Prop :=
  years ≤ 2

/-- 제38조제1항제5호. 평가대행자의 등록취소 또는 업무정지 중 ‘2년 이상’. -/
abbrev bound38p1i5n2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제38조제1항제6호. 평가대행자의 등록취소 또는 업무정지 중 ‘1년 이내’. -/
abbrev bound38p1i6 (years : Nat) : Prop :=
  years ≤ 1

/-- 제41조제1항. 대행업무 실적의 보고 등 중 ‘30일 이내’. -/
abbrev bound41p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제41조제3항. 대행업무 실적의 보고 등 중 ‘매년’의 주기. -/
abbrev annual41p3 (years : Nat) : Prop :=
  years = 1

/-- 제44조제2항. 연구ㆍ조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation44p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제46조제4항. 전문인력의 양성 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제46조제4항. 전문인력의 양성 중 ‘6개월 이내’. -/
abbrev bound46p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제46조제4항제4호. 전문인력의 양성 중 ‘1년 이상’. -/
abbrev bound46p4i4 (years : Nat) : Prop :=
  years ≥ 1

/-- 제49조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem49 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제51조. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem51 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제52조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem52p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제52조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound52p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제52조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount52p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제52조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem52p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제52조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound52p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제52조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount52p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제52조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem52p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제52조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound52p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제52조제3항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount52p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제53조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare53 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제54조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem54p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제54조제1항. 과태료 중 ‘5천만원 이하’(원 단위). -/
abbrev amount54p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제54조제2항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount54p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제54조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem54p3 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제54조제3항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount54p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제54조제4항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem54p4 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제54조제4항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount54p4 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.MarineImpact
