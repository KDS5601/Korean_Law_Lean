import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 식물신품종 보호법 -/

namespace KoreanLaw.PlantVarieties

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«종자» : LegalTerm .plantVarieties :=
  ⟨"종자", "제2조제1호", "“종자”란 「종자산업법」 제2조제1호에 따른 종자 및 「수산종자산업육성법」 제2조제3호에 따른 수산식물종자를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«품종» : LegalTerm .plantVarieties :=
  ⟨"품종", "제2조제2호", "“품종”이란 식물학에서 통용되는 최저분류 단위의 식물군으로서 제16조에 따른 품종보호 요건을 갖추었는지와 관계없이 유전적으로 나타나는 특성 중 한 가지 이상의 특성이 다른 식물군과 구별되고 변함없이 증식될 수 있는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«육성자» : LegalTerm .plantVarieties :=
  ⟨"육성자", "제2조제3호", "“육성자”란 품종을 육성한 자나 이를 발견하여 개발한 자를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«품종보호권» : LegalTerm .plantVarieties :=
  ⟨"품종보호권", "제2조제4호", "“품종보호권”이란 이 법에 따라 품종보호를 받을 수 있는 권리를 가진 자에게 주는 권리를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«품종보호권자» : LegalTerm .plantVarieties :=
  ⟨"품종보호권자", "제2조제5호", "“품종보호권자”란 품종보호권을 가진 자를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«보호품종» : LegalTerm .plantVarieties :=
  ⟨"보호품종", "제2조제6호", "“보호품종”이란 이 법에 따른 품종보호 요건을 갖추어 품종보호권이 주어진 품종을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«실시» : LegalTerm .plantVarieties :=
  ⟨"실시", "제2조제7호", "“실시”란 보호품종의 종자를 증식ㆍ생산ㆍ조제(調製)ㆍ양도ㆍ대여ㆍ수출 또는 수입하거나 양도 또는 대여의 청약(양도 또는 대여를 위한 전시를 포함한다. 이하 같다)을 하는 행위를 말한다."⟩

/-- 제90조제1항. 설치 선언. -/
def «설치».«품종보호심판위원회» : Institution .plantVarieties :=
  ⟨"품종보호심판위원회", "제90조제1항", .required, "품종보호에 관한 심판과 재심을 관장하기 위하여 농림축산식품부에 품종보호심판위원회(이하 “심판위원회”라 한다)를 둔다."⟩

/-- 제118조제1항. 설치 선언. -/
def «설치».«수산종자위원회» : Institution .plantVarieties :=
  ⟨"수산종자위원회", "제118조제1항", .required, "다음 각 호의 사항을 수행하기 위하여 농림축산식품부 또는 해양수산부에 농림종자위원회 또는 수산종자위원회(이하 “종자위원회”라 한다)를 둔다.\n1. 품종보호권의 보호에 관한 농림축산식품부장관 또는 해양수산부장관의 자문에 대한 조언\n2. 제67조에 따른 통상실시권 설정에 관한 재정의 심의\n3. 품종보호권 침해분쟁의 조정"⟩

/-- 제118조제1항. 설치 선언. -/
def «설치».«농림종자위원회» : Institution .plantVarieties :=
  ⟨"농림종자위원회", "제118조제1항", .required, "다음 각 호의 사항을 수행하기 위하여 농림축산식품부 또는 해양수산부에 농림종자위원회 또는 수산종자위원회(이하 “종자위원회”라 한다)를 둔다.\n1. 품종보호권의 보호에 관한 농림축산식품부장관 또는 해양수산부장관의 자문에 대한 조언\n2. 제67조에 따른 통상실시권 설정에 관한 재정의 심의\n3. 품종보호권 침해분쟁의 조정"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제135조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제131조제1항 또는 제133조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조. 대리권의 범위 중 각 호의 결합(어느 하나). -/
abbrev anyItem5 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제7조제1항. 복수당사자의 대표 중 ‘2인 이상’. -/
abbrev bound7p1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제9조. 절차의 보정 중 각 호의 결합(어느 하나). -/
abbrev anyItem9 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조제2항. 절차의 무효 중 ‘14일 이내’. -/
abbrev bound10p2 (days : Nat) : Prop :=
  days ≤ 14

/-- 제10조제2항. 절차의 무효 중 ‘1년 이내’. -/
abbrev bound10p2n2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제17조제1항. 신규성 중 ‘1년 이상’. -/
abbrev bound17p1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제17조제2항. 신규성 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제18조제2항. 구별성 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제21조제2항. 품종보호를 받을 수 있는 권리를 가진 자 중 ‘2인 이상’. -/
abbrev bound21p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제22조. 외국인의 권리능력 중 각 호의 결합(어느 하나). -/
abbrev anyItem22 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제31조제2항. 우선권의 주장 중 ‘1년 이내’. -/
abbrev bound31p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제31조제4항. 우선권의 주장 중 ‘90일 이내’. -/
abbrev bound31p4 (days : Nat) : Prop :=
  days ≤ 90

/-- 제33조제1항제3호. 출원의 보정 중 ‘30일 이내’. -/
abbrev bound33p1i3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제34조. 출원의 요지 변경 제외 중 각 호의 결합(어느 하나). -/
abbrev anyItem34 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제38조제2항. 임시보호의 권리 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제42조제1항. 거절결정 및 거절이유의 통지 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제46조제2항. 품종보호료 중 ‘매년’의 주기. -/
abbrev annual46p2 (years : Nat) : Prop :=
  years = 1

/-- 제47조제1항. 납부기간이 지난 후의 품종보호료 납부 중 ‘6개월 이내’. -/
abbrev bound47p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제47조제2항. 납부기간이 지난 후의 품종보호료 납부 중 ‘2배 이내’. -/
abbrev bound47p2 (multiple : Nat) : Prop :=
  multiple ≤ 2

/-- 제48조제2항. 품종보호료의 보전 중 ‘1개월 이내’. -/
abbrev bound48p2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제48조제3항. 품종보호료의 보전 중 각 호의 결합(어느 하나). -/
abbrev anyItem48p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제48조제3항. 품종보호료의 보전 중 ‘2배 이내’. -/
abbrev bound48p3 (multiple : Nat) : Prop :=
  multiple ≤ 2

/-- 제49조제1항. 품종보호료의 추가납부 또는 보전에 의한 품종보호 출원과 품종보호권의 회복 등 중 ‘14일 이내’. -/
abbrev bound49p1 (days : Nat) : Prop :=
  days ≤ 14

/-- 제49조제3항. 품종보호료의 추가납부 또는 보전에 의한 품종보호 출원과 품종보호권의 회복 등 중 ‘3개월 이내’. -/
abbrev bound49p3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제49조제4항. 품종보호료의 추가납부 또는 보전에 의한 품종보호 출원과 품종보호권의 회복 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제50조. 품종보호료의 면제 중 각 호의 결합(어느 하나). -/
abbrev anyItem50 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제52조제3항. 품종보호 원부 중 각 호의 결합(어느 하나). -/
abbrev anyItem52p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제54조제2항. 품종보호권의 설정등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem54p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제56조제3항. 품종보호권의 효력 중 각 호의 결합(어느 하나). -/
abbrev anyItem56p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제57조제1항. 품종보호권의 효력이 미치지 아니하는 범위 중 각 호의 결합(어느 하나). -/
abbrev anyItem57p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제58조. 품종보호권의 효력 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem58 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제61조제3항. 전용실시권 중 각 호의 결합(어느 하나). -/
abbrev anyItem61p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제62조제2항. 품종보호권과 전용실시권 등록의 효력 중 ‘30일 이내’. -/
abbrev bound62p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제65조제1항. 무효심판청구 등록 전의 실시에 의한 통상실시권 중 각 호의 결합(어느 하나). -/
abbrev anyItem65p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제67조제1항. 통상실시권 설정의 재정 중 각 호의 결합(어느 하나). -/
abbrev anyItem67p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제67조제1항제1호. 통상실시권 설정의 재정 중 ‘3년 이상’. -/
abbrev bound67p1i1 (years : Nat) : Prop :=
  years ≥ 3

/-- 제67조제1항제2호. 통상실시권 설정의 재정 중 ‘3년 이상’. -/
abbrev bound67p1i2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제71조. 대가의 공탁 중 각 호의 결합(어느 하나). -/
abbrev anyItem71 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제72조제2항. 재정의 실효 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem72p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제79조제1항. 품종보호권의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem79p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제84조. 침해로 보는 행위 중 각 호의 결합(어느 하나). -/
abbrev anyItem84 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제89조. 거짓표시의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem89 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제90조제2항. 품종보호심판위원회 중 ‘8명 이내’. -/
abbrev bound90p2 (people : Nat) : Prop :=
  people ≤ 8

/-- 제91조. 거절결정 또는 취소결정에 대한 심판 중 ‘30일 이내’. -/
abbrev bound91 (days : Nat) : Prop :=
  days ≤ 30

/-- 제92조제1항. 품종보호의 무효심판 중 각 호의 결합(어느 하나). -/
abbrev anyItem92p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제95조제3항. 심판위원의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem95p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제101조. 재심에 의하여 회복된 품종보호권의 효력 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem101 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제103조제3항. 심결 등에 대한 소 중 ‘30일 이내’. -/
abbrev bound103p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제104조제2항. 대가에 대한 불복의 소 중 ‘30일 이내’. -/
abbrev bound104p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제107조. 품종명칭 등록의 요건 중 각 호의 결합(어느 하나). -/
abbrev anyItem107 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제109조제4항. 품종명칭의 등록절차 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem109p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제109조제5항. 품종명칭의 등록절차 등 중 ‘30일 이내’. -/
abbrev bound109p5 (days : Nat) : Prop :=
  days ≤ 30

/-- 제109조제7항. 품종명칭의 등록절차 등 중 ‘30일 이내’. -/
abbrev bound109p7 (days : Nat) : Prop :=
  days ≤ 30

/-- 제111조. 품종명칭등록 이의신청 이유 등의 보정 중 ‘30일 이내’. -/
abbrev bound111 (days : Nat) : Prop :=
  days ≤ 30

/-- 제117조제1항. 품종명칭의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem117p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제117조제2항. 품종명칭의 취소 중 ‘30일 이내’. -/
abbrev bound117p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제118조제2항. 종자위원회 중 ‘10명 이상 15명 이하’. -/
abbrev bound118p2 (people : Nat) : Prop :=
  people ≥ 10 ∧ people ≤ 15

/-- 제118조제3항. 종자위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem118p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제119조제4항. 분쟁의 조정 중 ‘1년 이내’. -/
abbrev bound119p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제120조제1항. 위원의 제척 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem120p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제121조제2항. 자료 요청 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation121p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제123조제4항. 직권조정결정 중 ‘14일 이내’. -/
abbrev bound123p4 (days : Nat) : Prop :=
  days ≤ 14

/-- 제125조제1항. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem125p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제126조제5항. 수수료의 면제 및 반환 중 ‘3년 이내’. -/
abbrev bound126p5 (years : Nat) : Prop :=
  years ≤ 3

/-- 제128조제3항. 서류의 보관 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem128p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제131조제1항. 침해죄 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem131p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제131조제1항. 침해죄 등 중 ‘7년 이하’. -/
abbrev bound131p1 (years : Nat) : Prop :=
  years ≤ 7

/-- 제131조제1항. 침해죄 등 중 ‘1억원 이하’(원 단위). -/
abbrev amount131p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제132조제1항. 위증죄 중 ‘5년 이하’. -/
abbrev bound132p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제132조제1항. 위증죄 중 ‘5천만원 이하’(원 단위). -/
abbrev amount132p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제133조. 거짓표시의 죄 중 ‘3년 이하’. -/
abbrev bound133 (years : Nat) : Prop :=
  years ≤ 3

/-- 제133조. 거짓표시의 죄 중 ‘3천만원 이하’(원 단위). -/
abbrev amount133 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제134조. 비밀누설죄 등 중 ‘5년 이하’. -/
abbrev bound134 (years : Nat) : Prop :=
  years ≤ 5

/-- 제134조. 비밀누설죄 등 중 ‘5천만원 이하’(원 단위). -/
abbrev amount134 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제135조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare135 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제137조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem137p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제137조제1항. 과태료 중 ‘50만원 이하’(원 단위). -/
abbrev amount137p1 (won : Nat) : Prop :=
  won ≤ 500000

end KoreanLaw.PlantVarieties
