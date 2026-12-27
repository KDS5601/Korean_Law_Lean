import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 고려인동포 합법적 체류자격 취득 및 정착 지원을 위한 특별법 -/

namespace KoreanLaw.Koryoin

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«고려인동포» : LegalTerm .koryoin :=
  ⟨"고려인동포", "제2조", "이 법에서 \"고려인동포\"란 1860년 무렵부터 1945년 8월 15일까지의 시기에 농업이민, 항일독립운동, 강제동원 등으로 러시아 및 구소련 지역으로 이주한 자 및 「민법」 제777조에 따른 그 친족으로 현재 해당 지역에 거주하고 있는 자를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조. 제6조의 지원사업 등 추진현황 보고서를 매년 정기국회 개회 전에 국회에 제출할 의무. -/
abbrev annualReport (everyYear beforeSession sentToAssembly : Prop) : Prop :=
  everyYear ∧ beforeSession ∧ sentToAssembly

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조. 국회에 대한 보고 중 ‘매년’의 주기. -/
abbrev annual5 (years : Nat) : Prop :=
  years = 1

end KoreanLaw.Koryoin
