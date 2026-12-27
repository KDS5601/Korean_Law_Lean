import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국제연합 평화유지활동 참여에 관한 법률 -/

namespace KoreanLaw.Peacekeeping

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«국제연합 평화유지활동» : LegalTerm .peacekeeping :=
  ⟨"국제연합 평화유지활동", "제2조제1호", "“국제연합 평화유지활동”(이하 “평화유지활동”이라 한다)이란 국제연합의 안전보장이사회가 채택한 결의에 따라 국제연합 사무총장이 임명하는 사령관의 지휘하에 국제연합의 재정부담으로 특정 국가(또는 지역) 내에서 수행되는 평화협정 이행 지원, 정전 감시, 치안 및 안정 유지, 선거 지원, 인도적 구호, 복구ㆍ재건 및 개발 지원 등을 비롯한 제반 활동을 말한다. 다만, 개별 또는 집단의 국가가 국제연합의 승인을 받아 독립적으로 수행하는 평화유지 또는 그 밖의 군사적 활동은 포함하지 아니한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«파견부대» : LegalTerm .peacekeeping :=
  ⟨"파견부대", "제2조제2호", "“파견부대”란 평화유지활동에 참여하기 위하여 해외에 파견되는 국군부대(개인 단위로 활동하는 군인들의 결합이나 연합은 제외한다)를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«참여요원» : LegalTerm .peacekeeping :=
  ⟨"참여요원", "제2조제3호", "“참여요원”이란 평화유지활동에 참여하기 위하여 해외에 파견된 군인(파견부대에 속한 군인은 제외한다), 경찰, 그 밖의 공무원 또는 민간인을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«재해» : LegalTerm .peacekeeping :=
  ⟨"재해", "제2조제4호", "“재해”란 「재난 및 안전관리기본법」 제3조제1호에 따른 재난(테러행위를 포함한다)으로 인하여 발생하는 피해를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«물자협력» : LegalTerm .peacekeeping :=
  ⟨"물자협력", "제2조제5호", "“물자협력”이란 평화유지활동 및 그에 필수적으로 수반되는 업무와 파견부대의 안전보장, 파견부대 소속 군인 및 참여요원의 신변안전 보호, 사고예방 및 재해방지에 필요한 물자를 외국의 정부ㆍ군대에 지원ㆍ양도하거나 외국의 정부ㆍ군대로부터 지원받거나 양수하는 활동을 말한다."⟩

/-- 제16조제1항. 설치 선언. -/
def «설치».«평화유지활동 정책협의회» : Institution .peacekeeping :=
  ⟨"평화유지활동 정책협의회", "제16조제1항", .required, "평화유지활동에 관한 정부 정책의 효과적인 집행, 관계 부처 간의 협력 및 조정을 위하여 외교부에 평화유지활동 정책협의회(이하 “정책협의회”라 한다)를 둔다."⟩

/-- 제16조제3항. 설치 선언. -/
def «설치».«실무위원회» : Institution .peacekeeping :=
  ⟨"실무위원회", "제16조제3항", .required, "정책협의회에 관련 중앙행정기관의 고위공무원으로 구성되는 실무위원회를 두고, 외교부차관이 실무위원회의 장이 된다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제8조제3항. 정부의 파견연장 동의안 국회 제출 기한과 종료 결정 뒤 유엔 요청 예외. -/
abbrev deploymentExtension (unRequestAfterTerminationDecision sentTwoMonthsBeforeEnd : Prop) : Prop
    :=
  ¬unRequestAfterTerminationDecision → sentTwoMonthsBeforeEnd

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제3항. 국군부대 파견의 국회 동의 중 각 호의 결합(모두). -/
abbrev allItems6p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제6조제3항제2호. 국군부대 파견의 국회 동의 중 ‘1년 이내’. -/
abbrev bound6p3i2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제9조. 파견의 종료 중 각 호의 결합(어느 하나). -/
abbrev anyItem9 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조제1항. 국회에의 보고 등 중 ‘매년’의 주기. -/
abbrev annual11p1 (years : Nat) : Prop :=
  years = 1

/-- 제11조제2항. 국회에의 보고 등 중 ‘3개월 이내’. -/
abbrev bound11p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제11조제3항. 국회에의 보고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조제2항. 평화유지활동 정책협의회의 설치 및 운영 중 ‘10명 이내’. -/
abbrev bound16p2 (people : Nat) : Prop :=
  people ≤ 10

end KoreanLaw.Peacekeeping
