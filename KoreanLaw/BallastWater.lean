import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 선박평형수(船舶平衡水) 관리법 -/

namespace KoreanLaw.BallastWater

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«선박» : LegalTerm .ballastWater :=
  ⟨"선박", "제2조제1호", "\"선박\"이란 「선박안전법」 제2조제1호에 따른 선박을 말한다."⟩

/-- 제2조제1호의2. 정의 선언. -/
def «정의».«총톤수» : LegalTerm .ballastWater :=
  ⟨"총톤수", "제2조제1호의2", "\"총톤수\"란 「선박법」 제3조제1항제1호에 따른 국제총톤수를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«선박평형수» : LegalTerm .ballastWater :=
  ⟨"선박평형수", "제2조제2호", "\"선박평형수(船舶平衡水)\"란 선박의 중심을 잡기 위하여 선박에 실려 있는 물(그 물에 녹아 있는 물질 또는 그 물속에 서식하는 수중생물체ㆍ병원균을 포함한다)을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«침전물» : LegalTerm .ballastWater :=
  ⟨"침전물", "제2조제3호", "\"침전물\"이란 선박평형수를 선박에 싣는 과정에서 선박에 들어와 선박평형수에 침전된 물질 또는 선박평형수를 배출한 후 선박에 남는 물질을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«처리» : LegalTerm .ballastWater :=
  ⟨"처리", "제2조제4호", "\"처리\"란 유해수중생물을 기계적ㆍ물리적ㆍ화학적 또는 생물학적 방법을 사용하여 제거하거나 또는 무해(無害)하게 하는 것을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«교환» : LegalTerm .ballastWater :=
  ⟨"교환", "제2조제5호", "\"교환\"이란 선박에 실려 있는 선박평형수를 선박의 밖에 있는 물로 바꾸는 것을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«주입» : LegalTerm .ballastWater :=
  ⟨"주입", "제2조제6호", "\"주입\"이란 선박의 밖으로부터 선박의 안으로 선박평형수를 싣는 것을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«배출» : LegalTerm .ballastWater :=
  ⟨"배출", "제2조제7호", "\"배출\"이란 선박의 안에서부터 선박의 밖으로 선박평형수 또는 침전물을 내보내는 것을 말한다. 다만, 학술 목적의 조사ㆍ연구와 관련한 것을 제외한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«유해수중생물» : LegalTerm .ballastWater :=
  ⟨"유해수중생물", "제2조제8호", "\"유해수중생물\"이란 강ㆍ호소(湖沼)ㆍ바다 등의 수역에 유입될 경우 자연환경ㆍ사람ㆍ재화 또는 수중생물의 다양성에 해로운 결과를 미치거나 해당 수역을 이용ㆍ개발하는 데에 장애가 되는 수중생물체 또는 병원균을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«선박평형수관리» : LegalTerm .ballastWater :=
  ⟨"선박평형수관리", "제2조제9호", "\"선박평형수관리\"란 선박평형수 또는 침전물을 처리, 교환, 주입 또는 배출하는 등 선박평형수를 통한 유해수중생물의 유입을 통제하는 것을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«처리물질» : LegalTerm .ballastWater :=
  ⟨"처리물질", "제2조제10호", "\"처리물질\"이란 유해수중생물을 처리하는 데에 사용되는 물질이나 생물체(바이러스 및 균류를 포함한다)를 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«관할수역» : LegalTerm .ballastWater :=
  ⟨"관할수역", "제2조제11호", "\"관할수역\"이란 다음 각 목의 수역을 말한다.\n가. 「영해 및 접속수역법」 제1조에 따른 영해\n나. 「영해 및 접속수역법」 제3조에 따른 내수\n다. 「배타적 경제수역 및 대륙붕에 관한 법률」 제2조에 따른 배타적경제수역"⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«건조된 선박» : LegalTerm .ballastWater :=
  ⟨"건조된 선박", "제2조제12호", "\"건조된 선박\"이란 용골이 거치되거나 이와 동등한 건조단계(선박의 전체 건조 구조물 견적 중량의 1퍼센트 또는 50톤 이상의 조립이 이루어진 단계)에 있는 선박과 해양수산부령으로 정하는 주요개조(主要改造)를 시작하는 선박을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제41조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
이 법에 따른 대행기관의 임직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

/-- 제44조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제42조 또는 제43조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제3항. 적용 범위 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p3 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제15조제1항. 검사증서의 유효기간 중 ‘5년 이내’. -/
abbrev bound15p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제15조제2항. 검사증서의 유효기간 중 ‘5개월 이내’. -/
abbrev bound15p2 (months : Nat) : Prop :=
  months ≤ 5

/-- 제17조의4제1항. 형식승인을 받은 자의 지위 승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem17s4p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제17조의4제2항. 형식승인을 받은 자의 지위 승계 중 ‘1개월 이내’. -/
abbrev bound17s4p2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제18조제1항. 형식승인의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item1s2 item1s3 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item2 ∨ item3 ∨ item4

/-- 제18조제1항. 형식승인의 취소 등 중 ‘6개월 이내’. -/
abbrev bound18p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제18조제1항제3호. 형식승인의 취소 등 중 ‘2년 이상’. -/
abbrev bound18p1i3 (years : Nat) : Prop :=
  years ≥ 2

/-- 제19조제3항. 형식승인시험기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p3 (item1 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제19조제3항. 형식승인시험기관의 지정 등 중 ‘6개월 이내’. -/
abbrev bound19p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제20조의2제2항. 독립시험기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem20s2p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제20조의2제2항. 독립시험기관의 지정 등 중 ‘6개월 이내’. -/
abbrev bound20s2p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제20조의2제4항. 독립시험기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem20s2p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제20조의2제4항. 독립시험기관의 지정 등 중 ‘1년 이내’. -/
abbrev bound20s2p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제22조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem22 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제25조제3항. 선박평형수처리업의 승계 등 중 ‘1개월 이내’. -/
abbrev bound25p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제26조제1항. 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제26조제1항. 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound26p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제26조제1항제1호. 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound26p1i1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제26조제1항제3호. 등록의 취소 등 중 ‘2회 이상’. -/
abbrev bound26p1i3 (times : Nat) : Prop :=
  times ≥ 2

/-- 제26조제1항제8호. 등록의 취소 등 중 ‘1년 이내’. -/
abbrev bound26p1i8 (years : Nat) : Prop :=
  years ≤ 1

/-- 제26조제1항제8호. 등록의 취소 등 중 ‘1년 이상’. -/
abbrev bound26p1i8n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제28조제6항. 선박평형수관리를 위한 항만국통제 중 ‘90일 이내’. -/
abbrev bound28p6 (days : Nat) : Prop :=
  days ≤ 90

/-- 제28조제7항. 선박평형수관리를 위한 항만국통제 중 ‘60일 이내’. -/
abbrev bound28p7 (days : Nat) : Prop :=
  days ≤ 60

/-- 제30조제2항. 검사 등의 대행 중 ‘5년 이내’. -/
abbrev bound30p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제32조제1항. 재검사 등 중 ‘90일 이내’. -/
abbrev bound32p1 (days : Nat) : Prop :=
  days ≤ 90

/-- 제35조제2항. 선박검사원 중 ‘1년 이내’. -/
abbrev bound35p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제36조의2제2항. 교육기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem36s2p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제36조의2제2항. 교육기관의 지정 등 중 ‘6개월 이내’. -/
abbrev bound36s2p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제37조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem37 (item1 item2 item2s2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제38조제1항. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p1 (item1 item1s2 item1s3 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제42조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem42 (item1 item2 item3 item4 item5 item6 item7 item7s2 item8 item9 item10 item11 item12 item13 item14 item15 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item7s2 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15

/-- 제42조. 벌칙 중 ‘1년 이하’. -/
abbrev bound42 (years : Nat) : Prop :=
  years ≤ 1

/-- 제42조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount42 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제43조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem43 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제43조. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount43 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제44조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare44 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제46조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p1 (item2 item3 item4 item4s2 item5 item6 item6s2 item6s3 item7 item8 item9 item9s2 item10 item11 : Prop) : Prop :=
  item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5 ∨ item6 ∨ item6s2 ∨ item6s3 ∨ item7 ∨ item8 ∨ item9 ∨ item9s2 ∨ item10 ∨ item11

/-- 제46조제1항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount46p1 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.BallastWater
