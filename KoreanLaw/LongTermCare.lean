import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 노인장기요양보험법 -/

namespace KoreanLaw.LongTermCare

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«노인등» : LegalTerm .longTermCare :=
  ⟨"노인등", "제2조제1호", "\"노인등\"이란 65세 이상의 노인 또는 65세 미만의 자로서 치매ㆍ뇌혈관성질환 등 대통령령으로 정하는 노인성 질병을 가진 자를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«장기요양급여» : LegalTerm .longTermCare :=
  ⟨"장기요양급여", "제2조제2호", "\"장기요양급여\"란 제15조제2항에 따라 6개월 이상 동안 혼자서 일상생활을 수행하기 어렵다고 인정되는 자에게 신체활동ㆍ가사활동의 지원 또는 간병 등의 서비스나 이에 갈음하여 지급하는 현금 등을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«장기요양사업» : LegalTerm .longTermCare :=
  ⟨"장기요양사업", "제2조제3호", "\"장기요양사업\"이란 장기요양보험료, 국가 및 지방자치단체의 부담금 등을 재원으로 하여 노인등에게 장기요양급여를 제공하는 사업을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«장기요양기관» : LegalTerm .longTermCare :=
  ⟨"장기요양기관", "제2조제4호", "\"장기요양기관\"이란 제31조에 따른 지정을 받은 기관으로서 장기요양급여를 제공하는 기관을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«장기요양요원» : LegalTerm .longTermCare :=
  ⟨"장기요양요원", "제2조제5호", "\"장기요양요원\"이란 장기요양기관에 소속되어 노인등의 신체활동 또는 가사활동 지원 등의 업무를 수행하는 자를 말한다."⟩

/-- 제37조의3제3항. 설치 선언. -/
def «설치».«공표심의위원회» : Institution .longTermCare :=
  ⟨"공표심의위원회", "제37조의3제3항", .optional, "보건복지부장관 또는 특별자치시장ㆍ특별자치도지사ㆍ시장ㆍ군수ㆍ구청장은 제1항 및 제2항에 따른 공표 여부 등을 심의하기 위하여 공표심의위원회를 설치ㆍ운영할 수 있다."⟩

/-- 제45조. 설치 선언. -/
def «설치».«장기요양위원회» : Institution .longTermCare :=
  ⟨"장기요양위원회", "제45조", .required, "다음 각 호의 사항을 심의하기 위하여 보건복지부장관 소속으로 장기요양위원회를 둔다.\n1. 제9조제2항에 따른 장기요양보험료율\n2. 제24조부터 제26조까지의 규정에 따른 가족요양비, 특례요양비 및 요양병원간병비의 지급기준\n3. 제39조에 따른 재가 및 시설 급여비용\n4. 그 밖에 대통령령으로 정하는 주요 사항"⟩

/-- 제47조제2항. 설치 선언. -/
def «설치».«실무위원회» : Institution .longTermCare :=
  ⟨"실무위원회", "제47조제2항", .optional, "장기요양위원회의 효율적 운영을 위하여 분야별로 실무위원회를 둘 수 있다."⟩

/-- 제47조의2제1항. 설치 선언. -/
def «설치».«장기요양요원지원센터» : Institution .longTermCare :=
  ⟨"장기요양요원지원센터", "제47조의2제1항", .optional, "국가와 지방자치단체는 장기요양요원의 권리를 보호하기 위하여 장기요양요원지원센터를 설치ㆍ운영할 수 있다."⟩

/-- 제52조제1항. 설치 선언. -/
def «설치».«장기요양등급판정위원회» : Institution .longTermCare :=
  ⟨"장기요양등급판정위원회", "제52조제1항", .required, "장기요양인정 및 장기요양등급 판정 등을 심의하기 위하여 공단에 장기요양등급판정위원회를 둔다."⟩

/-- 제52조제2항. 설치 선언. -/
def «설치».«등급판정위원회» : Institution .longTermCare :=
  ⟨"등급판정위원회", "제52조제2항", .qualified, "등급판정위원회는 특별자치시ㆍ특별자치도ㆍ시ㆍ군ㆍ구 단위로 설치한다. 다만, 인구 수 등을 고려하여 하나의 특별자치시ㆍ특별자치도ㆍ시ㆍ군ㆍ구에 2 이상의 등급판정위원회를 설치하거나 2 이상의 특별자치시ㆍ특별자치도ㆍ시ㆍ군ㆍ구를 통합하여 하나의 등급판정위원회를 설치할 수 있다."⟩

/-- 제53조의2제1항. 설치 선언. -/
def «설치».«장기요양급여심사위원회» : Institution .longTermCare :=
  ⟨"장기요양급여심사위원회", "제53조의2제1항", .required, "다음 각 호의 사항을 심의하기 위하여 공단에 장기요양급여심사위원회(이하 \"급여심사위원회\"라 한다)를 둔다.\n1. 장기요양급여 제공 기준의 세부사항 설정 및 보완에 관한 사항\n2. 장기요양급여비용 및 산정방법의 세부사항 설정 및 보완에 관한 사항\n3. 장기요양급여비용 심사기준 개발 및 심사조정에 관한 사항\n4. 그 밖에 공단 이사장이 필요하다고 인정한 사항"⟩

/-- 제55조제3항. 설치 선언. -/
def «설치».«장기요양심사위원회» : Institution .longTermCare :=
  ⟨"장기요양심사위원회", "제55조제3항", .required, "제1항에 따른 심사청구 사항을 심사하기 위하여 공단에 장기요양심사위원회(이하 \"심사위원회\"라 한다)를 둔다."⟩

/-- 제56조제2항. 설치 선언. -/
def «설치».«재심사위원회» : Institution .longTermCare :=
  ⟨"재심사위원회", "제56조제2항", .required, "재심사위원회는 보건복지부장관 소속으로 두고, 위원장 1인을 포함한 20인 이내의 위원으로 구성한다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제1호. ‘노인등’의 정의 중 ‘65세 이상’. -/
abbrev bound2i1 (age : Nat) : Prop :=
  age ≥ 65

/-- 제2조제1호. ‘노인등’의 정의 중 ‘65세 미만’. -/
abbrev bound2i1n2 (age : Nat) : Prop :=
  age < 65

/-- 제2조제2호. ‘장기요양급여’의 정의 중 ‘6개월 이상’. -/
abbrev bound2i2 (months : Nat) : Prop :=
  months ≥ 6

/-- 제6조의2제1항. 실태조사 중 ‘3년마다’. -/
abbrev cycle6s2p1 (years : Nat) : Prop :=
  years = 3

/-- 제12조. 장기요양인정의 신청자격 중 각 호의 결합(어느 하나). -/
abbrev anyItem12 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조제2항. 장기요양인정 신청의 조사 중 ‘2명 이상’. -/
abbrev bound14p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제15조제2항. 등급판정 등 중 ‘6개월 이상’. -/
abbrev bound15p2 (months : Nat) : Prop :=
  months ≥ 6

/-- 제15조제4항. 등급판정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조제1항. 장기요양등급판정기간 중 ‘30일 이내’. -/
abbrev bound16p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제16조제1항. 장기요양등급판정기간 중 ‘30일 이내’. -/
abbrev bound16p1n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제19조제1항. 장기요양인정의 유효기간 중 ‘1년이상’. -/
abbrev bound19p1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제22조제2항. 장기요양인정 신청 등에 대한 대리 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제24조제1항. 가족요양비 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제32조의2. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem32s2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제33조의2제3항. 폐쇄회로 텔레비전의 설치 등 중 ‘60일 이상’. -/
abbrev bound33s2p3 (days : Nat) : Prop :=
  days ≥ 60

/-- 제33조의3제1항. 영상정보의 열람금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem33s3p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제33조의3제2항. 영상정보의 열람금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem33s3p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제33조의3제4항. 영상정보의 열람금지 등 중 ‘1회 이상’. -/
abbrev bound33s3p4 (times : Nat) : Prop :=
  times ≥ 1

/-- 제33조의3제4항. 영상정보의 열람금지 등 중 ‘매년’의 주기. -/
abbrev annual33s3p4 (years : Nat) : Prop :=
  years = 1

/-- 제35조의3제4항. 인권교육 중 각 호의 결합(어느 하나). -/
abbrev anyItem35s3p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제35조의3제4항. 인권교육 중 ‘6개월 이내’. -/
abbrev bound35s3p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제35조의4제1항. 장기요양요원의 보호 중 각 호의 결합(어느 하나). -/
abbrev anyItem35s4p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제36조의2. 시정명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem36s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제36조의2. 시정명령 중 ‘6개월 이내’. -/
abbrev bound36s2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제37조제1항. 장기요양기관 지정의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p1 (item1 item1s2 item2 item2s2 item3 item3s2 item3s3 item3s4 item3s5 item3s6 item3s7 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item2s2 ∨ item3 ∨ item3s2 ∨ item3s3 ∨ item3s4 ∨ item3s5 ∨ item3s6 ∨ item3s7 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제37조제1항제2호의2. 장기요양기관 지정의 취소 등 중 ‘3개월 이내’. -/
abbrev bound37p1i2s2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제37조제1항제3호의5. 장기요양기관 지정의 취소 등 중 ‘1년 이상’. -/
abbrev bound37p1i3s5 (years : Nat) : Prop :=
  years ≥ 1

/-- 제37조제8항. 장기요양기관 지정의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p8 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제37조의2제1항. 과징금의 부과 등 중 ‘2억원 이하’(원 단위). -/
abbrev amount37s2p1 (won : Nat) : Prop :=
  won ≤ 200000000

/-- 제37조의2제2항. 과징금의 부과 등 중 ‘5배 이하’. -/
abbrev bound37s2p2 (multiple : Nat) : Prop :=
  multiple ≤ 5

/-- 제37조의3제1항. 위반사실 등의 공표 중 각 호의 결합(어느 하나). -/
abbrev anyItem37s3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제37조의3제1항제1호. 위반사실 등의 공표 중 ‘1천만원 이상’(원 단위). -/
abbrev amount37s3p1i1 (won : Nat) : Prop :=
  won ≥ 10000000

/-- 제37조의3제1항제2호. 위반사실 등의 공표 중 ‘100분의 10 이상’. -/
abbrev ratio37s3p1i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제37조의4제1항. 행정제재처분 효과의 승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem37s4p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제37조의4제2항. 행정제재처분 효과의 승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem37s4p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제37조의4제2항제3호. 행정제재처분 효과의 승계 중 ‘3년 이내’. -/
abbrev bound37s4p2i3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제39조제1항. 장기요양급여비용 등의 산정 중 ‘매년’의 주기. -/
abbrev annual39p1 (years : Nat) : Prop :=
  years = 1

/-- 제40조제4항. 본인부담금 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제43조제1항. 부당이득의 징수 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p1 (item1 item2 item3 item4 item4s2 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5

/-- 제46조제1항. 장기요양위원회의 구성 중 ‘16인 이상 22인 이하’. -/
abbrev bound46p1 (people : Nat) : Prop :=
  people ≥ 16 ∧ people ≤ 22

/-- 제52조제4항. 등급판정위원회의 설치 중 ‘1인 이상’. -/
abbrev bound52p4 (people : Nat) : Prop :=
  people ≥ 1

/-- 제53조의2제2항. 장기요양급여심사위원회의 설치 중 ‘10명 이하’. -/
abbrev bound53s2p2 (people : Nat) : Prop :=
  people ≤ 10

/-- 제55조제2항. 심사청구 중 ‘90일 이내’. -/
abbrev bound55p2 (days : Nat) : Prop :=
  days ≤ 90

/-- 제55조제4항. 심사청구 중 ‘50명 이내’. -/
abbrev bound55p4 (people : Nat) : Prop :=
  people ≤ 50

/-- 제56조제1항. 재심사청구 중 ‘90일 이내’. -/
abbrev bound56p1 (days : Nat) : Prop :=
  days ≤ 90

/-- 제56조제2항. 재심사청구 중 ‘20인 이내’. -/
abbrev bound56p2 (people : Nat) : Prop :=
  people ≤ 20

/-- 제58조제1항. 국가의 부담 중 ‘매년’의 주기. -/
abbrev annual58p1 (years : Nat) : Prop :=
  years = 1

/-- 제60조제1항. 자료의 제출 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem60p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제61조제1항. 보고 및 검사 중 각 호의 결합(어느 하나). -/
abbrev anyItem61p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제61조제2항. 보고 및 검사 중 각 호의 결합(어느 하나). -/
abbrev anyItem61p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제63조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem63 (item1 item3 item4 : Prop) : Prop :=
  item1 ∨ item3 ∨ item4

/-- 제67조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem67p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제67조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound67p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제67조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount67p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제67조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem67p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제67조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound67p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제67조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount67p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제67조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem67p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제67조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound67p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제67조제3항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount67p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제67조제4항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount67p4 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제68조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare68 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제69조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem69p1 (item2 item2s2 item2s3 item3 item3s2 item3s3 item4 item4s2 item6 item7 item8 item9 : Prop) : Prop :=
  item2 ∨ item2s2 ∨ item2s3 ∨ item3 ∨ item3s2 ∨ item3s3 ∨ item4 ∨ item4s2 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제69조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount69p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제69조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem69p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제69조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount69p2 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.LongTermCare
