import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 화재로 인한 재해보상과 보험가입에 관한 법률 -/

namespace KoreanLaw.FireInsurance

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«손해보험회사» : LegalTerm .fireInsurance :=
  ⟨"손해보험회사", "제2조제1호", "“손해보험회사”란 「보험업법」 제4조에 따른 화재보험업의 허가를 받은 자를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«특약부화재보험» : LegalTerm .fireInsurance :=
  ⟨"특약부화재보험", "제2조제2호", "“특약부화재보험”이란 화재로 인한 건물의 손해와 제4조제1항에 따른 손해배상책임을 담보하는 보험을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«특수건물» : LegalTerm .fireInsurance :=
  ⟨"특수건물", "제2조제3호", "“특수건물”이란 국유건물ㆍ공유건물ㆍ교육시설ㆍ백화점ㆍ시장ㆍ의료시설ㆍ흥행장ㆍ숙박업소ㆍ다중이용업소ㆍ운수시설ㆍ공장ㆍ공동주택과 그 밖에 여러 사람이 출입 또는 근무하거나 거주하는 건물로서 화재의 위험이나 건물의 면적 등을 고려하여 대통령령으로 정하는 건물을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«소방시설» : LegalTerm .fireInsurance :=
  ⟨"소방시설", "제2조제4호", "“소방시설”이란 「소방시설 설치 및 관리에 관한 법률」 제2조제2호에 따른 소방시설등, 「건축법」 제49조에 따른 피난시설, 그 밖에 소방 관련 시설로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제11조. 설치 선언. -/
def «설치».«한국화재보험협회» : Institution .fireInsurance :=
  ⟨"한국화재보험협회", "제11조", .required, "손해보험회사는 대통령령으로 정하는 바에 따라 금융위원회의 허가를 받아 화재예방 및 소방시설에 대한 안전점검과 이에 관한 연구ㆍ계몽 등을 그 업무로 하는 한국화재보험협회(이하 “협회”라 한다)를 설립하여야 한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제17조. 협회의 안전점검 결과 화재예방·대응 필요 인정 시 관계 행정기관에 소방시설 개선 조치 요청. -/
abbrev improvement (inspection showsNeed requested : Prop) : Prop :=
  inspection ∧ showsNeed → requested

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제4항. 보험 가입의 의무 중 ‘30일 이내’. -/
abbrev bound5p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제5조제5항. 보험 가입의 의무 중 ‘매년’의 주기. -/
abbrev annual5p5 (years : Nat) : Prop :=
  years = 1

/-- 제6조. 외국인 등의 소유 건물에 대한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem6 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제20조제3항. 임원 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제23조. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount23 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제24조. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount24 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.FireInsurance
