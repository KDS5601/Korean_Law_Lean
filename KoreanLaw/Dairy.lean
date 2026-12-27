import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 낙농진흥법 -/

namespace KoreanLaw.Dairy

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«낙농» : LegalTerm .dairy :=
  ⟨"낙농", "제2조제1호", "“낙농”이란 원유를 생산하기 위하여 젖소를 사육ㆍ관리하는 것을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«원유» : LegalTerm .dairy :=
  ⟨"원유", "제2조제2호", "“원유”란 젖소에서 생산된 젖으로서 가공되지 아니한 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«유제품» : LegalTerm .dairy :=
  ⟨"유제품", "제2조제3호", "“유제품”이란 판매를 목적으로 원유를 처리ㆍ가공한 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«집유» : LegalTerm .dairy :=
  ⟨"집유", "제2조제4호", "“집유(集乳)”란 낙농가(酪農家)가 생산한 원유를 수집하는 것을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«집유조합» : LegalTerm .dairy :=
  ⟨"집유조합", "제2조제5호", "“집유조합”이란 원유의 집유를 위하여 「농업협동조합법」에 따라 설립된 낙농 관련 업종별 협동조합, 지역축산업협동조합 또는 「협동조합 기본법」에 따라 설립된 낙농 관련 협동조합 중 제5조에 따른 낙농진흥회가 지정하는 조합을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«낙농관련단체» : LegalTerm .dairy :=
  ⟨"낙농관련단체", "제2조제6호", "“낙농관련단체”란 낙농업을 하는 자를 회원으로 하는 생산자단체와 유가공업(乳加工業)을 하는 자를 회원으로 하는 유가공 관련 단체로서 대통령령으로 정하는 요건을 충족하는 단체를 말한다."⟩

/-- 제5조제1항. 설치 선언. -/
def «설치».«낙농진흥회» : Institution .dairy :=
  ⟨"낙농진흥회", "제5조제1항", .required, "원유와 유제품의 수급 및 가격 안정사업을 추진하기 위하여 낙농진흥회(이하 “진흥회”라 한다)를 설립한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제8조제1항. 매 사업연도 시작 한 달 전까지 수급계획 수립. -/
abbrev dairyPlan (rawMilk dairyProducts adoptedMonthBeforeYear : Prop) : Prop :=
  rawMilk ∧ dairyProducts ∧ adoptedMonthBeforeYear

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제8조제2항. 원유 등의 수급계획 수립 중 각 호의 결합(모두). -/
abbrev allItems8p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제17조제2항. 보고 및 감독 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제19조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount19p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.Dairy
