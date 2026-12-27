import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 스포츠기본법 -/

namespace KoreanLaw.Sports

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제3조제1호. 정의 선언. -/
def «정의».«스포츠» : LegalTerm .sports :=
  ⟨"스포츠", "제3조제1호", "“스포츠”란 건강한 신체를 기르고 건전한 정신을 함양하며 질 높은 삶을 위하여 자발적으로 행하는 신체활동을 기반으로 하는 사회문화적 행태를 말하며, 「국민체육진흥법」 제2조제1호에 따른 체육을 포함한다."⟩

/-- 제3조제2호. 정의 선언. -/
def «정의».«전문스포츠» : LegalTerm .sports :=
  ⟨"전문스포츠", "제3조제2호", "“전문스포츠”란 「국민체육진흥법」 제2조제4호에 따른 선수(이하 “선수”라 한다)가 행하는 스포츠 활동을 말한다."⟩

/-- 제3조제3호. 정의 선언. -/
def «정의».«생활스포츠» : LegalTerm .sports :=
  ⟨"생활스포츠", "제3조제3호", "“생활스포츠”란 건강과 체력 증진을 위하여 행하는 자발적이고 일상적인 스포츠 활동을 말한다."⟩

/-- 제3조제4호. 정의 선언. -/
def «정의».«장애인스포츠» : LegalTerm .sports :=
  ⟨"장애인스포츠", "제3조제4호", "“장애인스포츠”란 장애인이 참여하는 스포츠 활동(생활스포츠와 전문스포츠를 포함한다)을 말한다."⟩

/-- 제3조제5호. 정의 선언. -/
def «정의».«학교스포츠» : LegalTerm .sports :=
  ⟨"학교스포츠", "제3조제5호", "“학교스포츠”란 학교(「유아교육법」 제2조제2호에 따른 유치원, 「초ㆍ중등교육법」 제2조 및 「고등교육법」 제2조에 따른 학교를 말한다. 이하 같다)에서 이루어지는 스포츠 활동(학교과정 외의 스포츠 활동과 「국민체육진흥법」 제2조제8호에 따른 운동경기부의 스포츠 활동을 포함한다)을 말한다."⟩

/-- 제3조제6호. 정의 선언. -/
def «정의».«스포츠산업» : LegalTerm .sports :=
  ⟨"스포츠산업", "제3조제6호", "“스포츠산업”이란 스포츠와 관련된 재화와 서비스를 통하여 부가가치를 창출하는 산업을 말한다."⟩

/-- 제3조제7호. 정의 선언. -/
def «정의».«스포츠클럽» : LegalTerm .sports :=
  ⟨"스포츠클럽", "제3조제7호", "“스포츠클럽”이란 회원의 정기적인 체육활동을 위하여 「스포츠클럽법」 제6조에 따라 등록을 하고 지역사회의 체육활동 진흥을 위하여 운영되는 법인 또는 단체를 말한다."⟩

/-- 제9조제1항. 설치 선언. -/
def «설치».«국가스포츠정책위원회» : Institution .sports :=
  ⟨"국가스포츠정책위원회", "제9조제1항", .required, "국민의 스포츠권 보장과 주요 시책의 평가ㆍ점검, 기본계획의 수립ㆍ조정, 국제경기대회 개최와 관련된 주요 정책의 수립ㆍ조정 등에 관한 사항을 심의ㆍ의결하고 스포츠 관련 정책을 총괄 조정하기 위하여 국무총리 소속으로 국가스포츠정책위원회(이하 “정책위원회”라 한다)를 둔다."⟩

/-- 제9조제2항. 설치 선언. -/
def «설치».«국제경기대회지원실무위원회» : Institution .sports :=
  ⟨"국제경기대회지원실무위원회", "제9조제2항", .required, "국제경기대회와 관련된 안건을 검토하고 정책위원회에서 위임한 사항을 처리하기 위하여 정책위원회에 국제경기대회지원실무위원회를 둔다. 이 경우 국제경기대회지원실무위원회의 위원장은 문화체육관광부차관이 된다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조. 국민의 권리. -/
abbrev sportsRight (citizen nondiscrimination freeParticipationRight enjoymentRight : Prop) : Prop :=
  citizen → nondiscrimination ∧ freeParticipationRight ∧ enjoymentRight

/-- 제5조제1항. 국가와 지방자치단체의 책무. -/
abbrev policy (state adopted implemented fundingEffort efficientManagementEffort : Prop) : Prop :=
  state → adopted ∧ implemented ∧ fundingEffort ∧ efficientManagementEffort

/-- 제8조제1항. 스포츠 진흥 기본계획의 수립 등 중 수치 기준 ‘5년마다’. -/
abbrev bound8p1 (years : Nat) : Prop := years = 5

/-- 제8조제2항. 스포츠 진흥 기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev items8p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12 ∧ item13 ∧ item14

/-- 제8조제4항. 스포츠 진흥 기본계획의 수립 등 중 주기 ‘매년’. -/
def intervalYears8p4 : Nat := 1

end KoreanLaw.Sports
