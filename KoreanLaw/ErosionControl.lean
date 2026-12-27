import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 사방사업법 -/

namespace KoreanLaw.ErosionControl

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«황폐지» : LegalTerm .erosionControl :=
  ⟨"황폐지", "제2조제1호", "“황폐지”란 자연적 또는 인위적인 원인으로 산지(그 밖의 토지를 포함한다. 이하 같다)가 붕괴되거나 토석ㆍ나무 등의 유출 또는 모래의 날림 등이 발생하는 지역으로서 국토의 보전, 재해의 방지, 경관의 조성 또는 수원(水源)의 함양(涵養)을 위하여 복구공사가 필요한 지역을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«사방사업» : LegalTerm .erosionControl :=
  ⟨"사방사업", "제2조제2호", "“사방사업”이란 황폐지를 복구하거나 산지의 붕괴, 토석ㆍ나무 등의 유출 또는 모래의 날림 등을 방지 또는 예방하기 위하여 인공구조물을 설치하거나 식물을 파종ㆍ식재하는 사업 또는 이에 부수되는 경관의 조성이나 수원의 함양을 위한 사업을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«사방시설» : LegalTerm .erosionControl :=
  ⟨"사방시설", "제2조제3호", "“사방시설”이란 사방사업에 따라 설치된 인공구조물과 파종ㆍ식재된 식물(사방사업의 시행 전부터 사방사업의 시행지역에서 자라고 있는 식물을 포함한다)을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«사방지» : LegalTerm .erosionControl :=
  ⟨"사방지", "제2조제4호", "“사방지”란 사방사업을 시행하였거나 시행하기 위한 지역으로서 제4조에 따라 특별시장ㆍ광역시장ㆍ특별자치시장ㆍ도지사ㆍ특별자치도지사(이하 “시ㆍ도지사”라 한다) 또는 지방산림청장이 지정ㆍ고시한 지역을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«산사태» : LegalTerm .erosionControl :=
  ⟨"산사태", "제2조제5호", "“산사태”란 자연적 또는 인위적인 원인으로 산지가 일시에 붕괴되는 것을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«토석류» : LegalTerm .erosionControl :=
  ⟨"토석류", "제2조제6호", "“토석류”(土石流)란 산지 또는 계곡에서 토석ㆍ나무 등이 물과 섞여 빠른 속도로 유출되는 것을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제21조. 제20조제1항제2호부터 제4호까지 사업을 위한 사방지 지정해제 시 관리자에게 변상할 비용과 예외. -/
abbrev repayment (seekingRelease prescribedException projectCost otherCosts : Prop) : Prop :=
  seekingRelease ∧ ¬prescribedException → projectCost ∧ otherCosts

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조의2제1항. 사방사업 기본계획 등 중 ‘5년마다’. -/
abbrev cycle3s2p1 (years : Nat) : Prop :=
  years = 5

/-- 제3조의2제4항. 사방사업 기본계획 등 중 ‘5년마다’. -/
abbrev cycle3s2p4 (years : Nat) : Prop :=
  years = 5

/-- 제3조의3제1항. 황폐지 실태에 대한 조사 중 ‘5년마다’. -/
abbrev cycle3s3p1 (years : Nat) : Prop :=
  years = 5

/-- 제3조의3제3항. 황폐지 실태에 대한 조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation3s3p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제6조의2제2항. 사방댐의 유지ㆍ관리 등을 위한 데이터베이스의 구축 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제9조제3항. 공무원의 조사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조제2항. 사방지에서의 행위 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제20조제1항. 사방지의 지정해제 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제27조. 벌칙 중 ‘5년 이하’. -/
abbrev bound27 (years : Nat) : Prop :=
  years ≤ 5

/-- 제27조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount27 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제28조. 벌칙 중 ‘1년 이하’. -/
abbrev bound28 (years : Nat) : Prop :=
  years ≤ 1

/-- 제28조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount28 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.ErosionControl
