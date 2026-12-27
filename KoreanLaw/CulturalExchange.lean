import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국제문화교류 진흥법 -/

namespace KoreanLaw.CulturalExchange

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«국제문화교류» : LegalTerm .culturalExchange :=
  ⟨"국제문화교류", "제2조", "이 법에서 \"국제문화교류\"란 다음 각 호의 법률에 따른 문화, 예술, 관광, 체육 등의 관련 분야에서 국가 간 상호 문화(예술, 관광, 체육 등을 포함하는 넓은 의미의 문화를 말한다)에 대한 이해를 증진하기 위하여 수행하는 국제적 협력 및 활동을 말한다.\n1. 「문화기본법」\n2. 「문화산업진흥 기본법」\n3. 「영상진흥기본법」\n4. 「국어기본법」\n5. 「문화예술진흥법」\n6. 「콘텐츠산업 진흥법」\n7. 「영화 및 비디오물의 진흥에 관한 법률」\n8. 「출판문화산업 진흥법」\n9. 「인쇄문화산업 진흥법」\n10. 「공예문화산업 진흥법」\n11. 「박물관 및 미술관 진흥법」\n12. 「문학진흥법」\n13. 「인문학 및 인문정신문화의 진흥에 관한 법률」\n14. 「관광진흥법」\n15. 「대중문화예술산업발전법」\n16. 「문화예술교육 지원법」\n17. 「도서관법」\n18. 「아시아문화중심도시 조성에 관한 특별법」\n19. 「문화다양성의 보호와 증진에 관한 법률」\n20. 「스포츠산업 진흥법」\n21. 「국민체육진흥법」\n22. 「태권도 진흥 및 태권도공원 조성 등에 관한 법률」"⟩

/-- 제8조제1항. 설치 선언. -/
def «설치».«지역국제문화교류협의회» : Institution .culturalExchange :=
  ⟨"지역국제문화교류협의회", "제8조제1항", .optional, "시ㆍ도지사는 관할 지역의 국제문화교류 진흥에 관한 협의를 위하여 지역국제문화교류협의회(이하 이 조에서 \"지역협의회\"라 한다)를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제8조제4항. 지역협의회 위원장 직위와 부시장·부지사가 복수인 경우 시도지사의 지명. -/
abbrev regionalChair (deputyMayorOrGovernor designatedByGovernor : Prop) (deputies : Nat) : Prop :=
  deputyMayorOrGovernor ∧ (deputies ≥ 2 → designatedByGovernor)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 국제문화교류 진흥 종합계획의 수립 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 국제문화교류 진흥 종합계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제6조제1항. 국제문화교류 진흥 시행계획의 수립ㆍ시행 중 ‘매년’의 주기. -/
abbrev annual6p1 (years : Nat) : Prop :=
  years = 1

/-- 제7조제1항. 국제문화교류 진흥 지역계획의 수립ㆍ시행 중 ‘매년’의 주기. -/
abbrev annual7p1 (years : Nat) : Prop :=
  years = 1

/-- 제7조제2항. 국제문화교류 진흥 지역계획의 수립ㆍ시행 중 ‘매년’의 주기. -/
abbrev annual7p2 (years : Nat) : Prop :=
  years = 1

/-- 제8조제3항. 지역국제문화교류협의회의 설치ㆍ운영 중 ‘20명 이내’. -/
abbrev bound8p3 (people : Nat) : Prop :=
  people ≤ 20

/-- 제8조제4항. 지역국제문화교류협의회의 설치ㆍ운영 중 ‘2명 이상’. -/
abbrev bound8p4 (people : Nat) : Prop :=
  people ≥ 2

/-- 제12조제3항. 전담기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조. 관계 기관 등의 협조 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation15 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

end KoreanLaw.CulturalExchange
