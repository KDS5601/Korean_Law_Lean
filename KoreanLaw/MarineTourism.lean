import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 해양레저관광진흥법 -/

namespace KoreanLaw.MarineTourism

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«해양레저관광» : LegalTerm .marineTourism :=
  ⟨"해양레저관광", "제2조제1호", "“해양레저관광”이란 해양 또는 연안에서 이루어지는 국민의 건강ㆍ휴양의 증진 및 정서생활의 향상을 위한 활동 또는 해양레저장비를 활용한 활동으로서 다음 각 목에서 정한 것을 말한다.\n가. 「낚시 관리 및 육성법」 제2조제1호에 따른 낚시\n나. 「마리나항만의 조성 및 관리 등에 관한 법률」 제2조제1호에 따른 마리나항만에서 이루어지는 활동\n다. 「수상레저안전법」 제2조제1호에 따른 수상레저활동\n라. 「수중레저활동의 안전 및 활성화 등에 관한 법률」 제2조제2호에 따른 수중레저활동\n마. 「어촌ㆍ어항법」 제2조제1호에 따른 어촌에서 이루어지는 관광을 위한 활동\n바. 「크루즈산업의 육성 및 지원에 관한 법률」 제2조제1호에 따른 크루즈선을 이용한 활동\n사. 「해수욕장의 이용 및 관리에 관한 법률」 제2조제1호에 따른 해수욕장에서 이루어지는 활동\n아. 「해양생태계의 보전 및 관리에 관한 법률」 제48조에 따른 해양생태관광 활동\n자. 「해양수산발전 기본법」 제28조제5항에 따른 해양레저스포츠 활동\n차. 「해양치유자원의 관리 및 활용에 관한 법률」 제2조제1호에 따른 해양치유 활동\n카. 그 밖에 대통령령으로 정하는 활동"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«해양레저관광자원» : LegalTerm .marineTourism :=
  ⟨"해양레저관광자원", "제2조제2호", "“해양레저관광자원”이란 해양레저관광에 활용하고 있거나 활용할 수 있는 자연적ㆍ문화적ㆍ역사적 자원 등을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«해양레저관광산업» : LegalTerm .marineTourism :=
  ⟨"해양레저관광산업", "제2조제3호", "“해양레저관광산업”이란 해양레저관광 활동을 위하여 운송ㆍ숙박ㆍ음식ㆍ오락ㆍ휴양 및 해양레저관광시설의 설치ㆍ운영 등 해양레저관광과 관련된 서비스를 제공함으로써 경제적 또는 사회적 부가가치를 창출하는 산업으로서 대통령령으로 정하는 산업을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제1항. 해양레저관광 종합계획의 수립ㆍ시행 등. 5년 단위의 수립 및 시행 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp implemented : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp ∧ implemented

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 해양레저관광 종합계획의 수립ㆍ시행 등 중 ‘5년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 5

/-- 제4조제2항. 해양레저관광 종합계획의 수립ㆍ시행 등 중 각 호의 결합(모두). -/
abbrev allItems4p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제4조제5항. 해양레저관광 종합계획의 수립ㆍ시행 등 중 ‘30일 이내’. -/
abbrev bound4p5 (days : Nat) : Prop :=
  days ≤ 30

/-- 제6조제2항. 실태조사 및 통계의 작성 중 ‘2년마다’. -/
abbrev cycle6p2 (years : Nat) : Prop :=
  years = 2

/-- 제6조제3항. 실태조사 및 통계의 작성 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

end KoreanLaw.MarineTourism
