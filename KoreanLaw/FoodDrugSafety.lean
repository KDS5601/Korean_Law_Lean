import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 식품ㆍ의약품 등의 안전 및 제품화 지원에 관한 규제과학혁신법 -/

namespace KoreanLaw.FoodDrugSafety

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«식품ㆍ의약품 등» : LegalTerm .foodDrugSafety :=
  ⟨"식품ㆍ의약품 등", "제2조제1호", "“식품ㆍ의약품 등”이란 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 「식품위생법」에 따른 식품, 식품첨가물, 기구 또는 용기ㆍ포장\n나. 「농수산물 품질관리법」에 따른 농수산물 및 농수산가공품\n다. 「축산물 위생관리법」에 따른 축산물\n라. 「주세법」에 따른 주류(酒類)\n마. 「건강기능식품에 관한 법률」에 따른 건강기능식품\n바. 「약사법」에 따른 의약품(동물용 의약품은 제외한다), 한약, 한약제제(韓藥製劑) 및 의약외품(醫藥外品)(동물용 의약외품은 제외한다)\n사. 「마약류 관리에 관한 법률」에 따른 마약류\n아. 「화장품법」에 따른 화장품\n자. 「의료기기법」에 따른 의료기기(동물용 의료기기는 제외한다)\n차. 「위생용품 관리법」에 따른 위생용품\n카. 그 밖에 가목부터 차목까지에서 규정한 것과 유사한 것으로서 대통령령으로 정하는 것"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«식품ㆍ의약품 등의 규제과학» : LegalTerm .foodDrugSafety :=
  ⟨"식품ㆍ의약품 등의 규제과학", "제2조제2호", "“식품ㆍ의약품 등의 규제과학”이란 식품ㆍ의약품 등의 안전성, 유효성, 품질, 성능 등의 평가부터 인가ㆍ허가 및 사용에 이르기까지 안전관리 전반에 대한 기술, 기준 및 접근방법 등에 관한 과학을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«규제과학혁신» : LegalTerm .foodDrugSafety :=
  ⟨"규제과학혁신", "제2조제3호", "“규제과학혁신”이란 식품ㆍ의약품 등의 규제과학(이하 “규제과학”이라 한다) 진흥을 위하여 제7조에 따른 연구개발사업 및 제14조에 따른 전문인력 양성 사업을 추진하고 그 성과물을 안전관리, 제품화 지원 등에 활용함으로써 식품ㆍ의약품 등의 안전한 사용과 신속한 제품화에 필요한 합리적인 규제 기반을 조성하여 나가는 일련의 과정을 말한다."⟩

/-- 제6조제1항. 설치 선언. -/
def «설치».«식품ㆍ의약품규제과학혁신위원회» : Institution .foodDrugSafety :=
  ⟨"식품ㆍ의약품규제과학혁신위원회", "제6조제1항", .required, "규제과학혁신에 관한 다음 각 호의 사항을 심의하기 위하여 식품의약품안전처장 소속으로 식품ㆍ의약품규제과학혁신위원회(이하 “위원회”라 한다)를 둔다.\n1. 기본계획 및 시행계획에 관한 사항\n2. 규제과학혁신에 필요한 주요 정책 수립 및 조정에 관한 사항\n3. 규제과학혁신 관련 예산투자 방향에 관한 사항\n4. 제7조에 따른 연구개발사업의 추진, 혁신제품의 제품화 지원 및 제14조에 따른 전문인력 양성에 관한 사항\n5. 규제과학혁신 성과관리에 관한 사항\n6. 그 밖에 규제과학혁신과 관련하여 식품의약품안전처장이 심의에 부치는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 식품의약품안전처장의 관계 중앙행정기관장 협의 및 기본계획 수립 주기와 두 심의기관. -/
abbrev basicPlan (consulted adopted innovationCommittee nationalCouncil : Prop) (years : Nat) : Prop
    :=
  (consulted ∧ adopted ∧ years = 5) ∧ (innovationCommittee ∧ nationalCouncil)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 규제과학혁신 기본계획 수립 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 규제과학혁신 기본계획 수립 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제14조제2항. 전문인력 양성계획 수립 등 중 각 호의 결합(모두). -/
abbrev allItems14p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제15조제3항. 전문인력 양성기관 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조제3항. 전문인력 양성기관 지정 등 중 ‘1년 이내’. -/
abbrev bound15p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제21조. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem21 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

end KoreanLaw.FoodDrugSafety
