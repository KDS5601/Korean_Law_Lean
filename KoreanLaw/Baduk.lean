import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 바둑 진흥법 -/

namespace KoreanLaw.Baduk

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«바둑지도자» : LegalTerm .baduk :=
  ⟨"바둑지도자", "제2조제1호", "\"바둑지도자\"란 「국민체육진흥법」 제11조에 따른 바둑 종목의 체육지도자 자격이 부여된 사람을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«바둑전문기사» : LegalTerm .baduk :=
  ⟨"바둑전문기사", "제2조제2호", "\"바둑전문기사\"란 대통령령으로 정하는 바둑 실력 검증대회를 통과하여 바둑 전문가 집단의 바둑 경기에 참가할 자격을 부여받은 사람으로서 직업적으로 각종 바둑 활동에 종사하는 사람을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«바둑단체» : LegalTerm .baduk :=
  ⟨"바둑단체", "제2조제3호", "\"바둑단체\"란 바둑의 발전ㆍ교육ㆍ국제교류 등을 주된 목적으로 설립된 국제기구ㆍ법인 또는 단체를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«기보» : LegalTerm .baduk :=
  ⟨"기보", "제2조제4호", "\"기보\"란 일정한 양식에 따라 한 판의 바둑을 두어 나간 기록 또는 그 집합을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제7조제1항. 매년 바둑의 날. -/
abbrev badukDay (month day : Nat) : Prop :=
  month = 11 ∧ day = 5

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 바둑진흥기본계획의 수립ㆍ시행 등 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 바둑진흥기본계획의 수립ㆍ시행 등 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제6조제2항. 관계 기관과의 협조 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation6p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제7조제1항. 바둑의 날 중 ‘매년’의 주기. -/
abbrev annual7p1 (years : Nat) : Prop :=
  years = 1

/-- 제12조제3항. 바둑문화산업의 융합 및 연계 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation12p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

end KoreanLaw.Baduk
