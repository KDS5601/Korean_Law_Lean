import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 인체적용제품의 위해성평가에 관한 법률 -/

namespace KoreanLaw.ProductRisk

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«인체적용제품» : LegalTerm .productRisk :=
  ⟨"인체적용제품", "제2조제1호", "“인체적용제품”이란 사람이 섭취ㆍ투여ㆍ접촉ㆍ흡입 등을 함으로써 인체에 직접 영향을 줄 수 있는 것으로서 다음 각 목의 어느 하나에 해당하는 제품을 말한다.\n가. 「식품위생법」 제2조제1호ㆍ제2호ㆍ제4호 및 제5호에 따른 식품, 식품첨가물, 기구 및 용기ㆍ포장\n나. 「농수산물 품질관리법」 제2조제1항제1호 및 제13호에 따른 농수산물 및 농수산가공품\n다. 「축산물 위생관리법」 제2조제2호에 따른 축산물\n라. 「주세법」 제2조제1호에 따른 주류\n마. 「건강기능식품에 관한 법률」 제3조제1호에 따른 건강기능식품\n바. 「약사법」 제2조제4호부터 제7호까지에 따른 의약품, 한약, 한약제제 및 의약외품(「약사법」 제85조제1항에 따른 동물용 의약품ㆍ의약외품은 제외한다)\n사. 「마약류 관리에 관한 법률」 제2조제1호에 따른 마약류\n아. 「화장품법」 제2조제1호에 따른 화장품\n자. 「의료기기법」 제2조제1항에 따른 의료기기\n차. 「위생용품 관리법」 제2조제1호에 따른 위생용품\n카. 그 밖에 대통령령으로 정하는 법률에 따라 식품의약품안전처장이 관리하는 제품"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«위해요소» : LegalTerm .productRisk :=
  ⟨"위해요소", "제2조제2호", "“위해요소”란 인체의 건강을 해치거나 해칠 우려가 있는 화학적ㆍ생물학적ㆍ물리적 요인을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«위해성» : LegalTerm .productRisk :=
  ⟨"위해성", "제2조제3호", "“위해성”이란 인체적용제품에 존재하는 위해요소에 노출되는 경우 인체의 건강을 해칠 수 있는 정도를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«위해성평가» : LegalTerm .productRisk :=
  ⟨"위해성평가", "제2조제4호", "“위해성평가”란 단일 또는 2종 이상의 인체적용제품을 통하여 위해요소가 인체에 미치는 위해 여부와 그 정도를 평가하는 일련의 과정을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«인체노출 안전기준» : LegalTerm .productRisk :=
  ⟨"인체노출 안전기준", "제2조제5호", "“인체노출 안전기준”이란 단일 또는 2종 이상의 인체적용제품에 존재하는 위해요소에 노출되었을 경우 인체에 유해한 영향이 나타나지 않는 것으로 판단되는 기준을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«사업자» : LegalTerm .productRisk :=
  ⟨"사업자", "제2조제6호", "“사업자”란 인체적용제품을 생산ㆍ채취ㆍ제조ㆍ가공ㆍ수입ㆍ운반ㆍ저장ㆍ조리ㆍ임대 또는 판매(이하 “생산ㆍ판매등”이라 한다)를 업으로 하는 자를 말한다. 다만, 식품의약품안전처장이 다른 법령에 따라 다른 중앙행정기관의 장에게 권한을 위탁한 사항에 관한 사업자는 제외한다."⟩

/-- 제7조제1항. 설치 선언. -/
def «설치».«위해성평가정책위원회» : Institution .productRisk :=
  ⟨"위해성평가정책위원회", "제7조제1항", .required, "위해성평가 등에 관한 사항을 심의하기 위하여 식품의약품안전처장 소속으로 위해성평가정책위원회(이하 “위원회”라 한다)를 둔다."⟩

/-- 제8조제5항. 설치 선언. -/
def «설치».«전문위원회» : Institution .productRisk :=
  ⟨"전문위원회", "제8조제5항", .optional, "위원회는 제7조제2항에 따른 심의사항을 전문적으로 검토하기 위하여 분야별로 전문위원회를 둘 수 있다."⟩

/-- 제8조제6항. 설치 선언. -/
def «설치».«특별위원회» : Institution .productRisk :=
  ⟨"특별위원회", "제8조제6항", .optional, "위원회는 위해성평가 등에 관한 특정 사안을 효율적으로 심의하기 위하여 특별위원회를 둘 수 있다. 이 경우 제1항부터 제5항까지에도 불구하고 대통령령으로 정하는 바에 따라 특별위원회의 위원을 달리 구성할 수 있다."⟩

/-- 제8조제7항. 설치 선언. -/
def «설치».«실무협의회» : Institution .productRisk :=
  ⟨"실무협의회", "제8조제7항", .optional, "위원회의 업무를 효율적으로 지원하기 위하여 위원회에 실무협의회를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제10조제1항. 제9조 선정 제품 위해성평가. 협의에 의한 다른 기관의 수행 또는 공동수행을 구분한다. -/
abbrev evaluation (byAgency consulted agreedOther byOther agreedJoint jointly : Prop) : Prop :=
  (¬(agreedOther ∨ agreedJoint) → byAgency) ∧
    (agreedOther → consulted ∧ byOther) ∧ (agreedJoint → consulted ∧ jointly)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항. 위해성평가 기본계획 중 ‘5년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 5

/-- 제6조제2항. 위해성평가 기본계획 중 각 호의 결합(모두). -/
abbrev allItems6p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제8조제1항. 위원회의 구성 중 ‘20명 이내’. -/
abbrev bound8p1 (people : Nat) : Prop :=
  people ≤ 20

/-- 제9조. 위해성평가의 대상 중 각 호의 결합(어느 하나). -/
abbrev anyItem9 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제10조제3항. 위해성평가의 수행 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation10p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제16조제4항. 소비자의 위해성평가 요청 등 중 ‘1년 이내’. -/
abbrev bound16p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제18조제3항. 위해성평가 관련 정보의 수집ㆍ분석 및 활용 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation18p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제25조. 벌칙 중 ‘3년 이하’. -/
abbrev bound25 (years : Nat) : Prop :=
  years ≤ 3

/-- 제25조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount25 (won : Nat) : Prop :=
  won ≤ 30000000

end KoreanLaw.ProductRisk
