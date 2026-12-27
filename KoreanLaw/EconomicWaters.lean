import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 배타적 경제수역 및 대륙붕에 관한 법률 -/

namespace KoreanLaw.EconomicWaters

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제5조제2항. 정의 선언. -/
def «정의».«중간선» : LegalTerm .economicWaters :=
  ⟨"중간선", "제5조제2항", "제3조에 따른 대한민국의 배타적 경제수역에서의 권리는 대한민국과 관계국 간에 별도의 합의가 없는 경우 대한민국과 관계국의 중간선 바깥쪽 수역에서는 행사하지 아니한다. 이 경우 \"중간선\"이란 그 선상(線上)의 각 점으로부터 대한민국의 기선상의 가장 가까운 점까지의 직선거리와 관계국의 기선상의 가장 가까운 점까지의 직선거리가 같게 되는 선을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제2조제1항. 협약상 기선 바깥쪽 거리와 대한민국 영해 제외에 따른 기본 범위. -/
abbrev economicZone (seaward territorial : Prop) (nauticalMiles : Nat) : Prop :=
  seaward ∧ nauticalMiles ≤ 200 ∧ ¬territorial

end KoreanLaw.EconomicWaters
