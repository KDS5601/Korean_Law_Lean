import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 수입식품안전관리 특별법 -/

namespace KoreanLaw.ImportedFood

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«수입식품등» : LegalTerm .importedFood :=
  ⟨"수입식품등", "제2조제1호", "“수입식품등”이란 해외에서 국내로 수입되는 「식품위생법」 제2조에 따른 식품, 식품첨가물, 기구, 용기ㆍ포장(이하 “식품등”이라 한다), 「건강기능식품에 관한 법률」 제3조에 따른 건강기능식품(이하 “건강기능식품”이라 한다) 및 「축산물 위생관리법」 제2조에 따른 축산물(이하 “축산물”이라 한다)을 말한다."⟩

/-- 제2조제1호의2. 정의 선언. -/
def «정의».«동물성 식품» : LegalTerm .importedFood :=
  ⟨"동물성 식품", "제2조제1호의2", "“동물성 식품”이란 해외에서 국내로 수입되는 「식품위생법」 제2조에 따른 식품(축산물은 제외한다) 중 다음 각 목의 어느 하나에 해당하는 식품으로서 대통령령으로 정하는 것을 말한다.\n가. 동물의 식육ㆍ원유 또는 알\n나. 가목의 식품을 원료로 하여 제조ㆍ가공한 식품\n다. 축산물을 원료로 하여 제조ㆍ가공한 식품"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«수입식품등의 유통이력추적관리» : LegalTerm .importedFood :=
  ⟨"수입식품등의 유통이력추적관리", "제2조제2호", "“수입식품등의 유통이력추적관리”란 수입식품등의 수입부터 판매 까지 단계별로 정보를 기록ㆍ관리하여 그 수입식품등의 안전성 등에 문제가 발생할 경우 그 수입식품등을 추적하여 원인을 규명하고 필요한 조치를 할 수 있도록 관리하는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«해외제조업소» : LegalTerm .importedFood :=
  ⟨"해외제조업소", "제2조제3호", "“해외제조업소”란 수입식품등(축산물은 제외한다)의 생산ㆍ제조ㆍ가공ㆍ처리ㆍ포장ㆍ보관 등을 하는 해외에 소재하는 시설(수산물을 생산ㆍ가공하는 선박을 포함한다)을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«해외작업장» : LegalTerm .importedFood :=
  ⟨"해외작업장", "제2조제4호", "“해외작업장”이란 해외에서 국내로 수입되는 축산물의 도축ㆍ집유(集乳)ㆍ제조ㆍ가공ㆍ보관 등을 하는 해외에 소재하는 작업장을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«영업자» : LegalTerm .importedFood :=
  ⟨"영업자", "제2조제5호", "“영업자”란 제15조제1항에 따라 영업등록을 한 자를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«현지실사» : LegalTerm .importedFood :=
  ⟨"현지실사", "제2조제6호", "“현지실사”란 해외제조업소 또는 해외작업장을 출입 및 검사하는 것을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«직접구매 해외식품등» : LegalTerm .importedFood :=
  ⟨"직접구매 해외식품등", "제2조제7호", "“직접구매 해외식품등”이란 개인이 자가소비를 목적으로 해외의 사이버몰(컴퓨터 등과 정보통신설비를 이용하여 재화 등을 거래할 수 있도록 설정된 가상의 영업장을 말한다. 이하 같다)에서 직접 구매하는 식품등ㆍ건강기능식품 및 축산물을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제16조제4항. 승계 시 준용과 제15조제7항제5호 해당 상속인의 특례. -/
abbrev succession (coveredSuccession articleFifteenApplies disqualifiedHeir withinThreeMonths :
    Prop) : Prop :=
  coveredSuccession → (articleFifteenApplies ↔ ¬(disqualifiedHeir ∧ withinThreeMonths))

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제5항. 해외제조업소 등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제6조제1항. 해외제조업소의 현지실사 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제6조제2항. 해외제조업소의 현지실사 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제6조의2제5항. 해외제조업소 식품안전관리인증 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem6s2p5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제7조제7항. 우수수입업소 등록 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p7 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제7조제7항제2호. 우수수입업소 등록 등 중 ‘2개월 이상’. -/
abbrev bound7p7i2 (months : Nat) : Prop :=
  months ≥ 2

/-- 제10조제6항. 해외식품 위생평가기관 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p6 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제10조제6항. 해외식품 위생평가기관 지정 등 중 ‘6개월 이내’. -/
abbrev bound10p6 (months : Nat) : Prop :=
  months ≤ 6

/-- 제13조제1항. 해외작업장의 등록 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 item3 item3s2 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item5 ∨ item6

/-- 제15조제7항. 영업의 등록 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p7 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제16조제2항. 영업의 승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제16조제3항. 영업의 승계 중 ‘1개월 이내’. -/
abbrev bound16p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제17조제1항. 위생 교육 중 ‘매년’의 주기. -/
abbrev annual17p1 (years : Nat) : Prop :=
  years = 1

/-- 제20조제4항. 수입신고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p4 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제21조제3항. 수입검사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p3 (item1 item3 item4 : Prop) : Prop :=
  item1 ∨ item3 ∨ item4

/-- 제22조제1항. 검사명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제24조제1항. 유통관리 계획 수립ㆍ시행 중 ‘매년’의 주기. -/
abbrev annual24p1 (years : Nat) : Prop :=
  years = 1

/-- 제25조제2항. 출입ㆍ검사ㆍ수거 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation25p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제25조의2제1항. 직접구매 해외식품등에 관한 위해 정보 게시 중 ‘1회 이상’. -/
abbrev bound25s2p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제25조의3제1항. 국내 반입차단 대상 원료ㆍ성분의 지정 및 해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem25s3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제25조의5제2항. 직접구매 해외식품등에 대한 실태조사 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation25s5p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제25조의6. 수입식품등 자율적 관리의 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem25s6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제26조제1항. 교육명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제29조제1항. 등록취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p1 (item1 item2 item3 item4 item5 item6 item6s2 item7 item8 item9 item10 item11 item12 item13 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item6s2 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13

/-- 제29조제1항. 등록취소 등 중 ‘6개월 이내’. -/
abbrev bound29p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제29조제2항. 등록취소 등 중 ‘6개월 이상’. -/
abbrev bound29p2 (months : Nat) : Prop :=
  months ≥ 6

/-- 제32조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem32 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제33조제1항. 영업정지 등의 처분을 갈음하여 부과하는 과징금 처분 중 ‘10억원 이하’(원 단위). -/
abbrev amount33p1 (won : Nat) : Prop :=
  won ≤ 1000000000

/-- 제33조제6항. 영업정지 등의 처분을 갈음하여 부과하는 과징금 처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제34조제1항. 위해 수입식품등의 판매 등에 따른 과징금 부과 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제34조제1항. 위해 수입식품등의 판매 등에 따른 과징금 부과 등 중 ‘2배 이하’. -/
abbrev bound34p1 (multiple : Nat) : Prop :=
  multiple ≤ 2

/-- 제34조제1항제1호. 위해 수입식품등의 판매 등에 따른 과징금 부과 등 중 ‘2개월 이상’. -/
abbrev bound34p1i1 (months : Nat) : Prop :=
  months ≥ 2

/-- 제36조의2제1항. 포상금 지급 중 각 호의 결합(어느 하나). -/
abbrev anyItem36s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제39조의2제2항. 수입식품통합정보시스템의 구축ㆍ운영 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation39s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제41조. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem41 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제42조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem42 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제42조. 벌칙 중 ‘5년 이하’. -/
abbrev bound42 (years : Nat) : Prop :=
  years ≤ 5

/-- 제42조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount42 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제43조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem43 (item1 item2 item3 item4 item5 item6 item7 item7s2 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item7s2 ∨ item8 ∨ item9

/-- 제43조. 벌칙 중 ‘3년 이하’. -/
abbrev bound43 (years : Nat) : Prop :=
  years ≤ 3

/-- 제43조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount43 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제44조. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem44 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제45조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare45 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제46조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제46조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount46p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제46조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount46p2 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제46조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제46조제3항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount46p3 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.ImportedFood
