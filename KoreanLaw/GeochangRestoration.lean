import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 거창사건등 관련자의 명예회복에 관한 특별조치법 -/

namespace KoreanLaw.GeochangRestoration

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«거창사건등» : LegalTerm .geochangRestoration :=
  ⟨"거창사건등", "제2조제1호", "“거창사건등”이란 공비토벌을 이유로 국군병력의 작전수행 중 주민들이 희생당한 사건을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«유족» : LegalTerm .geochangRestoration :=
  ⟨"유족", "제2조제2호", "“유족”이란 거창사건등에 의하여 사망한 사람(이하 “사망자”라 한다)의 배우자와 직계존비속을 말한다. 다만, 배우자와 직계존비속이 없는 경우에는 사망자의 형제자매를 말한다."⟩

/-- 제3조제1항. 설치 선언. -/
def «설치».«거창사건등관련자명예회복심의위원회» : Institution .geochangRestoration :=
  ⟨"거창사건등관련자명예회복심의위원회", "제3조제1항", .required, "이 법에 따른 사망자 및 그 유족의 결정과 명예회복에 관한 사항을 심의·의결하기 위하여 국무총리 소속으로 거창사건등관련자명예회복심의위원회(이하 “위원회”라 한다)를 둔다."⟩

/-- 제4조제1항. 설치 선언. -/
def «설치».«거창사건등관련자명예회복실무위원회» : Institution .geochangRestoration :=
  ⟨"거창사건등관련자명예회복실무위원회", "제4조제1항", .required, "위원회에서 위임받은 사항을 처리하기 위하여 해당 시·도지사 소속으로 거창사건등관련자명예회복실무위원회(이하 “실무위원회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제7조제3항. 1996년 4월 6일 시행일부터 유족 등록기간. -/
abbrev registration (daysSinceApril61996 : Nat) : Prop :=
  daysSinceApril61996 ≤ 90

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제3항. 거창사건등관련자명예회복심의위원회 중 ‘15명 이내’. -/
abbrev bound3p3 (people : Nat) : Prop :=
  people ≤ 15

/-- 제3조제4항. 거창사건등관련자명예회복심의위원회 중 ‘5명 이상’. -/
abbrev bound3p4 (people : Nat) : Prop :=
  people ≥ 5

/-- 제4조제2항. 거창사건등관련자명예회복실무위원회 중 ‘9명 이내’. -/
abbrev bound4p2 (people : Nat) : Prop :=
  people ≤ 9

/-- 제4조제3항. 거창사건등관련자명예회복실무위원회 중 ‘4명 이상’. -/
abbrev bound4p3 (people : Nat) : Prop :=
  people ≥ 4

end KoreanLaw.GeochangRestoration
