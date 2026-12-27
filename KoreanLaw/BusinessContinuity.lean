import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 재해경감을 위한 기업의 자율활동 지원에 관한 법률 -/

namespace KoreanLaw.BusinessContinuity

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«기업» : LegalTerm .businessContinuity :=
  ⟨"기업", "제2조제1호", "“기업”이란 영리를 목적으로 「상법」 제172조에 따라 법인설립등기를 마친 기업 또는 「소득세법」 제168조 및 「부가가치세법」 제8조에 따라 사업자등록을 한 기업을 말한다."⟩

/-- 제2조제1호의2. 정의 선언. -/
def «정의».«재난» : LegalTerm .businessContinuity :=
  ⟨"재난", "제2조제1호의2", "“재난”이란 「재난 및 안전관리 기본법」 제3조제1호에 따른 것을 말한다."⟩

/-- 제2조제1호의3. 정의 선언. -/
def «정의».«재해» : LegalTerm .businessContinuity :=
  ⟨"재해", "제2조제1호의3", "“재해”란 재난으로 인하여 발생하는 피해를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«재난관리» : LegalTerm .businessContinuity :=
  ⟨"재난관리", "제2조제2호", "“재난관리”란 재난의 예방ㆍ대비ㆍ대응 및 복구를 위하여 행하는 모든 활동을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«재해경감활동계획» : LegalTerm .businessContinuity :=
  ⟨"재해경감활동계획", "제2조제3호", "“재해경감활동계획”이란 기업이 재난으로부터 피해를 최소화하기 위하여 수립하는 전략계획, 경감계획, 사업연속성확보계획, 대응계획 및 복구계획을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«재난관리표준» : LegalTerm .businessContinuity :=
  ⟨"재난관리표준", "제2조제4호", "“재난관리표준”이란 기업의 재해경감활동계획 수립을 위하여 행정안전부장관이 작성ㆍ고시하는 표준을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«재해경감 우수기업» : LegalTerm .businessContinuity :=
  ⟨"재해경감 우수기업", "제2조제6호", "“재해경감 우수기업”이란 제7조에 따라 우수기업 인증서를 발급받은 기업을 말한다."⟩

/-- 제30조제1항. 설치 선언. -/
def «설치».«기업 재해경감협회» : Institution .businessContinuity :=
  ⟨"기업 재해경감협회", "제30조제1항", .optional, "기업의 재해경감활동에 관한 연구 및 정보교류의 활성화와 기업의 재해경감활동 능력 증진을 위하여 기업 재해경감협회(이하 “협회”라 한다)를 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제30조제3항. 협회의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제2항. 재난관리표준의 고시 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제6조의2제1항. 기업의 재해경감활동 등에 관한 통계자료의 요청 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6s2p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제8조제1항. 우수기업 인증의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제8조의3. 인증대행기관의 지정 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem8s3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조. 대행자 등록의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem14 (item3 item4 : Prop) : Prop :=
  item3 ∨ item4

/-- 제16조제2항. 대행업무의 휴업 또는 폐업 등 중 ‘10일 이내’. -/
abbrev bound16p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제17조제1항. 대행자의 등록취소 또는 영업정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제17조제1항제1호. 대행자의 등록취소 또는 영업정지 중 ‘6개월 이내’. -/
abbrev bound17p1i1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제17조제2항. 대행자의 등록취소 또는 영업정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제17조제2항. 대행자의 등록취소 또는 영업정지 중 ‘6개월 이내’. -/
abbrev bound17p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제17조제2항제1호. 대행자의 등록취소 또는 영업정지 중 ‘2회 이상’. -/
abbrev bound17p2i1 (times : Nat) : Prop :=
  times ≥ 2

/-- 제19조제4항. 가산점 부여 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제24조제1항. 재해경감활동 촉진을 위한 연구개발사업의 육성 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제25조. 기반시설 입주지원 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제31조의2제1항. 보고 및 검사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem31s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제34조제1항. 포상 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제35조제1항. 청문 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p1 (item1 item1s2 item2 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2

/-- 제35조의2. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem35s2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제36조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제36조제1항. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount36p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제37조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount37p1 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.BusinessContinuity
