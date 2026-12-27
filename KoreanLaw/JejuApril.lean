import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 제주4ㆍ3사건 진상규명 및 희생자 명예회복에 관한 특별법 -/

namespace KoreanLaw.JejuApril

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«제주4ㆍ3사건» : LegalTerm .jejuApril :=
  ⟨"제주4ㆍ3사건", "제2조제1호", "\"제주4ㆍ3사건\"이란 1947년 3월 1일을 기점으로 1948년 4월 3일 발생한 소요사태 및 1954년 9월 21일까지 제주도에서 발생한 무력충돌과 그 진압과정에서 주민들이 희생당한 사건을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«희생자» : LegalTerm .jejuApril :=
  ⟨"희생자", "제2조제2호", "\"희생자\"란 제주4ㆍ3사건으로 인하여 사망하거나 행방불명된 사람, 후유장애가 남은 사람 또는 수형인(受刑人)으로서 제5조제2항제2호에 따라 제주4ㆍ3사건의 희생자로 결정된 사람을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«유족» : LegalTerm .jejuApril :=
  ⟨"유족", "제2조제3호", "\"유족\"이란 희생자의 배우자(사실상의 배우자를 포함한다. 이하 같다)와 직계존비속을 말한다. 다만, 배우자와 직계존비속이 없는 경우에는 희생자의 형제자매를 말하고, 형제자매가 없는 경우에는 4촌 이내의 방계혈족으로서 희생자의 제사를 치르거나 무덤을 관리하는 사람 중에서 제5조제2항제2호에 따라 유족으로 결정된 사람을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«보상금» : LegalTerm .jejuApril :=
  ⟨"보상금", "제2조제4호", "\"보상금\"이란 제주4ㆍ3사건으로 인하여 입은 손해를 전보하기 위하여 제16조에 따라 지급되는 일시금을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«보상금등» : LegalTerm .jejuApril :=
  ⟨"보상금등", "제2조제5호", "\"보상금등\"이란 보상금과 의료지원금 및 생활지원금을 말한다."⟩

/-- 제5조제1항. 설치 선언. -/
def «설치».«제주4ㆍ3사건진상규명및희생자명예회복위원회» : Institution .jejuApril :=
  ⟨"제주4ㆍ3사건진상규명및희생자명예회복위원회", "제5조제1항", .required, "제주4ㆍ3사건의 진상을 규명하고, 이 법에 따라 희생자 및 유족을 심사ㆍ결정하며, 그들의 명예회복 및 보상 등에 관한 사항을 심의ㆍ의결하기 위하여 국무총리 소속으로 제주4ㆍ3사건진상규명및희생자명예회복위원회(이하 \"위원회\"라 한다)를 둔다."⟩

/-- 제5조제5항. 설치 선언. -/
def «설치».«분과위원회» : Institution .jejuApril :=
  ⟨"분과위원회", "제5조제5항", .required, "위원회는 위원회의 업무 중 추가 진상조사에 관한 사항을 처리하기 위하여 분과위원회를 둔다. 이 경우 분과위원회의 위원에는 제4항에 따라 국회가 추천하는 4명의 위원이 포함되어야 하고, 분과위원회의 위원장은 국회가 추천하는 위원 중에서 위원회의 위원장이 정한다."⟩

/-- 제5조제6항. 설치 선언. -/
def «설치».«보상심의분과위원회» : Institution .jejuApril :=
  ⟨"보상심의분과위원회", "제5조제6항", .required, "위원회는 위원회의 업무 중 보상금등의 지급 결정에 관한 사항을 처리하기 위하여 보상심의분과위원회를 둔다."⟩

/-- 제6조제1항. 설치 선언. -/
def «설치».«제주4ㆍ3사건진상규명및희생자명예회복실무위원회» : Institution .jejuApril :=
  ⟨"제주4ㆍ3사건진상규명및희생자명예회복실무위원회", "제6조제1항", .required, "위원회의 의결사항을 실행하고 위원회에서 위임받은 사항을 처리하기 위하여 제주특별자치도지사 소속으로 제주4ㆍ3사건진상규명및희생자명예회복실무위원회(이하 \"실무위원회\"라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제18조제1항. 제5조 결정 등에 관한 소송의 위원회 결정 선행 원칙과 신고·신청 후 6개월 미결정 예외. -/
abbrev litigation (decided filed sixMonthsElapsed : Prop) : Prop :=
  decided ∨ (filed ∧ sixMonthsElapsed ∧ ¬decided)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제3항. 제주4ㆍ3사건진상규명및희생자명예회복위원회 중 ‘25명 이내’. -/
abbrev bound5p3 (people : Nat) : Prop :=
  people ≤ 25

/-- 제6조제3항. 제주4ㆍ3사건진상규명및희생자명예회복실무위원회 중 ‘20명 이내’. -/
abbrev bound6p3 (people : Nat) : Prop :=
  people ≤ 20

/-- 제16조제1항제2호. 보상금 중 ‘9천만원 이하’(원 단위). -/
abbrev amount16p1i2 (won : Nat) : Prop :=
  won ≤ 90000000

/-- 제16조의3제2항. 심의ㆍ의결 등 중 ‘90일 이내’. -/
abbrev bound16s3p2 (days : Nat) : Prop :=
  days ≤ 90

/-- 제16조의4제1항. 결정서 송달 중 ‘30일 이내’. -/
abbrev bound16s4p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제17조제1항. 재심의 중 ‘30일 이내’. -/
abbrev bound17p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제17조의3제2항. 지연 이자 중 ‘30일 이내’. -/
abbrev bound17s3p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제18조제2항. 결정전치주의 중 ‘60일 이내’. -/
abbrev bound18p2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제18조의4제1항. 보상금등의 환수 중 각 호의 결합(어느 하나). -/
abbrev anyItem18s4p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제21조제1항. 인지청구 등의 특례 중 ‘4년 이내’. -/
abbrev bound21p1 (years : Nat) : Prop :=
  years ≤ 4

/-- 제21조제2항. 인지청구 등의 특례 중 ‘2년 이내’. -/
abbrev bound21p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제21조제3항. 인지청구 등의 특례 중 ‘2년 이내’. -/
abbrev bound21p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제21조의2제3항. 혼인신고의 특례 중 ‘2년 이내’. -/
abbrev bound21s2p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제21조의3제3항. 입양신고의 특례 중 ‘2년 이내’. -/
abbrev bound21s3p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제31조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound31p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제31조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount31p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제31조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound31p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제31조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount31p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제31조제3항. 벌칙 중 ‘2년 이하’. -/
abbrev bound31p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제31조제3항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount31p3 (won : Nat) : Prop :=
  won ≤ 20000000

end KoreanLaw.JejuApril
