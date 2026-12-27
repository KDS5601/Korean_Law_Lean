import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 건설폐기물의 재활용촉진에 관한 법률 -/

namespace KoreanLaw.ConstructionWaste

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«건설폐기물» : LegalTerm .constructionWaste :=
  ⟨"건설폐기물", "제2조제1호", "\"건설폐기물\"이란 「건설산업기본법」 제2조제4호에 해당하는 건설공사(이하 \"건설공사\"라 한다)로 인하여 건설현장에서 발생하는 5톤 이상의 폐기물(공사를 시작할 때부터 완료할 때까지 발생하는 것만 해당한다)로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«건설폐기물 처리업» : LegalTerm .constructionWaste :=
  ⟨"건설폐기물 처리업", "제2조제2호", "\"건설폐기물 처리업\"이란 건설폐기물의 수집ㆍ운반업 또는 중간처리업을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«수집ㆍ운반업» : LegalTerm .constructionWaste :=
  ⟨"수집ㆍ운반업", "제2조제3호", "\"수집ㆍ운반업\"이란 건설폐기물을 수집하여 처리장소로 운반하는 영업을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«중간처리업» : LegalTerm .constructionWaste :=
  ⟨"중간처리업", "제2조제4호", "\"중간처리업\"이란 건설폐기물을 분리, 선별, 파쇄하는 영업을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«허용보관량» : LegalTerm .constructionWaste :=
  ⟨"허용보관량", "제2조제5호", "\"허용보관량\"이란 수집ㆍ운반업을 하기 위하여 제21조제3항에 따라 허가를 받은 자(이하 \"수집ㆍ운반업자\"라 한다) 또는 중간처리업을 하기 위하여 같은 항에 따라 허가를 받은 자(이하 \"중간처리업자\"라 한다)가 해당 사업장에 보관할 수 있도록 같은 항에 따라 허가받은 건설폐기물의 양으로서 기후에너지환경부령으로 정하는 바에 따라 산출된 보관량을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«방치폐기물» : LegalTerm .constructionWaste :=
  ⟨"방치폐기물", "제2조제6호", "\"방치폐기물\"이란 수집ㆍ운반업자 또는 중간처리업자가 부도 또는 허가취소 등으로 인하여 건설폐기물을 적절하게 처리하지 아니하고, 해당 사업장에 방치하여 놓은 폐기물로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«순환골재» : LegalTerm .constructionWaste :=
  ⟨"순환골재", "제2조제7호", "\"순환골재\"란 물리적 또는 화학적 처리과정 등을 거쳐 건설폐기물을 제35조에 따른 순환골재 품질기준에 맞게 만든 것을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«순환골재 재활용제품» : LegalTerm .constructionWaste :=
  ⟨"순환골재 재활용제품", "제2조제8호", "\"순환골재 재활용제품\"이란 순환골재를 원료로 사용하여 만든 제품으로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«배출자» : LegalTerm .constructionWaste :=
  ⟨"배출자", "제2조제9호", "\"배출자\"란 발주자 또는 발주자로부터 최초로 건설공사 전부를 도급받은 자를 말한다. 다만, 제15조에 따라 건설공사와 건설폐기물 처리용역을 분리 발주한 경우에는 발주자를 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«발주자» : LegalTerm .constructionWaste :=
  ⟨"발주자", "제2조제10호", "\"발주자\"란 건설공사 전부를 최초로 위탁하는 자(자기가 그 건설공사를 직접 하는 자를 포함한다)를 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«건설업자» : LegalTerm .constructionWaste :=
  ⟨"건설업자", "제2조제11호", "\"건설업자\"란 건설공사를 하는 자를 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«설계등 용역업자» : LegalTerm .constructionWaste :=
  ⟨"설계등 용역업자", "제2조제12호", "\"설계등 용역업자\"란 「건축사법」 제2조제3호에 따른 설계 또는 「건설기술 진흥법」 제2조제3호에 따른 건설엔지니어링을 수행하는 자를 말한다."⟩

/-- 제2조제12호의2. 정의 선언. -/
def «정의».«분별해체» : LegalTerm .constructionWaste :=
  ⟨"분별해체", "제2조제12호의2", "\"분별해체\"란 구조물을 철거하기 전에 해당 구조물의 철거과정에서 발생하는 건설폐기물 중 재활용이 가능한 건설폐기물과 재활용이 어려운 건설폐기물이 서로 섞이지 아니하도록 대통령령으로 정하는 건설폐기물을 우선 제거하는 것을 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«분리배출» : LegalTerm .constructionWaste :=
  ⟨"분리배출", "제2조제13호", "\"분리배출\"이란 건설폐기물을 종류별, 처리방법별로 분리하여 배출하는 행위를 말한다."⟩

/-- 제2조제14호. 정의 선언. -/
def «정의».«재활용» : LegalTerm .constructionWaste :=
  ⟨"재활용", "제2조제14호", "\"재활용\"이란 건설폐기물을 처리하는 과정에서 생산된 순환골재 또는 순환골재 재활용제품 등을 대통령령으로 정하는 용도로 다시 사용하는 것을 말한다."⟩

/-- 제2조제15호. 정의 선언. -/
def «정의».«순환골재등 의무사용 건설공사» : LegalTerm .constructionWaste :=
  ⟨"순환골재등 의무사용 건설공사", "제2조제15호", "\"순환골재등 의무사용 건설공사\"란 순환골재 및 순환골재 재활용제품을 의무적으로 사용하여야 하는 건설공사로서 국가, 지방자치단체 또는 다음 각 목의 기관이 발주하는 건설공사 중 대통령령으로 정하는 일정 구조ㆍ규모ㆍ용도에 해당하는 건설공사를 말한다.\n가. 「공공기관의 운영에 관한 법률」 제4조에 따른 공공기관\n나. 「정부출연연구기관 등의 설립ㆍ운영 및 육성에 관한 법률」에 따른 정부출연연구기관\n다. 「과학기술분야 정부출연연구기관 등의 설립ㆍ운영 및 육성에 관한 법률」에 따른 과학기술분야 정부출연연구기관\n라. 특별법에 따른 공기업\n마. 「지방공기업법」에 따른 지방공기업\n바. 「사회기반시설에 대한 민간투자법」 제2조제7호에 따른 사업시행자\n사. 「산업입지 및 개발에 관한 법률」 제16조제1항제4호에 따른 법인 중 같은 항 제1호 또는 제2호에 해당하는 자의 출자비율의 합이 전체 출자의 100분의 20 이상인 법인. 다만, 국가, 지방자치단체, 가목, 라목 및 마목에 해당하는 자의 출자비율의 합을 초과하여 출자한 다른 출자자가 있는 법인은 제외한다."⟩

/-- 제2조제16호. 정의 선언. -/
def «정의».«건설폐기물 처리시설» : LegalTerm .constructionWaste :=
  ⟨"건설폐기물 처리시설", "제2조제16호", "\"건설폐기물 처리시설\"이란 건설폐기물을 중간처리하기 위한 시설로서 대통령령으로 정하는 시설을 말한다."⟩

/-- 제47조제1항. 설치 선언. -/
def «설치».«공제조합» : Institution .constructionWaste :=
  ⟨"공제조합", "제47조제1항", .optional, "건설폐기물 처리업자는 방치폐기물의 처리를 보증하고, 조합원 상호 간의 협력증진을 통하여 자율적인 경제활동을 도모하며 건설폐기물 처리업에 필요한 각종 보증과 자금 융자 등을 하기 위하여 공제조합을 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제34조제2항. 검사대상 사업자에 대한 계획 사전 통지와 긴급·목적 달성 불가 예외. -/
abbrev inspectionNotice (urgent purposeDefeated planSent : Prop) (daysBefore : Nat) : Prop :=
  ¬urgent ∧ ¬purposeDefeated → planSent ∧ daysBefore ≥ 3

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제10조제3항. 건설폐기물 정보관리체계 구축 및 이용 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation10p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제13조제3항. 건설폐기물의 처리기준 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조제1항. 건설폐기물 처리용역의 위탁ㆍ수탁 계약 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제17조제2항. 배출자의 신고 등 중 각 호의 결합(모두). -/
abbrev allItems17p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제17조제3항. 배출자의 신고 등 중 ‘10일 이내’. -/
abbrev bound17p3 (days : Nat) : Prop :=
  days ≤ 10

/-- 제19조제5항. 건설폐기물 인계ㆍ인수 내용 등의 전산처리 중 ‘15일 이내’. -/
abbrev bound19p5 (days : Nat) : Prop :=
  days ≤ 15

/-- 제22조제3항. 건설폐기물 처리업의 변경허가 등 중 ‘20일 이내’. -/
abbrev bound22p3 (days : Nat) : Prop :=
  days ≤ 20

/-- 제24조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem24 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제25조제1항. 허가취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p1 (item1 item2 item3 item4 item4s2 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5 ∨ item6

/-- 제25조제1항제3호. 허가취소 등 중 ‘2개월 이내’. -/
abbrev bound25p1i3 (months : Nat) : Prop :=
  months ≤ 2

/-- 제25조제1항제3호. 허가취소 등 중 ‘6개월 이내’. -/
abbrev bound25p1i3n2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제25조제1항제6호. 허가취소 등 중 ‘3회 이상’. -/
abbrev bound25p1i6 (times : Nat) : Prop :=
  times ≥ 3

/-- 제25조제2항. 허가취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p2 (item1 item2 item3 item4 item5 item6 item6s2 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 item17 item18 item19 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item6s2 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16 ∨ item17 ∨ item18 ∨ item19

/-- 제25조제2항. 허가취소 등 중 ‘6개월 이내’. -/
abbrev bound25p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제25조제2항제1호. 허가취소 등 중 ‘1년 이내’. -/
abbrev bound25p2i1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제25조제2항제1호. 허가취소 등 중 ‘1년 이상’. -/
abbrev bound25p2i1n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제25조제3항. 허가취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제25조제3항제3호. 허가취소 등 중 ‘1년 이내’. -/
abbrev bound25p3i3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제25조제3항제3호. 허가취소 등 중 ‘1년 이상’. -/
abbrev bound25p3i3n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제25조제3항제4호. 허가취소 등 중 ‘3회 이상’. -/
abbrev bound25p3i4 (times : Nat) : Prop :=
  times ≥ 3

/-- 제25조제4항. 허가취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제25조제4항. 허가취소 등 중 ‘6개월 이내’. -/
abbrev bound25p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제26조제1항. 과징금의 부과ㆍ징수 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제27조제5항. 건설폐기물 처리시설의 설치승인 및 신고 중 ‘20일 이내’. -/
abbrev bound27p5 (days : Nat) : Prop :=
  days ≤ 20

/-- 제28조제2항. 건설폐기물 처리시설의 설치완료 및 사용신고 중 ‘20일 이내’. -/
abbrev bound28p2 (days : Nat) : Prop :=
  days ≤ 20

/-- 제29조제3항. 건설폐기물 처리시설의 설치 및 관리 기준 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제32조. 장부의 비치, 기록 및 보존 중 각 호의 결합(어느 하나). -/
abbrev anyItem32 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제33조제2항. 휴업, 폐업 등의 신고 중 ‘20일 이내’. -/
abbrev bound33p2 (days : Nat) : Prop :=
  days ≤ 20

/-- 제36조의2. 품질인증의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem36s2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제37조제1항. 품질인증의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제37조제1항. 품질인증의 취소 등 중 ‘6개월 이내’. -/
abbrev bound37p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제38조제4항. 순환골재 및 순환골재 재활용제품의 사용 의무 중 ‘3개월 이내’. -/
abbrev bound38p4 (months : Nat) : Prop :=
  months ≤ 3

/-- 제42조제1항. 방치폐기물의 처리이행보증 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제42조제2항. 방치폐기물의 처리이행보증 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제43조제1항. 방치폐기물의 처리 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제43조제1항제2호. 방치폐기물의 처리 중 ‘90일 이상’. -/
abbrev bound43p1i2 (days : Nat) : Prop :=
  days ≥ 90

/-- 제45조제1항. 방치폐기물의 처리명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem45p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제46조제1항. 방치폐기물의 처리이행보증 주체에 대한 조치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제56조의3제1항. 위반사실 공표 중 각 호의 결합(어느 하나). -/
abbrev anyItem56s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제57조제2항. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem57p2 (item1 item1s2 item2 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2

/-- 제62조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem62 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제62조. 벌칙 중 ‘5년 이하’. -/
abbrev bound62 (years : Nat) : Prop :=
  years ≤ 5

/-- 제62조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount62 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제63조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem63 (item1 item2 item2s2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제63조. 벌칙 중 ‘3년 이하’. -/
abbrev bound63 (years : Nat) : Prop :=
  years ≤ 3

/-- 제63조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount63 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제64조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem64 (item2 item3 item4 : Prop) : Prop :=
  item2 ∨ item3 ∨ item4

/-- 제64조. 벌칙 중 ‘2년 이하’. -/
abbrev bound64 (years : Nat) : Prop :=
  years ≤ 2

/-- 제64조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount64 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제65조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare65 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제66조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem66p1 (item1 item2 item2s2 item3 item4 item5 item6 item6s2 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 item17 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item6s2 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16 ∨ item17

/-- 제66조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount66p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제66조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem66p2 (item1 item2 item6 item7 item8 item9 item11 item12 item14 item15 : Prop) : Prop :=
  item1 ∨ item2 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item11 ∨ item12 ∨ item14 ∨ item15

/-- 제66조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount66p2 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제66조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem66p3 (item1 item1s2 item1s3 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제66조제3항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount66p3 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.ConstructionWaste
