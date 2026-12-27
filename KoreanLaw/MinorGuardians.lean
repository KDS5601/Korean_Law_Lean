import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 보호시설에 있는 미성년자의 후견 직무에 관한 법률 -/

namespace KoreanLaw.MinorGuardians

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«보호시설» : LegalTerm .minorGuardians :=
  ⟨"보호시설", "제2조제1호", "“보호시설”이란 다음 각 목의 시설을 말한다.\n가. 「아동복지법」 제52조에 따른 아동복지시설 중 대통령령으로 정하는 시설\n나. 「장애인복지법」 제58조제1항제1호의 장애인 거주시설\n다. 「정신건강증진 및 정신질환자 복지서비스 지원에 관한 법률」 제22조에 따른 정신요양시설 및 같은 법 제26조에 따른 정신재활시설\n라. 「한부모가족지원법」 제19조제1항제1호의 출산지원시설\n마. 「노숙인 등의 복지 및 자립지원에 관한 법률」 제16조제1항제2호부터 제4호까지의 노숙인자활시설, 노숙인재활시설 및 노숙인요양시설\n바. 「청소년복지 지원법」 제31조제1호 및 제2호의 청소년쉼터 및 청소년자립지원관\n사. 「성폭력방지 및 피해자보호 등에 관한 법률」 제12조제3항제1호부터 제3호까지의 일반보호시설, 장애인보호시설, 특별지원 보호시설\n아. 「성매매방지 및 피해자보호 등에 관한 법률」 제9조제1항제1호ㆍ제2호 및 제4호의 일반 지원시설과 청소년 지원시설, 자립지원 공동생활시설"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«부양의무자» : LegalTerm .minorGuardians :=
  ⟨"부양의무자", "제2조제2호", "“부양의무자”란 보호시설에 있는 미성년자에 대하여 「민법」 제931조 및 제932조에 따라 후견인이 될 수 있는 사람을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조제1항. 국가나 지방자치단체가 설치ㆍ운영하는 보호시설에 있는 미성년 고아의 후견. -/
abbrev facilityHeadGuardian (publicFacility minor orphan headIsGuardian : Prop) : Prop :=
  publicFacility ∧ minor ∧ orphan → headIsGuardian

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조. 후견인의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

end KoreanLaw.MinorGuardians
