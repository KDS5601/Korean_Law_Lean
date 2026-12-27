import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 여수ㆍ순천 10ㆍ19사건 진상규명 및 희생자 명예회복에 관한 특별법 -/

namespace KoreanLaw.YeosuSuncheon

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«여수ㆍ순천 10ㆍ19사건» : LegalTerm .yeosuSuncheon :=
  ⟨"여수ㆍ순천 10ㆍ19사건", "제2조제1호", "“여수ㆍ순천 10ㆍ19사건”이란 정부 수립의 초기 단계에 여수에서 주둔하고 있던 국군 제14연대 일부 군인들이 국가의 ‘제주4ㆍ3사건’ 진압 명령을 거부하고 일으킨 사건으로 인하여, 1948년 10월 19일부터 지리산 입산 금지가 해제된 1955년 4월 1일까지 여수ㆍ순천지역을 비롯하여 전남광주통합특별시, 전북특별자치도, 경상남도 일부 지역에서 발생한 혼란과 무력 충돌 및 이의 진압과정에서 다수의 민간인이 희생당한 사건을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«희생자» : LegalTerm .yeosuSuncheon :=
  ⟨"희생자", "제2조제2호", "“희생자”란 여수ㆍ순천 10ㆍ19사건과 관련하여 사망하거나 행방불명된 사람, 후유장애가 남아있는 사람, 수형자(受刑者)로서 제3조제2항제3호에 따라 희생자로 결정된 사람을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«유족» : LegalTerm .yeosuSuncheon :=
  ⟨"유족", "제2조제3호", "“유족”이란 희생자의 배우자(사실상의 배우자를 포함한다. 이하 같다) 및 직계존비속을 말한다. 다만, 배우자 및 직계존비속이 없는 경우에는 형제자매를 말하고, 형제자매가 없는 경우에는 4촌 이내의 방계혈족으로서 희생자의 제사를 치르거나 무덤을 관리하는 사람 중에서 제3조제2항제3호에 따라 유족으로 결정된 사람을 말한다."⟩

/-- 제3조제1항. 설치 선언. -/
def «설치».«여수ㆍ순천 10ㆍ19사건진상규명및희생자명예회복위원회» : Institution .yeosuSuncheon :=
  ⟨"여수ㆍ순천 10ㆍ19사건진상규명및희생자명예회복위원회", "제3조제1항", .required, "여수ㆍ순천 10ㆍ19사건의 진상을 규명하고 이 법에 따른 희생자 및 유족의 심사ㆍ결정 및 명예회복에 관한 사항을 심의ㆍ의결하기 위하여, 국무총리 소속으로 여수ㆍ순천 10ㆍ19사건진상규명및희생자명예회복위원회(이하 “위원회”라 한다)를 둔다."⟩

/-- 제3조제7항. 설치 선언. -/
def «설치».«소위원회» : Institution .yeosuSuncheon :=
  ⟨"소위원회", "제3조제7항", .optional, "위원회는 심의ㆍ의결할 안건을 미리 검토하고, 효율적으로 운영하기 위하여 소위원회를 설치할 수 있다."⟩

/-- 제4조제1항. 설치 선언. -/
def «설치».«여수ㆍ순천 10ㆍ19사건진상규명및희생자명예회복실무위원회» : Institution .yeosuSuncheon :=
  ⟨"여수ㆍ순천 10ㆍ19사건진상규명및희생자명예회복실무위원회", "제4조제1항", .required, "위원회의 의결사항을 실행하고 위원회에서 위임받은 사항을 처리하기 위하여 전남광주통합특별시장 소속으로 여수ㆍ순천 10ㆍ19사건진상규명및희생자명예회복실무위원회(이하 “실무위원회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제18조제1항. 제3조 피해 결정·지원금 소송의 위원회 결정 전치와 신고·신청 후 90일 미결 예외. -/
abbrev action (filed committeeDecision reportedOrApplied : Prop) (daysPending : Nat) : Prop :=
  filed → committeeDecision ∨ (reportedOrApplied ∧ daysPending ≥ 90)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제3항. 여수ㆍ순천 10ㆍ19사건진상규명및희생자명예회복위원회 중 ‘15명 이내’. -/
abbrev bound3p3 (people : Nat) : Prop :=
  people ≤ 15

/-- 제4조제3항. 여수ㆍ순천 10ㆍ19사건진상규명및희생자명예회복실무위원회 중 ‘15명 이내’. -/
abbrev bound4p3 (people : Nat) : Prop :=
  people ≤ 15

/-- 제6조제1항. 신고처 설치 및 공고 중 ‘30일 이내’. -/
abbrev bound6p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제7조제1항. 진상규명조사와 자료의 수집 및 분석 중 ‘3년 이내’. -/
abbrev bound7p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제7조제2항. 진상규명조사와 자료의 수집 및 분석 중 ‘1년 이내’. -/
abbrev bound7p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제8조제1항. 동행명령 중 ‘3회 이상’. -/
abbrev bound8p1 (times : Nat) : Prop :=
  times ≥ 3

/-- 제9조제1항. 진상조사보고서 작성 중 ‘6개월 이내’. -/
abbrev bound9p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제9조제2항. 진상조사보고서 작성 중 ‘6개월 이내’. -/
abbrev bound9p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제9조의2제1항. 위원회의 희생자 직권 결정 중 각 호의 결합(어느 하나). -/
abbrev anyItem9s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제15조제2항. 의료지원금 및 생활지원금 지급신청 중 ‘6개월 이내’. -/
abbrev bound15p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제16조제1항. 결정서의 송달 중 ‘30일 이내’. -/
abbrev bound16p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제17조제1항. 재심의 중 ‘30일 이내’. -/
abbrev bound17p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제18조제2항. 결정전치주의 중 ‘60일 이내’. -/
abbrev bound18p2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제19조제1항. 의료지원금 및 생활지원금의 환수 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제20조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound20p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제20조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount20p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제20조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound20p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제20조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount20p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제21조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount21p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.YeosuSuncheon
