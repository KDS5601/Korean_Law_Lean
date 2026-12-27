import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 어린이 식생활안전관리 특별법 -/

namespace KoreanLaw.ChildNutrition

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«어린이» : LegalTerm .childNutrition :=
  ⟨"어린이", "제2조제1호", "“어린이”란 제3호에 따른 학교의 학생 또는 「아동복지법」에 따른 아동에 해당되는 자를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«어린이 기호식품» : LegalTerm .childNutrition :=
  ⟨"어린이 기호식품", "제2조제2호", "“어린이 기호식품”이란 「식품위생법」 또는 「축산물 위생관리법」에 따른 식품 중 주로 어린이들이 선호하거나 자주 먹는 음식물로서 대통령령으로 정하는 식품을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«학교» : LegalTerm .childNutrition :=
  ⟨"학교", "제2조제3호", "“학교”란 「초ㆍ중등교육법」 제2조에 따른 초등학교, 중학교, 고등학교 및 특수학교를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«어린이 식생활 안전지수» : LegalTerm .childNutrition :=
  ⟨"어린이 식생활 안전지수", "제2조제4호", "“어린이 식생활 안전지수”란 어린이를 위하여 식품안전 및 영양관리에 관한 정책을 수행하고 어린이 기호식품 및 단체급식 등을 제조ㆍ판매 또는 공급하는 환경을 개선하는 정도를 평가하여 도출한 수치(이하 “식생활 안전지수”라 한다)를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«고열량ㆍ저영양 식품» : LegalTerm .childNutrition :=
  ⟨"고열량ㆍ저영양 식품", "제2조제5호", "“고열량ㆍ저영양 식품”이란 식품의약품안전처장이 정한 기준보다 열량이 높고 영양가(營養價)가 낮은 식품으로서 비만이나 영양불균형을 초래할 우려가 있는 어린이 기호식품을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«고카페인 함유 식품» : LegalTerm .childNutrition :=
  ⟨"고카페인 함유 식품", "제2조제6호", "“고카페인 함유 식품”이란 「식품 등의 표시ㆍ광고에 관한 법률」 제4조의 표시기준에 따라 고카페인 함유로 표시된 식품을 말한다."⟩

/-- 제21조제1항. 설치 선언. -/
def «설치».«어린이급식관리지원센터» : Institution .childNutrition :=
  ⟨"어린이급식관리지원센터", "제21조제1항", .qualified, "시장ㆍ군수ㆍ구청장은 어린이에게 단체급식을 제공하는 다음 각 호의 급식소(이하 “급식소”라 한다)에 대한 위생 및 영양관리를 지원하기 위하여 어린이급식관리지원센터를 설치ㆍ운영하여야 한다. 다만, 효율적인 지원을 위하여 필요한 경우에는 시ㆍ도지사가 시장ㆍ군수ㆍ구청장을 대신하거나 시장ㆍ군수ㆍ구청장이 연합하여 공동으로 어린이급식관리지원센터를 설치ㆍ운영할 수 있다.\n1. 「영유아보육법」에 따라 보호자의 위탁을 받아 영유아를 보육하는 어린이집의 급식소\n2. 「유아교육법」에 따라 유아의 교육을 위하여 설립ㆍ운영하는 유치원에 대한 급식소\n3. 「학교급식법」에 따라 학교급식 대상이 되는 학교의 급식소\n4. 그 밖에 어린이에게 단체급식을 제공하는 급식소 중 대통령령으로 정한 급식소"⟩

/-- 제21조의3제1항. 설치 선언. -/
def «설치».«식생활안전관리원» : Institution .childNutrition :=
  ⟨"식생활안전관리원", "제21조의3제1항", .required, "어린이급식관리지원센터의 통합 운영ㆍ관리와 어린이 식생활의 위생ㆍ안전 및 영양관리 개선에 관한 다음 각 호의 업무를 수행하기 위하여 식생활안전관리원(이하 “식생활안전관리원”이라 한다)을 둔다.\n1. 어린이 단체급식을 위한 식단 및 조리법의 개발 및 보급\n2. 어린이 단체급식의 위생 및 영양관리에 관한 교육자료 등의 연구ㆍ개발\n3. 어린이급식관리지원센터 직원에 대한 교육ㆍ훈련\n4. 어린이급식관리지원센터 정보관리시스템의 구축ㆍ운영\n5. 어린이 단체급식의 위생 및 영양관리에 관한 정보 제공 및 홍보\n6. 어린이 식생활 개선을 위하여 국가 또는 지방자치단체가 위탁하는 사업\n7. 어린이 식생활의 위생ㆍ안전 및 영양관리 정책 수립을 지원하기 위한 조사ㆍ연구\n8. 다른 법령에 따라 수행하는 업무\n9. 그 밖에 식품의약품안전처장이 정하는 어린이 식생활의 위생ㆍ안전 및 영양관리에 관한 업무"⟩

/-- 제25조제1항. 설치 선언. -/
def «설치».«어린이식생활안전관리위원회» : Institution .childNutrition :=
  ⟨"어린이식생활안전관리위원회", "제25조제1항", .required, "식품의약품안전처장의 자문에 응하여 어린이 기호식품과 단체급식 등의 안전과 영양관리 등 어린이 식생활의 안전관리에 필요한 사항을 심의하기 위하여 식품의약품안전처에 어린이식생활안전관리위원회(이하 “위원회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제3항제2호. 우수판매업소 지정 등 중 ‘1년 이내’. -/
abbrev bound7p3i2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제7조제3항제3호. 우수판매업소 지정 등 중 ‘3년 이내’. -/
abbrev bound7p3i3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제7조제3항제3호. 우수판매업소 지정 등 중 ‘1년 이상’. -/
abbrev bound7p3i3n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제8조제2항. 고열량ㆍ저영양 식품 등의 판매 금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제15조제5항. 품질인증의 신청 및 심사 중 ‘15일 이내’. -/
abbrev bound15p5 (days : Nat) : Prop :=
  days ≤ 15

/-- 제17조. 부정행위의 금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조제1항. 품질인증 취소 및 표시변경 명령 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item5 ∨ item6

/-- 제18조제2항. 품질인증 취소 및 표시변경 명령 등 중 ‘6개월 이내’. -/
abbrev bound18p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제21조의4제2항. 어린이급식관리지원센터 등에 대한 감독ㆍ지도 중 ‘1회 이상’. -/
abbrev bound21s4p2 (times : Nat) : Prop :=
  times ≥ 1

/-- 제21조의4제2항. 어린이급식관리지원센터 등에 대한 감독ㆍ지도 중 ‘매년’의 주기. -/
abbrev annual21s4p2 (years : Nat) : Prop :=
  years = 1

/-- 제22조제1항. 영양사 고용 등의 특례 중 ‘100명 미만’. -/
abbrev bound22p1 (people : Nat) : Prop :=
  people < 100

/-- 제25조제3항. 어린이식생활안전관리위원회 중 ‘30명 이내’. -/
abbrev bound25p3 (people : Nat) : Prop :=
  people ≤ 30

/-- 제25조제5항. 어린이식생활안전관리위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p5 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제26조제1항. 어린이 식생활 안전관리종합계획 수립 중 ‘3년마다’. -/
abbrev cycle26p1 (years : Nat) : Prop :=
  years = 3

/-- 제26조제2항. 어린이 식생활 안전관리종합계획 수립 중 각 호의 결합(모두). -/
abbrev allItems26p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제26조제3항. 어린이 식생활 안전관리종합계획 수립 중 ‘매년’의 주기. -/
abbrev annual26p3 (years : Nat) : Prop :=
  years = 1

/-- 제26조의2제1항. 실태조사 등 중 ‘3년마다’. -/
abbrev cycle26s2p1 (years : Nat) : Prop :=
  years = 3

/-- 제29조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제29조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount29p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제29조제2항. 과태료 중 ‘600만원 이하’(원 단위). -/
abbrev amount29p2 (won : Nat) : Prop :=
  won ≤ 6000000

/-- 제29조제3항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount29p3 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제29조제4항. 과태료 중 ‘30만원 이하’(원 단위). -/
abbrev amount29p4 (won : Nat) : Prop :=
  won ≤ 300000

end KoreanLaw.ChildNutrition
