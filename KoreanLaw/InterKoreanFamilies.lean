import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 남북 주민 사이의 가족관계와 상속 등에 관한 특례법 -/

namespace KoreanLaw.InterKoreanFamilies

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제3조제1호. 정의 선언. -/
def «정의».«남한» : LegalTerm .interKoreanFamilies :=
  ⟨"남한", "제3조제1호", "\"남한\"이란 군사분계선 이남지역을 말하고, \"북한\"이란 군사분계선 이북지역을 말한다."⟩

/-- 제3조제2호. 정의 선언. -/
def «정의».«남한주민» : LegalTerm .interKoreanFamilies :=
  ⟨"남한주민", "제3조제2호", "\"남한주민\"이란 남한지역에 거주하는 주민을 말하고, \"북한주민\"이란 북한지역에 거주하는 주민을 말한다."⟩

/-- 제3조제3호. 정의 선언. -/
def «정의».«분단의 종료» : LegalTerm .interKoreanFamilies :=
  ⟨"분단의 종료", "제3조제3호", "\"분단의 종료\"란 남북한이 법률적 또는 사실적으로 하나의 국가체제를 형성한 상태를 말한다."⟩

/-- 제3조제4호. 정의 선언. -/
def «정의».«자유로운 왕래» : LegalTerm .interKoreanFamilies :=
  ⟨"자유로운 왕래", "제3조제4호", "\"자유로운 왕래\"란 남북한 사이에 서신과 통신의 왕래가 완전히 자유롭게 허용되고, 상호 방문에 있어 외국에 비하여 특별한 제한이 없어진 경우를 말한다."⟩

/-- 제3조제5호. 정의 선언. -/
def «정의».«남북이산» : LegalTerm .interKoreanFamilies :=
  ⟨"남북이산", "제3조제5호", "\"남북이산\"이란 그 사유와 경위를 불문하고 가족이 남한과 북한으로 흩어져 있는 것을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조제2항. 제1항의 사유로 생긴 중혼을 이유로 한 취소청구 제한과 후혼 당사자의 합의 예외. -/
abbrev annulmentBar (coveredBigamy agreedByBoth : Prop) : Prop :=
  coveredBigamy ∧ ¬agreedByBoth

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제13조제1항. 재산관리인의 선임 등 중 ‘1개월 이내’. -/
abbrev bound13p1 (months : Nat) : Prop :=
  months ≤ 1

/-- 제13조제5항. 재산관리인의 선임 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제16조. 재산관리인의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem16 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제17조제1항. 재산관리인의 신고의무 등 중 ‘1개월 이내’. -/
abbrev bound17p1 (months : Nat) : Prop :=
  months ≤ 1

/-- 제17조제2항. 재산관리인의 신고의무 등 중 ‘1개월 이내’. -/
abbrev bound17p2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제19조제2항. 북한주민의 직접 사용·관리 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조제5항. 북한주민의 직접 사용·관리 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제20조제1항. 협조 요청 등 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation20p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제22조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제22조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound22p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제22조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount22p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제22조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제22조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound22p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제22조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount22p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제23조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제23조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount23p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.InterKoreanFamilies
