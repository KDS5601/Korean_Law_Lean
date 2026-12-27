import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 소금산업 진흥법 -/

namespace KoreanLaw.Salt

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«소금» : LegalTerm .salt :=
  ⟨"소금", "제2조제1호", "“소금”이란 대통령령으로 정하는 비율 이상의 염화나트륨을 함유(含有)한 결정체[이하 “결정체(結晶體)소금”이라 한다]와 함수를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«함수» : LegalTerm .salt :=
  ⟨"함수", "제2조제2호", "“함수(鹹水)”란 함유된 고형분(固形分) 중에 염화나트륨을 100분의 50 이상 함유하고 섭씨 15도에서 보메(baume: 액체의 비중을 나타내는 단위) 5도 이상의 비중(比重)을 가진 액체를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«염전» : LegalTerm .salt :=
  ⟨"염전", "제2조제3호", "“염전(鹽田)”이란 소금을 생산ㆍ제조하기 위하여 바닷물을 저장하는 저수지, 바닷물을 농축하는 자연증발지, 소금을 결정시키는 결정지 등을 지닌 지면을 말하며, 해주ㆍ소금창고 등 해양수산부령으로 정하는 시설을 포함한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«천일염» : LegalTerm .salt :=
  ⟨"천일염", "제2조제4호", "“천일(天日)염”이란 염전에서 바닷물을 자연 증발시켜 생산하는 소금을 말하며, 이를 분쇄ㆍ세척ㆍ탈수한 소금을 포함한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«정제소금» : LegalTerm .salt :=
  ⟨"정제소금", "제2조제5호", "“정제소금”이란 결정체소금을 용해한 물 또는 바닷물을 이온교환막에 전기 투석시키는 방법 등을 통하여 얻어진 함수를 증발시설에 넣어 제조한 소금을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«재제조소금» : LegalTerm .salt :=
  ⟨"재제조소금", "제2조제6호", "“재제조(再製造)소금”이란 결정체소금을 용해한 물 또는 함수를 여과, 침전, 정제, 가열, 재결정, 염도조정 등의 조작과정을 거쳐 제조한 소금을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«화학부산물소금» : LegalTerm .salt :=
  ⟨"화학부산물소금", "제2조제7호", "“화학부산물소금”이란 화화물질의 제조ㆍ생산ㆍ분해 등의 과정에서 발생한 부산물로 제조한 소금을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«기타소금» : LegalTerm .salt :=
  ⟨"기타소금", "제2조제8호", "“기타소금”이란 다음 각 목의 소금을 말한다.\n가. 암염\n나. 호수염\n다. 천일식제조소금: 바닷물을 증발지에서 태양열로 농축하여 얻은 함수를 증발시설에 넣어 제조한 소금\n라. 천일염ㆍ정제소금ㆍ재제조소금ㆍ화학부산물소금ㆍ천일식제조소금을 생산ㆍ제조하는 방법 이외의 방법으로 생산ㆍ제조한 소금으로서 해양수산부령으로 정하는 것"⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«가공소금» : LegalTerm .salt :=
  ⟨"가공소금", "제2조제9호", "“가공소금”이란 천일염ㆍ정제소금ㆍ재제조소금ㆍ화학부산물소금 또는 기타소금을 대통령령으로 정하는 비율 이상 사용하여 볶음ㆍ태움ㆍ용융(열을 가하여 액체로 만듦)의 방법, 다른 물질을 첨가하는 방법 또는 그 밖의 조작방법 등을 통하여 그 형상이나 질을 변경한 소금을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«식용소금» : LegalTerm .salt :=
  ⟨"식용소금", "제2조제10호", "“식용소금”이란 사람이 직접 섭취할 수 있는 소금을 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«비식용소금» : LegalTerm .salt :=
  ⟨"비식용소금", "제2조제11호", "“비식용소금”이란 품질이나 성분 그 자체 또는 생산ㆍ관리 과정의 위해요소로 인하여 사람이 직접 섭취할 수 없는 소금을 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«소금산업» : LegalTerm .salt :=
  ⟨"소금산업", "제2조제12호", "“소금산업”이란 다음 각 목의 어느 하나에 해당하는 것에 관한 산업을 말한다.\n가. 염전의 개발\n나. 염전 관련 시설ㆍ기구ㆍ자재 등의 개발ㆍ제조ㆍ유통ㆍ판매\n다. 소금의 생산ㆍ제조ㆍ수입, 저장ㆍ보관, 유통 또는 판매ㆍ수출\n라. 소금의 생산ㆍ제조ㆍ저장ㆍ유통 등과 관련된 설비ㆍ기구ㆍ기계 등의 제조ㆍ수입, 유통 또는 판매ㆍ수출\n마. 소금 포장ㆍ용기 등의 제조ㆍ수입, 유통 또는 판매ㆍ수출\n바. 소금을 사용한 가공제품의 제조ㆍ수입, 유통 또는 판매ㆍ수출\n사. 그 밖에 대통령령으로 정하는 것"⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«소금사업자» : LegalTerm .salt :=
  ⟨"소금사업자", "제2조제13호", "“소금사업자”란 소금산업과 관련된 경제활동을 영위하는 자를 말한다."⟩

/-- 제2조제14호. 정의 선언. -/
def «정의».«소금제조업자» : LegalTerm .salt :=
  ⟨"소금제조업자", "제2조제14호", "“소금제조업자”란 소금사업자 가운데 염전을 개발하는 자와 다음 각 목의 어느 하나에 해당하는 것을 업으로 하는 자를 말한다.\n가. 염전에서의 천일염이나 그 밖에 대통령령으로 정하는 소금의 생산ㆍ제조\n나. 정제소금의 제조\n다. 재제조소금의 제조\n라. 화학부산물소금의 제조\n마. 기타소금의 생산ㆍ제조\n바. 가공소금의 제조"⟩

/-- 제11조제3항. 설치 선언. -/
def «설치».«소금연구센터» : Institution .salt :=
  ⟨"소금연구센터", "제11조제3항", .optional, "해양수산부장관은 제10조에 따른 연구 및 기술개발과 제1항에 따른 연구성과ㆍ개발기술의 실용화 및 산업화를 효율적으로 추진하기 위하여 대통령령으로 정하는 바에 따라 소금연구센터를 설치ㆍ운영할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 기본계획 및 시행계획의 수립ㆍ시행. 5년 단위의 수립 및 시행 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp implemented : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp ∧ implemented

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제2호. ‘함수(鹹水)’의 정의 중 ‘100분의 50 이상’. -/
abbrev ratio2i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제5조제1항. 기본계획 및 시행계획의 수립ㆍ시행 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 기본계획 및 시행계획의 수립ㆍ시행 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12 ∧ item13 ∧ item14 ∧ item15 ∧ item16

/-- 제5조제4항. 기본계획 및 시행계획의 수립ㆍ시행 중 ‘매년’의 주기. -/
abbrev annual5p4 (years : Nat) : Prop :=
  years = 1

/-- 제8조제3항. 교육훈련 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제8조제3항제4호. 교육훈련 중 ‘1년 이상’. -/
abbrev bound8p3i4 (years : Nat) : Prop :=
  years ≥ 1

/-- 제9조제3항. 전문인력의 양성 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제9조제3항제4호. 전문인력의 양성 중 ‘1년 이상’. -/
abbrev bound9p3i4 (years : Nat) : Prop :=
  years ≥ 1

/-- 제23조제1항. 소금제조업 등의 허가 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제24조. 허가의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem24 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조제2항. 허가에 따른 지위의 승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제25조제3항. 허가에 따른 지위의 승계 중 ‘30일 이내’. -/
abbrev bound25p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제25조제4항. 허가에 따른 지위의 승계 중 ‘10일 이내’. -/
abbrev bound25p4 (days : Nat) : Prop :=
  days ≤ 10

/-- 제26조제1항. 허가취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제26조제1항. 허가취소 등 중 ‘1년 이내’. -/
abbrev bound26p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제26조제1항제4호. 허가취소 등 중 ‘3개월 이내’. -/
abbrev bound26p1i4 (months : Nat) : Prop :=
  months ≤ 3

/-- 제30조제3항. 안전관리대책 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation30p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제31조제1항. 식용천일염생산해역 및 주변해역에서의 제한 또는 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제34조제1항. 표준규격품에 대한 시정명령 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제35조제2항. 품질검사 등 중 각 호의 결합(모두). -/
abbrev allItems35p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제36조. 품질검사기관의 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem36 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제36조. 품질검사기관의 지정취소 등 중 ‘6개월 이내’. -/
abbrev bound36 (months : Nat) : Prop :=
  months ≤ 6

/-- 제36조제3호. 품질검사기관의 지정취소 등 중 ‘6개월 이상’. -/
abbrev bound36i3 (months : Nat) : Prop :=
  months ≥ 6

/-- 제44조제1항. 천일염인증기관의 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제44조제1항. 천일염인증기관의 지정취소 등 중 ‘6개월 이내’. -/
abbrev bound44p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제44조제1항제2호. 천일염인증기관의 지정취소 등 중 ‘1년 이상’. -/
abbrev bound44p1i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제46조제1항. 천일염인증품에 대한 시정명령 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제47조제1항. 천일염인증의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem47p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제47조제1항제5호. 천일염인증의 취소 등 중 ‘2회 이상’. -/
abbrev bound47p1i5 (times : Nat) : Prop :=
  times ≥ 2

/-- 제48조제2항. 천일염인증의 승계 중 ‘30일 이내’. -/
abbrev bound48p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제48조제3항. 천일염인증의 승계 중 ‘10일 이내’. -/
abbrev bound48p3 (days : Nat) : Prop :=
  days ≤ 10

/-- 제52조제2항. 관계 기관의 협조 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation52p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제52조제3항. 관계 기관의 협조 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation52p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제56조. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem56 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제57조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem57 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제59조. 벌칙 적용에서의 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem59 (item1 item1s2 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4

/-- 제60조. 벌칙 중 ‘10년 이하’. -/
abbrev bound60 (years : Nat) : Prop :=
  years ≤ 10

/-- 제60조. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount60 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제61조. 벌칙 중 ‘5년 이하’. -/
abbrev bound61 (years : Nat) : Prop :=
  years ≤ 5

/-- 제61조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount61 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제62조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem62 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제62조. 벌칙 중 ‘3년 이하’. -/
abbrev bound62 (years : Nat) : Prop :=
  years ≤ 3

/-- 제62조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount62 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제63조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem63 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13

/-- 제63조. 벌칙 중 ‘1년 이하’. -/
abbrev bound63 (years : Nat) : Prop :=
  years ≤ 1

/-- 제63조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount63 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제64조. 과실범 중 ‘3년 이하’. -/
abbrev bound64 (years : Nat) : Prop :=
  years ≤ 3

/-- 제64조. 과실범 중 ‘3천만원 이하’(원 단위). -/
abbrev amount64 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제65조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare65 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제66조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem66p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제66조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount66p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제66조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount66p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제66조제3항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount66p3 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.Salt
