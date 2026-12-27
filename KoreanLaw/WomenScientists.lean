import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 여성과학기술인 육성 및 지원에 관한 법률 -/

namespace KoreanLaw.WomenScientists

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«여성과학기술인» : LegalTerm .womenScientists :=
  ⟨"여성과학기술인", "제2조", "이 법에서 “여성과학기술인”이란 이학(理學)ㆍ공학(이하“이공계”라 한다) 분야의 연구직ㆍ기술직 또는 관련 직종에 종사하고 있거나 종사하려는 여성으로서 대통령령으로 정하는 사람을 말한다."⟩

/-- 제12조제2항. 설치 선언. -/
def «설치».«특별위원회» : Institution .womenScientists :=
  ⟨"특별위원회", "제12조제2항", .optional, "제1항에 따른 공공기관의 장은 담당관의 업무 지원 및 점검을 위하여 필요한 경우에는 전문위원회 또는 특별위원회를 둘 수 있다."⟩

/-- 제12조제2항. 설치 선언. -/
def «설치».«전문위원회» : Institution .womenScientists :=
  ⟨"전문위원회", "제12조제2항", .optional, "제1항에 따른 공공기관의 장은 담당관의 업무 지원 및 점검을 위하여 필요한 경우에는 전문위원회 또는 특별위원회를 둘 수 있다."⟩

/-- 제14조의2제1항. 설치 선언. -/
def «설치».«한국여성과학기술인육성재단» : Institution .womenScientists :=
  ⟨"한국여성과학기술인육성재단", "제14조의2제1항", .required, "과학기술정보통신부장관은 여성과학기술인의 육성ㆍ지원을 위하여 한국여성과학기술인육성재단(이하 “재단”이라 한다)을 설립한다."⟩

/-- 제14조의2제5항. 설치 선언. -/
def «설치».«지역지원센터» : Institution .womenScientists :=
  ⟨"지역지원센터", "제14조의2제5항", .optional, "시ㆍ도지사는 재단의 업무 수행을 지원하기 위하여 한국여성과학기술인 지역지원센터(이하 “지역지원센터”라 한다)를 설치할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제14조의2제6항. 재단 및 지역지원센터 이외의 자가 한국여성과학기술인육성재단 및 한국여성과학기술인 지역지원센터 또는 유사 명칭을 사용하는 금지행위. -/
abbrev reservedName (entitledEntity usesExact usesSimilar : Prop) : Prop :=
  ¬entitledEntity ∧ (usesExact ∨ usesSimilar)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제3항. 기본계획 중 각 호의 결합(모두). -/
abbrev allItems4p3 (item1 item2 item3 item4s2 item4s3 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4s2 ∧ item4s3 ∧ item5 ∧ item6

/-- 제6조제1항. 실태 조사 중 ‘매년’의 주기. -/
abbrev annual6p1 (years : Nat) : Prop :=
  years = 1

/-- 제8조제1항. 이공계대학등의 여학생 비율의 적정 유지 등 중 ‘매년’의 주기. -/
abbrev annual8p1 (years : Nat) : Prop :=
  years = 1

/-- 제11조제4항. 적극적 조치 중 ‘매년’의 주기. -/
abbrev annual11p4 (years : Nat) : Prop :=
  years = 1

/-- 제13조의3제2항. 우수사례의 발굴ㆍ확산 중 ‘매년’의 주기. -/
abbrev annual13s3p2 (years : Nat) : Prop :=
  years = 1

/-- 제17조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount17p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.WomenScientists
