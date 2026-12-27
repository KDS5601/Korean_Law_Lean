import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 적합성평가 관리 등에 관한 법률 -/

namespace KoreanLaw.Conformity

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항제1호. 정의 선언. -/
def «정의».«적합성평가» : LegalTerm .conformity :=
  ⟨"적합성평가", "제2조제1항제1호", "“적합성평가”란 「국가표준기본법」 제3조제19호에 따른 적합성평가로 제품, 서비스, 공정 등이 국가표준, 국제표준 등을 충족하는지를 평가하는 교정, 인증, 시험, 검사 등을 말한다."⟩

/-- 제2조제1항제2호. 정의 선언. -/
def «정의».«적합성평가기관» : LegalTerm .conformity :=
  ⟨"적합성평가기관", "제2조제1항제2호", "“적합성평가기관”이란 제10호 각 목의 어느 하나에 해당하는 성적서를 발급하는 교정기관ㆍ인증기관ㆍ시험기관 및 검사기관을 말한다."⟩

/-- 제2조제1항제3호. 정의 선언. -/
def «정의».«교정기관» : LegalTerm .conformity :=
  ⟨"교정기관", "제2조제1항제3호", "“교정기관”이란 「국가표준기본법」 제3조제16호에 따른 교정 업무를 수행하는 기관을 말한다."⟩

/-- 제2조제1항제4호. 정의 선언. -/
def «정의».«인증기관» : LegalTerm .conformity :=
  ⟨"인증기관", "제2조제1항제4호", "“인증기관”이란 제품, 서비스, 공정 또는 체제 등에 대하여 규정된 요구사항이 충족되었다는 것을 입증하는 기관을 말한다."⟩

/-- 제2조제1항제5호. 정의 선언. -/
def «정의».«시험기관» : LegalTerm .conformity :=
  ⟨"시험기관", "제2조제1항제5호", "“시험기관”이란 제품, 서비스 또는 공정 등에 대하여 규정된 요구사항에 따라 특성을 확인하는 기관을 말한다."⟩

/-- 제2조제1항제6호. 정의 선언. -/
def «정의».«검사기관» : LegalTerm .conformity :=
  ⟨"검사기관", "제2조제1항제6호", "“검사기관”이란 제품, 서비스 또는 공정 등에 대하여 조사를 실시하고 규정된 요구사항에 대한 적합성 여부를 확인하는 기관을 말한다."⟩

/-- 제2조제1항제7호. 정의 선언. -/
def «정의».«적합성평가기관 인정» : LegalTerm .conformity :=
  ⟨"적합성평가기관 인정", "제2조제1항제7호", "“적합성평가기관 인정”이란 공식적인 권한을 가진 기구가 적합성평가기관을 평가하여 그 능력을 보증하는 행정행위를 말한다."⟩

/-- 제2조제1항제8호. 정의 선언. -/
def «정의».«공인기관» : LegalTerm .conformity :=
  ⟨"공인기관", "제2조제1항제8호", "“공인기관”이란 제8조에 따라 인정기구로부터 인정을 획득한 적합성평가기관을 말한다."⟩

/-- 제2조제1항제9호. 정의 선언. -/
def «정의».«적합성평가사업자» : LegalTerm .conformity :=
  ⟨"적합성평가사업자", "제2조제1항제9호", "“적합성평가사업자”란 제품 등의 제조자 또는 사용자가 아닌 자로서 대가를 받고 관련 업무를 수행하는 적합성평가기관을 말한다."⟩

/-- 제2조제1항제10호. 정의 선언. -/
def «정의».«성적서» : LegalTerm .conformity :=
  ⟨"성적서", "제2조제1항제10호", "“성적서”란 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 교정성적서: 특정 조건에서 측정기기, 표준물질, 척도 또는 측정체계 등에 의하여 결정된 값을 표준에 의하여 결정된 값 사이의 관계로 확정하는 일련의 작업의 결과를 기록한 문서\n나. 인증서: 인증기관이 제품, 서비스 또는 공정에 대하여 규정된 절차와 방법에 따라 실시한 인증결과를 기록한 문서\n다. 시험성적서: 시험기관이 특정한 제품, 서비스 또는 공정을 대상으로 하여 하나 또는 그 이상의 특성을 규정된 절차에 따라 기술적으로 측정한 결과를 기록한 문서\n라. 검사성적서: 검사기관이 제품, 서비스 또는 공정에 대하여 규정된 절차와 방법에 따라 실시한 검사결과를 기록한 문서"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제9조제1항. 인정일부터 공인기관 인정 유효기간. -/
abbrev validity (years : Nat) : Prop :=
  years = 4

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제3항. 성적서 발급 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조제2항. 공인기관의 유효기간 중 ‘4년마다’. -/
abbrev cycle9p2 (years : Nat) : Prop :=
  years = 4

/-- 제10조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem10 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제12조제2항. 정기검사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제12조제2항제2호. 정기검사 등 중 ‘2회 이상’. -/
abbrev bound12p2i2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제13조제1항. 인정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제13조제1항. 인정취소 등 중 ‘6개월 이내’. -/
abbrev bound13p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제14조제1항. 과징금의 부과 등 중 ‘5억원 이하’(원 단위). -/
abbrev amount14p1 (won : Nat) : Prop :=
  won ≤ 500000000

/-- 제15조제2항. 경영체제 인정기구 지정 등 중 ‘4년마다’. -/
abbrev cycle15p2 (years : Nat) : Prop :=
  years = 4

/-- 제15조제3항. 경영체제 인정기구 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제15조제3항. 경영체제 인정기구 지정 등 중 ‘6개월 이내’. -/
abbrev bound15p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제16조제2항. 적합성평가의 실태조사 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation16p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제17조제4항. 전문인력 양성 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제17조제4항. 전문인력 양성 중 ‘6개월 이내’. -/
abbrev bound17p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제17조제4항제4호. 전문인력 양성 중 ‘1년 이상’. -/
abbrev bound17p4i4 (years : Nat) : Prop :=
  years ≥ 1

/-- 제21조제1항. 자료제출 요구 및 검사 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제24조. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem24 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제26조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem26 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제26조. 벌칙 중 ‘3년 이하’. -/
abbrev bound26 (years : Nat) : Prop :=
  years ≤ 3

/-- 제26조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount26 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제28조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조제1항. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount28p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제28조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조제2항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount28p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제28조제3항. 과태료 중 ‘5백만원 이하’(원 단위). -/
abbrev amount28p3 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.Conformity
