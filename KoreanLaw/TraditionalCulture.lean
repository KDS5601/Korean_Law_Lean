import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 전통문화산업 진흥법 -/

namespace KoreanLaw.TraditionalCulture

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«전통문화» : LegalTerm .traditionalCulture :=
  ⟨"전통문화", "제2조제1호", "\"전통문화\"란 우리 민족의 문화적 자산으로 보존하고 개발할 가치가 있는 다음 각 목의 어느 하나에 해당하는 것으로서 대통령령으로 정하는 것을 말한다.\n가. 전통예술: 전통무용, 전통음악, 전통미술 등 우리 민족의 고유한 창의적 표현활동과 그 결과물\n나. 전통생활양식: 한복 등 의생활, 식생활, 주생활, 한지, 전통놀이 등 우리 민족의 고유한 실생활과 관련된 것"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«전통문화상품» : LegalTerm .traditionalCulture :=
  ⟨"전통문화상품", "제2조제2호", "\"전통문화상품\"이란 전통문화 분야에서 경제적 부가가치를 창출하는 유ㆍ무형의 재화(전통문화콘텐츠, 디지털전통문화콘텐츠 및 멀티미디어전통문화콘텐츠를 포함한다), 서비스 및 이들의 복합체를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«전통문화산업» : LegalTerm .traditionalCulture :=
  ⟨"전통문화산업", "제2조제3호", "\"전통문화산업\"이란 전통문화상품의 기획ㆍ개발ㆍ제작ㆍ유통ㆍ소비 등과 이에 관련된 서비스를 하는 산업을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«전통문화콘텐츠» : LegalTerm .traditionalCulture :=
  ⟨"전통문화콘텐츠", "제2조제4호", "\"전통문화콘텐츠\"란 전통문화적 요소가 체화된 부호ㆍ문자ㆍ도형ㆍ색채ㆍ음성ㆍ음향ㆍ이미지 및 영상 등(이들의 복합체를 포함한다)의 자료 또는 정보를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«디지털전통문화콘텐츠» : LegalTerm .traditionalCulture :=
  ⟨"디지털전통문화콘텐츠", "제2조제5호", "\"디지털전통문화콘텐츠\"란 전통문화적 요소가 체화된 부호ㆍ문자ㆍ도형ㆍ색채ㆍ음성ㆍ음향ㆍ이미지 및 영상 등(이들의 복합체를 포함한다)의 자료 또는 정보로서 그 보존 및 이용의 효용을 높일 수 있도록 디지털 형태로 제작하거나 처리한 것을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«멀티미디어전통문화콘텐츠» : LegalTerm .traditionalCulture :=
  ⟨"멀티미디어전통문화콘텐츠", "제2조제6호", "\"멀티미디어전통문화콘텐츠\"란 전통문화를 활용한 창작물로서 부호ㆍ문자ㆍ도형ㆍ색채ㆍ음성ㆍ음향ㆍ이미지 및 영상 등(이들의 복합체를 포함한다)과 관련된 미디어를 유기적으로 복합시켜 새로운 표현기능 및 저장기능을 갖게 한 콘텐츠를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 전통문화산업진흥기본계획의 수립ㆍ시행 등. 5년 단위의 수립 및 시행 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp implemented : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp ∧ implemented

/-- 제21조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
제20조제2항에 따라 문화체육관광부장관이 위탁한 업무에 종사하는 전담기관의 임직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 전통문화산업진흥기본계획의 수립ㆍ시행 등 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 전통문화산업진흥기본계획의 수립ㆍ시행 등 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제5조제3항. 전통문화산업진흥기본계획의 수립ㆍ시행 등 중 ‘매년’의 주기. -/
abbrev annual5p3 (years : Nat) : Prop :=
  years = 1

/-- 제5조제5항. 전통문화산업진흥기본계획의 수립ㆍ시행 등 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation5p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제6조제2항. 실태조사 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation6p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제7조제4항. 전문인력의 양성 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제7조제4항제4호. 전문인력의 양성 중 ‘1년 이상’. -/
abbrev bound7p4i4 (years : Nat) : Prop :=
  years ≥ 1

/-- 제13조제3항. 전통문화산업의 융합 등 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation13p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제15조제3항. 전담기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

end KoreanLaw.TraditionalCulture
