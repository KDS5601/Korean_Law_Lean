import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국제문화행사 지원에 관한 법률 -/

namespace KoreanLaw.InternationalCulture

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«국제문화행사» : LegalTerm .internationalCulture :=
  ⟨"국제문화행사", "제2조제1호", "“국제문화행사”란 국가 간 문화교류 증진을 목적으로 외국의 정부ㆍ기관ㆍ단체 또는 외국인이 참여하는 공연, 전시, 축제, 박람회 등 문화행사로서 다음 각 목의 요건을 모두 충족하는 것을 말한다.\n가. 국가, 지방자치단체, 국제기구 또는 대통령령으로 정하는 유사한 성격의 기관ㆍ단체 등이 주관ㆍ후원하는 행사\n나. 외국인 참가자의 비율이나 규모가 대통령령으로 정하는 기준 이상인 행사\n다. 국제적으로 문화적 파급효과가 크고 국가적 위상 제고 및 문화산업 발전에 기여할 수 있다고 문화체육관광부장관이 인정하는 행사"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«국제문화행사 관련시설» : LegalTerm .internationalCulture :=
  ⟨"국제문화행사 관련시설", "제2조제2호", "“국제문화행사 관련시설”이란 국제문화행사에 사용되는 행사장 시설과 진입도로ㆍ주변공원ㆍ주차장 등 행사장에 부대되는 편의시설 및 숙박시설, 그 밖에 국제문화행사와 관련이 있는 시설로서 대통령령으로 정하는 시설을 말한다."⟩

/-- 제7조제1항. 설치 선언. -/
def «설치».«조직위원회» : Institution .internationalCulture :=
  ⟨"조직위원회", "제7조제1항", .optional, "국제문화행사의 준비 및 성공적 개최를 위한 다음 각 호의 사업을 수행하기 위하여 문화체육관광부장관의 인가를 받아 국제문화행사별 조직위원회(이하 “조직위원회”라 한다)를 설립할 수 있다.\n1. 국제문화행사 종합계획의 수립 및 세부운영계획의 수립ㆍ시행\n2. 국제문화행사 관련시설의 설치ㆍ이용에 관한 계획의 수립ㆍ시행\n3. 국민 참여 및 국제문화행사 관련 문화의식 고취를 위한 민간운동\n4. 그 밖에 국제문화행사의 원활한 준비 및 운영을 위하여 필요한 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제18조. 조직위원회 이외의 자가 해당 국제문화행사별 조직위원회 또는 유사 명칭을 사용하는 금지행위. -/
abbrev reservedName (entitledEntity usesExact usesSimilar : Prop) : Prop :=
  ¬entitledEntity ∧ (usesExact ∨ usesSimilar)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제2항. 행사의 총괄ㆍ조정 및 협조 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제9조제1항. 국가 등의 지원 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation9p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제19조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제19조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount19p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.InternationalCulture
