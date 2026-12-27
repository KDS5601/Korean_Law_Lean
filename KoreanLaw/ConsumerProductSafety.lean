import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 전기용품 및 생활용품 안전관리법 -/

namespace KoreanLaw.ConsumerProductSafety

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«전기용품» : LegalTerm .consumerProductSafety :=
  ⟨"전기용품", "제2조제1호", "\"전기용품\"이란 공업적으로 생산된 물품으로서 교류 전원 또는 직류 전원에 연결하여 사용되는 제품이나 그 부분품 또는 부속품을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«생활용품» : LegalTerm .consumerProductSafety :=
  ⟨"생활용품", "제2조제2호", "\"생활용품\"이란 공업적으로 생산된 물품으로서 별도의 가공(단순한 조립은 제외한다) 없이 소비자의 생활에 사용할 수 있는 제품이나 그 부분품 또는 부속품(전기용품은 제외한다)을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«제조» : LegalTerm .consumerProductSafety :=
  ⟨"제조", "제2조제3호", "\"제조\"란 전기용품이나 생활용품을 판매하거나 대여할 목적으로 생산ㆍ조립하거나 가공하는 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«제품안전관리» : LegalTerm .consumerProductSafety :=
  ⟨"제품안전관리", "제2조제4호", "\"제품안전관리\"란 제품의 취급 및 사용으로 인하여 발생하는 소비자의 생명ㆍ신체에 대한 위해(危害), 재산상 피해나 자연환경의 훼손을 방지하기 위하여 제품의 제조ㆍ수입ㆍ판매 등을 관리하는 활동을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«안전인증» : LegalTerm .consumerProductSafety :=
  ⟨"안전인증", "제2조제5호", "\"안전인증\"이란 제품시험 및 공장심사를 거쳐 제품의 안전성을 증명하는 것을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«안전확인» : LegalTerm .consumerProductSafety :=
  ⟨"안전확인", "제2조제6호", "\"안전확인\"이란 안전확인시험기관으로부터 안전확인시험을 받아 안전기준에 적합한 것임을 확인하는 것을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«공급자적합성확인» : LegalTerm .consumerProductSafety :=
  ⟨"공급자적합성확인", "제2조제7호", "\"공급자적합성확인\"이란 직접 제품시험을 실시하거나 제3자에게 제품시험을 의뢰하여 해당 제품의 안전기준에 적합한 것임을 스스로 확인하는 것을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«제품시험» : LegalTerm .consumerProductSafety :=
  ⟨"제품시험", "제2조제8호", "\"제품시험\"이란 제품 자체의 안전성을 확인하기 위하여 시험하는 것을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«공장심사» : LegalTerm .consumerProductSafety :=
  ⟨"공장심사", "제2조제9호", "\"공장심사\"란 제품의 제조에 필요한 제조설비ㆍ검사설비ㆍ기술능력 및 제조체제를 평가하는 것을 말한다."⟩

/-- 제2조제9호의2. 정의 선언. -/
def «정의».«안전성검사» : LegalTerm .consumerProductSafety :=
  ⟨"안전성검사", "제2조제9호의2", "\"안전성검사\"란 제34조의2제1항에 따라 산업통상부장관이 지정한 기관(이하 \"안전성검사기관\"이라 한다)의 검사를 거쳐 안전기준에 적합한 것임을 확인하는 것을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«안전인증대상제품» : LegalTerm .consumerProductSafety :=
  ⟨"안전인증대상제품", "제2조제10호", "\"안전인증대상제품\"이란 다음 각 목에 해당하는 전기용품 및 생활용품을 말한다.\n가. 안전인증대상전기용품: 구조 또는 사용 방법 등으로 인하여 화재ㆍ감전 등의 위해가 발생할 우려가 크다고 인정되는 전기용품으로서 안전인증을 통하여 그 위해를 방지할 수 있다고 인정되어 산업통상부령으로 정하는 것\n나. 안전인증대상생활용품: 구조ㆍ재질 또는 사용 방법 등으로 인하여 소비자의 생명ㆍ신체에 대한 위해, 재산상 피해나 자연환경의 훼손에 대한 우려가 크다고 인정되는 생활용품으로서 안전인증을 통하여 그 위해를 방지할 수 있다고 인정되어 산업통상부령으로 정하는 것"⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«안전확인대상제품» : LegalTerm .consumerProductSafety :=
  ⟨"안전확인대상제품", "제2조제11호", "\"안전확인대상제품\"이란 다음 각 목에 해당하는 전기용품 및 생활용품을 말한다.\n가. 안전확인대상전기용품: 구조 또는 사용 방법 등으로 인하여 화재ㆍ감전 등의 위해가 발생할 우려가 있는 전기용품으로서 산업통상부장관이 지정한 기관의 제품시험을 통하여 그 위해를 방지할 수 있다고 인정되어 산업통상부령으로 정하는 것\n나. 안전확인대상생활용품: 구조ㆍ재질 또는 사용 방법 등으로 인하여 소비자의 생명ㆍ신체에 대한 위해, 재산상 피해나 자연환경의 훼손에 대한 우려가 있는 생활용품으로서 산업통상부장관이 지정한 기관의 제품시험을 통하여 그 위해를 방지할 수 있다고 인정되어 산업통상부령으로 정하는 것"⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«공급자적합성확인대상제품» : LegalTerm .consumerProductSafety :=
  ⟨"공급자적합성확인대상제품", "제2조제12호", "\"공급자적합성확인대상제품\"이란 다음 각 목에 해당하는 전기용품 및 생활용품을 말한다.\n가. 공급자적합성확인대상전기용품: 구조 또는 사용 방법 등으로 인하여 화재ㆍ감전 등의 위해가 발생할 가능성이 있는 전기용품으로서 제조업자 또는 수입업자가 직접 또는 제3자에게 의뢰하여 실시하는 제품시험을 통하여 그 위해를 방지할 수 있다고 인정되어 산업통상부령으로 정하는 것\n나. 공급자적합성확인대상생활용품: 소비자가 취급ㆍ사용ㆍ운반 등을 하는 과정에서 사고가 발생하거나 위해를 입을 가능성이 있거나 소비자가 성분ㆍ성능ㆍ규격 등을 구별하기 곤란한 생활용품으로서 제조업자 또는 수입업자가 직접 또는 제3자에게 의뢰하여 실시하는 제품시험을 통하여 그 위해를 방지할 수 있다고 인정되어 산업통상부령으로 정하는 것"⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«안전기준준수대상생활용품» : LegalTerm .consumerProductSafety :=
  ⟨"안전기준준수대상생활용품", "제2조제13호", "\"안전기준준수대상생활용품\"이란 소비자가 취급ㆍ사용ㆍ운반 등을 하는 과정에서 사고 또는 위해가 발생할 가능성은 적으나 소비자가 성분ㆍ성능ㆍ규격 등을 구별하기 곤란한 생활용품으로서 제조업자 또는 수입업자가 안전기준을 준수함으로써 그 위해를 방지할 수 있다고 인정되어 산업통상부령으로 정하는 것을 말한다."⟩

/-- 제2조제14호. 정의 선언. -/
def «정의».«어린이보호포장» : LegalTerm .consumerProductSafety :=
  ⟨"어린이보호포장", "제2조제14호", "\"어린이보호포장\"이란 성인이 개봉하기는 어렵지 아니하지만 5세 미만의 어린이가 일정 시간 내에 내용물을 꺼내기 어렵게 설계ㆍ고안된 포장 및 용기를 말한다."⟩

/-- 제2조제15호. 정의 선언. -/
def «정의».«어린이보호포장대상생활용품» : LegalTerm .consumerProductSafety :=
  ⟨"어린이보호포장대상생활용품", "제2조제15호", "\"어린이보호포장대상생활용품\"이란 소비자가 마시거나 흡입하는 경우에 중독 등의 위해가 우려되는 생활용품 중 어린이보호포장의 대상이 되는 것으로 산업통상부령으로 정하는 것을 말한다."⟩

/-- 제2조제15호의2. 정의 선언. -/
def «정의».«안전성검사대상전기용품» : LegalTerm .consumerProductSafety :=
  ⟨"안전성검사대상전기용품", "제2조제15호의2", "\"안전성검사대상전기용품\"이란 구조 또는 사용 방법 등으로 인하여 화재ㆍ감전 등의 위해가 발생할 우려가 있는 재사용전기용품(사용된 전기용품을 재사용 목적으로 제조한 것을 말한다)으로서 안전성검사기관의 안전성검사를 통하여 그 위해를 방지할 수 있다고 인정되어 산업통상부령으로 정하는 것을 말한다."⟩

/-- 제2조제16호. 정의 선언. -/
def «정의».«구매대행» : LegalTerm .consumerProductSafety :=
  ⟨"구매대행", "제2조제16호", "\"구매대행\"이란 개인 사용목적으로 소비자의 요청에 따라 해외에서 판매되는 제품에 대하여 주문, 대금지급 등의 절차를 대행하여 해당 제품을 해외 판매자가 국내 소비자에게 직접 발송하도록 하는 방식의 용역을 제공하는 것을 말한다."⟩

/-- 제2조제17호. 정의 선언. -/
def «정의».«병행수입» : LegalTerm .consumerProductSafety :=
  ⟨"병행수입", "제2조제17호", "\"병행수입\"이란 해외상표권자에 의해 생산ㆍ유통되는 제품(상표가 외국에서 적법하게 사용할 수 있는 권리가 있는 자에 의하여 부착ㆍ배포된 상품에 한정한다)을 국내 전용사용권자가 아닌 제3자가 판매를 목적으로 수입하는 것을 말한다."⟩

/-- 제3조제1항. 설치 선언. -/
def «설치».«제품안전심의위원회» : Institution .consumerProductSafety :=
  ⟨"제품안전심의위원회", "제3조제1항", .required, "전기용품 및 생활용품의 안전관리에 관한 다음 각 호의 사항을 심의하기 위하여 산업통상부에 제품안전심의위원회(이하 \"위원회\"라 한다)를 둔다.\n1. 안전인증대상제품, 안전확인대상제품, 공급자적합성확인대상제품, 안전기준준수대상생활용품, 어린이보호포장대상생활용품 및 안전성검사대상전기용품(이하 \"안전관리대상제품\"이라 한다)의 지정 및 변경에 대한 사항\n2. 안전관리대상제품의 시험을 위한 안전기준의 제정ㆍ개정 등에 관한 사항\n3. 이 법에 위반된 안전관리대상제품의 처분ㆍ조치 등과 관련하여 산업통상부장관이 심의를 요청하는 사항\n4. 전기용품 및 생활용품의 안전성조사에 관한 사항\n5. 전기용품 및 생활용품으로 인한 사고에 대한 종합 대응방안에 관한 사항\n6. 다른 법령에서 위원회의 심의를 거치도록 규정하고 있는 사항\n7. 그 밖에 제품안전관리 관련 중요 정책사항으로서 산업통상부장관이 회의에 부치는 사항"⟩

/-- 제3조제4항. 설치 선언. -/
def «설치».«전문위원회» : Institution .consumerProductSafety :=
  ⟨"전문위원회", "제3조제4항", .optional, "위원회는 제품시험 안전기준의 제정ㆍ개정 등에 관한 전문적인 사항을 검토하기 위하여 안전관리대상제품 분야별로 전문위원회를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제12조제2항. 취소된 안전인증기관의 재지정 금지 기간. -/
abbrev designationBar (revokedUnderFirstParagraph withinOneYear : Prop) : Prop :=
  revokedUnderFirstParagraph ∧ withinOneYear

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제14호. ‘어린이보호포장’의 정의 중 ‘5세 미만’. -/
abbrev bound2i14 (age : Nat) : Prop :=
  age < 5

/-- 제3조제2항. 제품안전심의위원회 중 ‘25명 이내’. -/
abbrev bound3p2 (people : Nat) : Prop :=
  people ≤ 25

/-- 제6조. 안전인증의 면제 중 각 호의 결합(어느 하나). -/
abbrev anyItem6 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제9조제3항. 안전인증의 표시 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제11조제1항. 안전인증의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제11조제1항. 안전인증의 취소 등 중 ‘6개월 이내’. -/
abbrev bound11p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제11조제3항. 안전인증의 취소 등 중 ‘1년 이내’. -/
abbrev bound11p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제12조제1항. 안전인증기관의 지정 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제12조제1항. 안전인증기관의 지정 취소 등 중 ‘1년 이내’. -/
abbrev bound12p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제12조제2항. 안전인증기관의 지정 취소 등 중 ‘1년 이내’. -/
abbrev bound12p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제13조제1항. 안전인증 업무정지 처분을 갈음하여 부과하는 과징금 중 ‘3억원 이하’(원 단위). -/
abbrev amount13p1 (won : Nat) : Prop :=
  won ≤ 300000000

/-- 제16조. 안전확인신고의 면제 중 각 호의 결합(어느 하나). -/
abbrev anyItem16 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제18조제3항. 안전확인대상제품의 표시 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제20조제1항. 안전확인신고의 효력상실 처분 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제20조제1항. 안전확인신고의 효력상실 처분 등 중 ‘6개월 이내’. -/
abbrev bound20p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제20조제3항. 안전확인신고의 효력상실 처분 등 중 ‘1년 이내’. -/
abbrev bound20p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제21조제1항. 안전확인시험기관의 지정 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제21조제1항. 안전확인시험기관의 지정 취소 등 중 ‘1년 이내’. -/
abbrev bound21p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제21조제2항. 안전확인시험기관의 지정 취소 등 중 ‘1년 이내’. -/
abbrev bound21p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제22조제1항. 안전확인시험 업무정지 처분을 갈음하여 부과하는 과징금 중 ‘3억원 이하’(원 단위). -/
abbrev amount22p1 (won : Nat) : Prop :=
  won ≤ 300000000

/-- 제24조. 공급자적합성확인 등의 면제 중 각 호의 결합(어느 하나). -/
abbrev anyItem24 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제25조제3항. 공급자적합성확인대상제품의 표시 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제27조제1항. 공급자적합성확인표시등의 사용금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제27조제1항. 공급자적합성확인표시등의 사용금지 등 중 ‘6개월 이내’. -/
abbrev bound27p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제29조제2항. 안전기준준수대상생활용품의 표시 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조제1항. 안전기준준수대상생활용품 표시의 개선명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조제1항. 안전기준준수대상생활용품 표시의 개선명령 중 ‘6개월 이내’. -/
abbrev bound31p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제34조의4제3항. 안전성검사대상전기용품의 안전성검사표시 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem34s4p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제34조의6제1항. 안전성검사기관의 지정 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem34s6p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제34조의6제1항. 안전성검사기관의 지정 취소 등 중 ‘1년 이내’. -/
abbrev bound34s6p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제34조의6제2항. 안전성검사기관의 지정 취소 등 중 ‘1년 이내’. -/
abbrev bound34s6p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제34조의7제1항. 안전성검사기관의 업무정지 처분을 갈음하여 부과하는 과징금 중 ‘3억원 이하’(원 단위). -/
abbrev amount34s7p1 (won : Nat) : Prop :=
  won ≤ 300000000

/-- 제35조. 구매대행의 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem35 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제40조제1항. 안전관리대상제품의 개선ㆍ파기ㆍ수거 또는 판매중지 명령 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제40조제2항. 안전관리대상제품의 개선ㆍ파기ㆍ수거 또는 판매중지 명령 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제40조제3항. 안전관리대상제품의 개선ㆍ파기ㆍ수거 또는 판매중지 명령 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p3 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제40조제4항. 안전관리대상제품의 개선ㆍ파기ㆍ수거 또는 판매중지 명령 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제40조제5항. 안전관리대상제품의 개선ㆍ파기ㆍ수거 또는 판매중지 명령 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p5 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제40조제6항. 안전관리대상제품의 개선ㆍ파기ㆍ수거 또는 판매중지 명령 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p6 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제43조제1항. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16

/-- 제43조제2항. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제44조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem44 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제48조. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem48 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제49조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound49p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제49조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount49p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제49조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제49조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound49p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제49조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount49p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제49조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p3 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제49조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound49p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제49조제3항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount49p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제50조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare50 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제51조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem51p1 (item1 item2 item3 item4 item4s2 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제51조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount51p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제51조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount51p2 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.ConsumerProductSafety
