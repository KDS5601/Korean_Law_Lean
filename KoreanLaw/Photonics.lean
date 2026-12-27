import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 광융합기술 개발 및 기반조성 지원에 관한 법률 -/

namespace KoreanLaw.Photonics

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«광융합기술» : LegalTerm .photonics :=
  ⟨"광융합기술", "제2조", "이 법에서 사용하는 \"광융합기술\"이란 빛의 에너지ㆍ파동성ㆍ입자성 등 빛이 가지고 있는 성질을 제어 및 활용하는 광기술과 전자ㆍ기계ㆍ통신 등의 다른 분야 기술을 융합하여 새로운 제품을 개발하거나 성능을 고도화하는 기술을 말한다."⟩

/-- 제6조제1항. 설치 선언. -/
def «설치».«광융합기술 정책협의회» : Institution .photonics :=
  ⟨"광융합기술 정책협의회", "제6조제1항", .optional, "광융합기술의 진흥 및 기반조성 지원, 발전계획의 수립 등에 관한 중요 사항을 협의하기 위하여 산업통상부에 광융합기술 정책협의회(이하 \"정책협의회\"라 한다)를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제16조제1항. 감독상 필요 인정 시 산업통상부장관의 전담기관 보고·자료제출 명령과 소속 공무원 현장·서류 검사 재량. -/
abbrev supervision (necessary mayOrderReport mayDemandRecords mayInspect : Prop) : Prop :=
  necessary → mayOrderReport ∧ mayDemandRecords ∧ mayInspect

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제2항. 광융합기술 종합발전계획의 수립ㆍ시행 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제7조제2항. 실태조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation7p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제12조제4항. 전담기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

end KoreanLaw.Photonics
