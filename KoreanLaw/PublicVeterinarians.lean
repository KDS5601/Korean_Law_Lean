import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 공중방역수의사에 관한 법률 -/

namespace KoreanLaw.PublicVeterinarians

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«공중방역수의사» : LegalTerm .publicVeterinarians :=
  ⟨"공중방역수의사", "제2조제1호", "“공중방역수의사”란 가축방역업무에 종사하기 위하여 「병역법」 제34조의7에 따라 공중방역수의사에 편입된 수의사로서 농림축산식품부장관으로부터 가축방역업무에 종사할 것을 명령받은 사람을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«가축방역업무» : LegalTerm .publicVeterinarians :=
  ⟨"가축방역업무", "제2조제2호", "“가축방역업무”라 함은 가축방역기관에서 「가축전염병예방법」 및 「축산물위생관리법」의 규정에 따라 행하는 가축방역ㆍ동물검역 및 축산물위생관리업무를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«가축방역기관» : LegalTerm .publicVeterinarians :=
  ⟨"가축방역기관", "제2조제3호", "“가축방역기관”이라 함은 대통령령으로 정하는 국가검역ㆍ검사기관(이하 “국가검역ㆍ검사기관”이라 한다) 및 지방자치단체와 지방자치단체에 소속되어 가축방역업무를 수행하는 기관을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제15조. 국가검역·검사기관장과 시도지사의 근무상황·실적 평가 및 반기 종료 후 농림축산식품부장관 보고. -/
abbrev assessment (serviceAssessed performanceAssessed reported : Prop) (monthsAfterHalfYear : Nat)
    : Prop :=
  serviceAssessed ∧ performanceAssessed ∧ reported ∧ monthsAfterHalfYear ≤ 1

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조의2제3항. 공중방역수의사의 수급관리 및 실태조사 중 ‘3년마다’. -/
abbrev cycle4s2p3 (years : Nat) : Prop :=
  years = 3

/-- 제5조제1항. 명단통보 등 중 ‘매년’의 주기. -/
abbrev annual5p1 (years : Nat) : Prop :=
  years = 1

/-- 제11조제2항. 공중방역수의사의 복무 중 ‘7일 이내’. -/
abbrev bound11p2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제11조제3항. 공중방역수의사의 복무 중 ‘7일 이내’. -/
abbrev bound11p3 (days : Nat) : Prop :=
  days ≤ 7

/-- 제11조제4항. 공중방역수의사의 복무 중 ‘1개월 이상’. -/
abbrev bound11p4 (months : Nat) : Prop :=
  months ≥ 1

/-- 제12조제1항. 신분상실 및 박탈 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조제2항. 신분상실 및 박탈 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제12조제2항제2호. 신분상실 및 박탈 중 ‘8일 이상’. -/
abbrev bound12p2i2 (days : Nat) : Prop :=
  days ≥ 8

/-- 제12조제2항제3호. 신분상실 및 박탈 중 ‘8일 이상’. -/
abbrev bound12p2i3 (days : Nat) : Prop :=
  days ≥ 8

/-- 제12조제2항제4호. 신분상실 및 박탈 중 ‘1년 이내’. -/
abbrev bound12p2i4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제14조. 직무위반보고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제15조. 근무상황 평가보고 중 ‘1개월 이내’. -/
abbrev bound15 (months : Nat) : Prop :=
  months ≤ 1

/-- 제16조제3항. 보수 등 중 ‘매년’의 주기. -/
abbrev annual16p3 (years : Nat) : Prop :=
  years = 1

/-- 제16조제4항. 보수 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation16p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

end KoreanLaw.PublicVeterinarians
