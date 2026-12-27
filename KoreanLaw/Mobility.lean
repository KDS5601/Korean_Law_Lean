import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 모빌리티 혁신 및 활성화 지원에 관한 법률 -/

namespace KoreanLaw.Mobility

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«모빌리티» : LegalTerm .mobility :=
  ⟨"모빌리티", "제2조제1호", "“모빌리티”란 사람 또는 물건을 한 장소에서 다른 장소로 이동하거나 운송하는 행위, 기능 또는 과정으로서 이와 관련한 수단, 기반시설 및 일련의 서비스를 통하여 확보할 수 있는 수요자 관점을 고려한 포괄적 이동성을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«모빌리티 수단» : LegalTerm .mobility :=
  ⟨"모빌리티 수단", "제2조제2호", "“모빌리티 수단”이란 모빌리티에 이용되는 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 「국가통합교통체계효율화법」 제2조제3호에 따른 교통수단\n나. 보행(步行) 등 비동력 교통수단\n다. 자율주행자동차, 도심항공교통 등 첨단기술이 접목된 이동수단"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«모빌리티 기반시설» : LegalTerm .mobility :=
  ⟨"모빌리티 기반시설", "제2조제3호", "“모빌리티 기반시설”이란 모빌리티 수단의 운행에 필요한 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 「국가통합교통체계효율화법」 제2조제4호에 따른 교통시설\n나. 첨단기술이 접목된 모빌리티 수단의 운행에 필요한 시설\n다. 가목 및 나목의 시설에 부속되거나 모빌리티 수단의 원활한 운행을 보조하는 유형ㆍ무형의 시스템(전산 시스템을 포함한다)"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«모빌리티 서비스» : LegalTerm .mobility :=
  ⟨"모빌리티 서비스", "제2조제4호", "“모빌리티 서비스”란 모빌리티 수단ㆍ기반시설을 이용하여 사람 또는 물건을 직접 이동하거나 타인이 이동할 수 있도록 하는 것 또는 이를 위하여 모빌리티 수단ㆍ기반시설을 타인에게 제공하는 것을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«모빌리티 혁신» : LegalTerm .mobility :=
  ⟨"모빌리티 혁신", "제2조제5호", "“모빌리티 혁신”이란 모빌리티에 자율주행, 인공지능, 정보통신기술 등 첨단기술을 결합하고 교통수단 간 연계성을 강화하여 수요자 관점에서 이동성을 증진하는 것을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«모빌리티 활성화» : LegalTerm .mobility :=
  ⟨"모빌리티 활성화", "제2조제6호", "“모빌리티 활성화”란 모빌리티 수단의 운행 및 서비스 제공, 이에 필요한 기반시설의 개발ㆍ설치ㆍ운영 및 모빌리티 수단과 기반시설을 연계한 각종 모빌리티 서비스 구현 등 모빌리티 혁신을 일상화하는 것을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«첨단모빌리티» : LegalTerm .mobility :=
  ⟨"첨단모빌리티", "제2조제7호", "“첨단모빌리티”란 첨단기술이 접목되어 기존 교통체계의 운행ㆍ제공ㆍ설치ㆍ운영 방식이나 형태 등과 차별성이 인정되는 모빌리티 수단ㆍ기반시설ㆍ서비스 및 기술을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«실증을 위한 규제특례» : LegalTerm .mobility :=
  ⟨"실증을 위한 규제특례", "제2조제8호", "“실증을 위한 규제특례”란 모빌리티 수단ㆍ기반시설ㆍ서비스 및 기술이 다른 법령에 따라 허가ㆍ승인ㆍ인증ㆍ검증ㆍ인가 등(이하 “허가등”이라 한다)을 신청하는 것이 불가능하거나 허가등의 근거가 되는 법령에 기준ㆍ규격ㆍ요건 등이 없거나 법령에 따른 기준ㆍ규격ㆍ요건 등을 적용하는 것이 맞지 아니하여 사업 시행이 어려운 경우 해당 모빌리티 수단ㆍ기반시설ㆍ서비스 및 기술에 대한 시험ㆍ검증 등을 하기 위하여 규제의 전부 또는 일부를 적용하지 아니하도록 하는 것을 말한다."⟩

/-- 제18조제1항. 설치 선언. -/
def «설치».«모빌리티혁신위원회» : Institution .mobility :=
  ⟨"모빌리티혁신위원회", "제18조제1항", .optional, "다음 각 호의 사항을 심의ㆍ의결하기 위하여 국토교통부장관 소속으로 모빌리티혁신위원회를 구성ㆍ운영할 수 있다.\n1. 실증특례의 부여에 관한 사항\n2. 실증특례 사항과 관련된 법령 및 규제 개선에 관한 사항\n3. 관련 중앙행정기관의 장 및 지방자치단체의 장 간의 의견 조정에 관한 사항\n4. 모빌리티 혁신에 따른 교통ㆍ도시ㆍ건축 등 관계법령과의 관계에 관한 사항\n5. 첨단모빌리티에 관한 중요 정책으로서 위원장이 심의에 부치는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제19조제1항. 모빌리티혁신위원회의 구성 및 운영. 위원장 포함 구성 인원에 한정한다. -/
abbrev board (members chairs : Nat) : Prop :=
  chairs = 1 ∧ chairs ≤ members ∧ members ≤ 25

/-- 제16조제2항. 모빌리티 관련 데이터의 제출. 해당 요청을 받은 자의 이행 의무와 특별한 사유의 예외. -/
abbrev responseRequired (withinScope requestReceived validExcuse complied : Prop) : Prop :=
  withinScope ∧ requestReceived ∧ ¬validExcuse → complied

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 첨단모빌리티에 대한 현황조사 중 ‘매년’의 주기. -/
abbrev annual5p1 (years : Nat) : Prop :=
  years = 1

/-- 제6조제2항. 모빌리티 개선계획 수립 및 개선사업 시행 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제7조제1항. 모빌리티지원센터의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제7조제5항. 모빌리티지원센터의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제8조제2항. 모빌리티 기반시설 대책의 수립 등 중 ‘30일 이내’. -/
abbrev bound8p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제11조제3항. 규제의 신속확인 중 ‘30일 이내’. -/
abbrev bound11p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제11조제3항. 규제의 신속확인 중 ‘30일 이내’. -/
abbrev bound11p3n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제12조제1항. 모빌리티 실증을 위한 규제특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제12조제2항. 모빌리티 실증을 위한 규제특례 중 ‘30일 이내’. -/
abbrev bound12p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제12조제3항. 모빌리티 실증을 위한 규제특례 중 ‘90일 이내’. -/
abbrev bound12p3 (days : Nat) : Prop :=
  days ≤ 90

/-- 제12조제8항. 모빌리티 실증을 위한 규제특례 중 ‘2년 이하’. -/
abbrev bound12p8 (years : Nat) : Prop :=
  years ≤ 2

/-- 제13조제4항. 실증을 위한 규제특례의 관리 및 감독 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조제1항. 실증을 위한 규제특례의 연장 등 중 ‘2년 이하’. -/
abbrev bound14p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제14조제7항. 실증을 위한 규제특례의 연장 등 중 ‘30일 이내’. -/
abbrev bound14p7 (days : Nat) : Prop :=
  days ≤ 30

/-- 제16조제2항. 모빌리티 관련 데이터의 제출 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation16p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제17조제3항. 전문인력의 양성 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제17조제3항제3호. 전문인력의 양성 중 ‘1년 이상’. -/
abbrev bound17p3i3 (years : Nat) : Prop :=
  years ≥ 1

/-- 제19조제1항. 모빌리티혁신위원회의 구성 및 운영 중 ‘25명 이내’. -/
abbrev bound19p1 (people : Nat) : Prop :=
  people ≤ 25

/-- 제19조제4항. 모빌리티혁신위원회의 구성 및 운영 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation19p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제26조. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem26 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제27조. 벌칙 중 ‘3년 이하’. -/
abbrev bound27 (years : Nat) : Prop :=
  years ≤ 3

/-- 제27조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount27 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제28조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare28 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제29조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제29조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount29p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.Mobility
