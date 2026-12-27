import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 디엔에이신원확인정보의 이용 및 보호에 관한 법률 -/

namespace KoreanLaw.ForensicDNA

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«디엔에이» : LegalTerm .forensicDNA :=
  ⟨"디엔에이", "제2조제1호", "“디엔에이”란 생물의 생명현상에 대한 정보가 포함된 화학물질인 디옥시리보 핵산(Deoxyribonucleic acid, DNA)을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«디엔에이감식시료» : LegalTerm .forensicDNA :=
  ⟨"디엔에이감식시료", "제2조제2호", "“디엔에이감식시료”란 사람의 혈액, 타액, 모발, 구강점막 등 디엔에이감식의 대상이 되는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«디엔에이감식» : LegalTerm .forensicDNA :=
  ⟨"디엔에이감식", "제2조제3호", "“디엔에이감식”이란 개인 식별을 목적으로 디엔에이 중 유전정보가 포함되어 있지 아니한 특정 염기서열 부분을 검사ㆍ분석하여 디엔에이신원확인정보를 취득하는 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«디엔에이신원확인정보» : LegalTerm .forensicDNA :=
  ⟨"디엔에이신원확인정보", "제2조제4호", "“디엔에이신원확인정보”란 개인 식별을 목적으로 디엔에이감식을 통하여 취득한 정보로서 일련의 숫자 또는 부호의 조합으로 표기된 것을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«디엔에이신원확인정보데이터베이스» : LegalTerm .forensicDNA :=
  ⟨"디엔에이신원확인정보데이터베이스", "제2조제5호", "“디엔에이신원확인정보데이터베이스”(이하 “데이터베이스”라 한다)란 이 법에 따라 취득한 디엔에이신원확인정보를 컴퓨터 등 저장매체에 체계적으로 수록한 집합체로서 개별적으로 그 정보에 접근하거나 검색할 수 있도록 한 것을 말한다."⟩

/-- 제14조제1항. 설치 선언. -/
def «설치».«디엔에이신원확인정보데이터베이스관리위원회» : Institution .forensicDNA :=
  ⟨"디엔에이신원확인정보데이터베이스관리위원회", "제14조제1항", .required, "데이터베이스의 관리ㆍ운영에 관한 다음 각 호의 사항을 심의하기 위하여 국무총리 소속으로 디엔에이신원확인정보데이터베이스관리위원회(이하 “위원회”라 한다)를 둔다.\n1. 디엔에이감식시료의 수집, 운반, 보관 및 폐기에 관한 사항\n2. 디엔에이감식의 방법, 절차 및 감식기술의 표준화에 관한 사항\n3. 디엔에이신원확인정보의 표기, 데이터베이스 수록 및 삭제에 관한 사항\n4. 그 밖에 대통령령으로 정하는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제13조제6항. 제1항부터 제5항까지의 신원확인정보 삭제 통지 상대방과 기한. -/
abbrev deletionNotice (deleted subjectNotified applicantNotified : Prop) (daysFromDeletion : Nat) :
    Prop :=
  deleted → (subjectNotified ∨ applicantNotified) ∧ daysFromDeletion ≤ 30

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 수형인등으로부터의 디엔에이감식시료 채취 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p1 (item1 item2 item2s2 item2s3 item2s4 item3 item4 item4s2 item4s3 item5 item5s2 item5s3 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item2s3 ∨ item2s4 ∨ item3 ∨ item4 ∨ item4s2 ∨ item4s3 ∨ item5 ∨ item5s2 ∨ item5s3 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제7조제1항. 범죄현장등으로부터의 디엔에이감식시료 채취 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제8조의2제1항. 불복절차 중 ‘7일 이내’. -/
abbrev bound8s2p1 (days : Nat) : Prop :=
  days ≤ 7

/-- 제11조제1항. 디엔에이신원확인정보의 검색ㆍ회보 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제13조제2항. 디엔에이신원확인정보의 삭제 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조제6항. 디엔에이신원확인정보의 삭제 중 ‘30일 이내’. -/
abbrev bound13p6 (days : Nat) : Prop :=
  days ≤ 30

/-- 제14조제2항. 디엔에이신원확인정보데이터베이스관리위원회 중 ‘7명 이상 9명 이하’. -/
abbrev bound14p2 (people : Nat) : Prop :=
  people ≥ 7 ∧ people ≤ 9

/-- 제14조제3항. 디엔에이신원확인정보데이터베이스관리위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제17조제1항. 벌칙 중 ‘7년 이하’. -/
abbrev bound17p1 (years : Nat) : Prop :=
  years ≤ 7

/-- 제17조제1항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount17p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제17조제2항. 벌칙 중 ‘5년 이하’. -/
abbrev bound17p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제17조제2항. 벌칙 중 ‘700만원 이하’(원 단위). -/
abbrev amount17p2 (won : Nat) : Prop :=
  won ≤ 7000000

/-- 제17조제3항. 벌칙 중 ‘3년 이하’. -/
abbrev bound17p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제17조제3항. 벌칙 중 ‘5년 이하’. -/
abbrev bound17p3n2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제17조제4항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조제4항. 벌칙 중 ‘2년 이하’. -/
abbrev bound17p4 (years : Nat) : Prop :=
  years ≤ 2

/-- 제17조제4항. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount17p4 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제17조제5항. 벌칙 중 ‘1년 이하’. -/
abbrev bound17p5 (years : Nat) : Prop :=
  years ≤ 1

/-- 제17조제5항. 벌칙 중 ‘3년 이하’. -/
abbrev bound17p5n2 (years : Nat) : Prop :=
  years ≤ 3

end KoreanLaw.ForensicDNA
