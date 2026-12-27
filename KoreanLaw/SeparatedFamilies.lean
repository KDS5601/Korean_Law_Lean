import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 남북 이산가족 생사확인 및 교류 촉진에 관한 법률 -/

namespace KoreanLaw.SeparatedFamilies

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«남북 이산가족» : LegalTerm .separatedFamilies :=
  ⟨"남북 이산가족", "제2조제1호", "\"남북 이산가족\"이란 이산의 사유와 경위를 불문하고, 현재 군사분계선 이남지역(이하 \"남한\"이라 한다)과 군사분계선 이북지역(이하 \"북한\"이라 한다)으로 흩어져 있는 8촌 이내의 친척ㆍ인척 및 배우자 또는 배우자이었던 자를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«남북 이산가족 교류» : LegalTerm .separatedFamilies :=
  ⟨"남북 이산가족 교류", "제2조제2호", "\"남북 이산가족 교류\"란 서신ㆍ전화ㆍ통신ㆍ방문ㆍ재회ㆍ재결합 등 방법을 불문하고 남북 이산가족 사이에 이루어지는 모든 접촉 및 접촉을 위한 활동을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«영상편지» : LegalTerm .separatedFamilies :=
  ⟨"영상편지", "제2조제3호", "\"영상편지\"란 남한의 이산가족이 북한의 이산가족에게 전달할 내용을 영상녹화장치로 녹화(녹음이 포함된 것을 말한다)한 영상을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조. 남북 이산가족에 관한 이 법의 우선 적용 범위. -/
abbrev priority (separatedFamily otherSpecialLaw : Prop) : Prop :=
  separatedFamily ∧ ¬otherSpecialLaw

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 남북 이산가족 교류촉진 기본계획 중 ‘3년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 3

/-- 제5조제2항. 남북 이산가족 교류촉진 기본계획 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제5조제3항. 남북 이산가족 교류촉진 기본계획 중 ‘매년’의 주기. -/
abbrev annual5p3 (years : Nat) : Prop :=
  years = 1

/-- 제12조의2제1항. 이산가족의 날 중 ‘매년’의 주기. -/
abbrev annual12s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제15조. 관계 부처의 협조 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation15 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제16조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem16 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조. 벌칙 중 ‘3년 이하’. -/
abbrev bound16 (years : Nat) : Prop :=
  years ≤ 3

/-- 제16조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount16 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제17조. 벌칙 중 ‘3년 이하’. -/
abbrev bound17 (years : Nat) : Prop :=
  years ≤ 3

end KoreanLaw.SeparatedFamilies
