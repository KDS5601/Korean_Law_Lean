import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 한국인 원자폭탄 피해자 지원을 위한 특별법 -/

namespace KoreanLaw.AtomicBombSurvivors

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«피해자» : LegalTerm .atomicBombSurvivors :=
  ⟨"피해자", "제2조", "이 법에서 “피해자”란 1945년에 일본의 히로시마와 나가사키에 투하된 원자폭탄과 관련한 다음 각 호의 어느 하나에 해당하는 사람을 말한다.\n1. 원자폭탄이 투하된 때 일본의 히로시마 지역, 나가사키 지역에 있었던 사람\n2. 원자폭탄이 투하된 때부터 2주 이내에 투하 중심지역 3.5킬로미터 이내에 있었던 사람\n3. 원자폭탄이 투하된 때 또는 그 후에 사체 처리 및 구호에 종사하는 등의 사유로 원자폭탄으로 인한 방사능의 영향을 받은 사람\n4. 제1호부터 제3호까지의 사유에 해당하는 사람이 당시에 임신 중인 태아\n5. 「대한적십자사 조직법」에 따른 대한적십자사에 원자폭탄 피해자로 등록되어 대한민국 정부로부터 진료비 또는 진료보조비를 지급받은 사람"⟩

/-- 제3조제1항. 설치 선언. -/
def «설치».«한국인원자폭탄피해자지원협의회» : Institution .atomicBombSurvivors :=
  ⟨"한국인원자폭탄피해자지원협의회", "제3조제1항", .optional, "보건복지부장관은 피해자 실태조사와 피해자 지원에 관한 다음 각 호의 사항을 협의하기 위하여 필요한 경우 한국인원자폭탄피해자지원협의회(이하 “협의회”라 한다)를 구성ㆍ운영할 수 있다.\n1. 피해자에 대한 국내외 관련 자료의 수집 및 분석\n2. 피해자의 심사ㆍ결정\n3. 의료지원금의 지급\n4. 피해실태조사보고서 작성\n5. 피해자와 유족의 피해신고 접수 및 등록에 관한 사항\n6. 피해신고에 대한 조사\n7. 그 밖에 피해자 실태조사 및 피해자 지원을 위하여 대통령령으로 정하는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제13조제1항. 등록 피해자 무료 정기검진과 정밀검사 요건. -/
abbrev examinations (registered freeAnnualExam necessaryByDoctor freeDetailedExam detailedExam :
    Prop) (count : Nat) : Prop :=
  (registered → count = 1 ∧ freeAnnualExam ∧ (necessaryByDoctor → freeDetailedExam)) ∧ (detailedExam → necessaryByDoctor)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조. 정의 중 각 호의 결합(어느 하나). -/
abbrev anyItem2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제2조제2호. 정의 중 ‘2주 이내’. -/
abbrev bound2i2 (weeks : Nat) : Prop :=
  weeks ≤ 2

/-- 제10조제1항. 변동신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제10조제2항. 변동신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조제2항. 의료지원의 종류 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제16조제1항. 의료지원금의 환수 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

end KoreanLaw.AtomicBombSurvivors
