import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 남북교류협력에 관한 법률 -/

namespace KoreanLaw.InterKoreanExchange

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«출입장소» : LegalTerm .interKoreanExchange :=
  ⟨"출입장소", "제2조제1호", "“출입장소”란 군사분계선 이북지역(이하 “북한”이라 한다)으로 가거나 북한으로부터 들어올 수 있는 군사분계선 이남지역(이하 “남한”이라 한다)의 항구, 비행장, 그 밖의 장소로서 대통령령으로 정하는 곳을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«교역» : LegalTerm .interKoreanExchange :=
  ⟨"교역", "제2조제2호", "“교역”이란 남한과 북한 간의 물품, 대통령령으로 정하는 용역 및 전자적 형태의 무체물(이하 “물품등”이라 한다)의 반출ㆍ반입을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«반출ㆍ반입» : LegalTerm .interKoreanExchange :=
  ⟨"반출ㆍ반입", "제2조제3호", "“반출ㆍ반입”이란 매매, 교환, 임대차, 사용대차, 증여, 사용 등을 목적으로 하는 남한과 북한 간의 물품등의 이동(단순히 제3국을 거치는 물품등의 이동을 포함한다. 이하 같다)을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«협력사업» : LegalTerm .interKoreanExchange :=
  ⟨"협력사업", "제2조제4호", "“협력사업”이란 남한과 북한의 주민(법인ㆍ단체를 포함한다)이 공동으로 하는 환경, 경제, 통계, 학술, 과학기술, 정보통신, 문화, 체육, 관광, 보건의료, 방역, 교통, 농림축산, 해양수산 등에 관한 모든 활동을 말한다."⟩

/-- 제4조. 설치 선언. -/
def «설치».«남북교류협력 추진협의회» : Institution .interKoreanExchange :=
  ⟨"남북교류협력 추진협의회", "제4조", .required, "남북교류ㆍ협력에 관한 정책을 협의ㆍ조정하고, 중요 사항을 심의ㆍ의결하기 위하여 통일부에 남북교류협력 추진협의회(이하 “협의회”라 한다)를 둔다."⟩

/-- 제8조제1항. 설치 선언. -/
def «설치».«실무위원회» : Institution .interKoreanExchange :=
  ⟨"실무위원회", "제8조제1항", .required, "협의회에는 협의회에 상정할 의안(議案)을 준비하고, 협의회의 위임을 받은 사무를 처리할 실무위원회를 둔다."⟩

/-- 제24조의2제2항. 설치 선언. -/
def «설치».«정책협의회» : Institution .interKoreanExchange :=
  ⟨"정책협의회", "제24조의2제2항", .required, "지방자치단체의 남북교류ㆍ협력을 증진하고, 관련 정책을 협의ㆍ조정하기 위하여 통일부에 지방자치단체 남북교류협력 정책협의회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제9조의2제1항. 남한 주민의 북한 주민 접촉 시 통일부장관 사전 신고와 대통령령상 부득이한 사유에 의한 사후 신고. -/
abbrev contactNotice (intendsContact unavoidable priorNotice laterNotice : Prop) : Prop :=
  intendsContact → priorNotice ∨ (unavoidable ∧ laterNotice)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 협의회의 구성 중 ‘25명 이내’. -/
abbrev bound5p1 (people : Nat) : Prop :=
  people ≤ 25

/-- 제5조제3항. 협의회의 구성 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제5조제3항. 협의회의 구성 중 ‘7명 이상’. -/
abbrev bound5p3 (people : Nat) : Prop :=
  people ≥ 7

/-- 제5조제3항. 협의회의 구성 중 ‘1명 이상’. -/
abbrev bound5p3n2 (people : Nat) : Prop :=
  people ≥ 1

/-- 제7조제2항. 협의회의 회의와 운영 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes7p2 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제9조제3항. 남북한 방문 중 ‘5년 이내’. -/
abbrev bound9p3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제9조제7항. 남북한 방문 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p7 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제9조제8항. 남북한 방문 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p8 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조의2제4항. 남북한 주민 접촉 중 ‘3년 이내’. -/
abbrev bound9s2p4 (years : Nat) : Prop :=
  years ≤ 3

/-- 제9조의2제4항. 남북한 주민 접촉 중 ‘5년 이내’. -/
abbrev bound9s2p4n2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제13조제5항. 반출ㆍ반입의 승인 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p5 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제15조제1항. 교역에 관한 조정명령 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제17조제1항. 협력사업의 승인 등 중 각 호의 결합(모두). -/
abbrev allItems17p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제17조제4항. 협력사업의 승인 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p4 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제17조제4항. 협력사업의 승인 등 중 ‘6개월 이내’. -/
abbrev bound17p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제18조제1항. 협력사업에 관한 조정명령 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제20조제2항. 수송장비의 운행 중 ‘5년 이내’. -/
abbrev bound20p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제20조제3항. 수송장비의 운행 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제27조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제27조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound27p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제27조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount27p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제27조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제27조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound27p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제27조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount27p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제28조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare28 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제28조의2제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem28s2p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제28조의2제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount28s2p1 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.InterKoreanExchange
