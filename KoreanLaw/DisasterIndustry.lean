import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 재난안전산업 진흥법 -/

namespace KoreanLaw.DisasterIndustry

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«재난안전산업» : LegalTerm .disasterIndustry :=
  ⟨"재난안전산업", "제2조제1호", "“재난안전산업”이란 「재난 및 안전관리 기본법」 제3조제1호에 따른 재난이나 그 밖의 각종 사고로부터 사람의 생명ㆍ신체 및 재산을 보호하기 위하여 기술ㆍ장비ㆍ시설ㆍ제품 등을 개발ㆍ생산ㆍ유통하거나 이에 관련된 서비스를 제공하는 산업을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«재난안전기술» : LegalTerm .disasterIndustry :=
  ⟨"재난안전기술", "제2조제2호", "“재난안전기술”이란 「재난 및 안전관리 기본법」 제3조제3호에 따른 재난관리 및 같은 조 제4호에 따른 안전관리에 관한 각종 기술을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«재난안전제품» : LegalTerm .disasterIndustry :=
  ⟨"재난안전제품", "제2조제3호", "“재난안전제품”이란 재난안전기술을 이용한 각종 제품을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«재난안전사업자» : LegalTerm .disasterIndustry :=
  ⟨"재난안전사업자", "제2조제4호", "“재난안전사업자”란 재난안전산업과 관련된 경제활동을 영위하는 자를 말한다."⟩

/-- 제22조제1항. 설치 선언. -/
def «설치».«재난안전산업협회» : Institution .disasterIndustry :=
  ⟨"재난안전산업협회", "제22조제1항", .optional, "재난안전사업자는 재난안전산업의 건전한 발전과 재난안전사업자의 공동이익을 도모하기 위하여 재난안전산업협회(이하 “협회”라 한다)를 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 행정안전부장관의 중앙안전관리위원회 심의를 거친 재난안전산업 진흥 기본계획 수립 주기. -/
abbrev basicPlan (reviewed established : Prop) (intervalYears : Nat) : Prop :=
  reviewed ∧ established ∧ intervalYears = 5

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제5조제3항. 기본계획의 수립 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제6조제1항. 시행계획의 수립 중 ‘매년’의 주기. -/
abbrev annual6p1 (years : Nat) : Prop :=
  years = 1

/-- 제8조제2항. 재난안전산업 실태조사 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation8p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제10조제4항. 재난안전산업 전문인력의 양성 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제12조제2항. 국제협력 및 해외시장 진출 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조제4항. 재난안전산업진흥 시설 및 단지의 지정ㆍ조성 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조제1항. 신기술 지정 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제18조제1항. 인증의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제23조. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem23 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제25조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem25 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제28조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem28 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount28 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제29조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare29 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

end KoreanLaw.DisasterIndustry
