import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 6ㆍ25전쟁 납북피해 진상규명 및 납북피해자 명예회복에 관한 법률 -/

namespace KoreanLaw.WartimeAbduction

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«전시납북자» : LegalTerm .wartimeAbduction :=
  ⟨"전시납북자", "제2조제1호", "“전시납북자”란 남한에 거주하고 있던 대한민국 국민(군인을 제외한다)으로서 6ㆍ25전쟁 중(1950년 6월 25일부터 1953년 7월 27일 군사정전에 관한 협정 체결 전까지를 말한다) 본인의 의사에 반하여 북한에 의하여 강제로 납북되어 북한에 억류 또는 거주하게 된 자를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«전시납북자가족» : LegalTerm .wartimeAbduction :=
  ⟨"전시납북자가족", "제2조제2호", "“전시납북자가족”이란 납북자의 배우자, 직계 존속ㆍ비속 및 형제자매를 말한다."⟩

/-- 제4조제1항. 설치 선언. -/
def «설치».«6ㆍ25전쟁납북피해진상규명및납북피해자명예회복위원회» : Institution .wartimeAbduction :=
  ⟨"6ㆍ25전쟁납북피해진상규명및납북피해자명예회복위원회", "제4조제1항", .required, "6ㆍ25전쟁 납북사건의 진상을 규명하고 이 법에 따른 전시납북자(이하 “납북자”라 한다)와 전시납북자가족(이하 “납북자가족”이라 한다)의 심사ㆍ결정 및 명예회복에 관한 사항을 심의ㆍ의결하기 위하여 국무총리 소속으로 6ㆍ25전쟁납북피해진상규명및납북피해자명예회복위원회(이하 “위원회”라 한다)를 둔다."⟩

/-- 제5조제1항. 설치 선언. -/
def «설치».«6ㆍ25전쟁납북피해진상규명및납북피해자명예회복실무위원회» : Institution .wartimeAbduction :=
  ⟨"6ㆍ25전쟁납북피해진상규명및납북피해자명예회복실무위원회", "제5조제1항", .required, "위원회의 의결사항을 시행하고 위원회에서 위임받은 사항을 처리하기 위하여 특별시장ㆍ광역시장ㆍ도지사 또는 특별자치도지사(이하 “시ㆍ도지사”라 한다) 소속으로 6ㆍ25전쟁납북피해진상규명및납북피해자명예회복실무위원회(이하 “실무위원회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제9조제2항. 조사 완료 곤란 시 만료 전 국무총리 보고와 1회 연장 기간·총횟수 상한. -/
abbrev extension (extending difficulty reportedThreeMonthsBefore : Prop) (countThisIncluded
    monthsThisTime : Nat) : Prop :=
  extending → difficulty ∧ reportedThreeMonthsBefore ∧ monthsThisTime ≤ 12 ∧ countThisIncluded ≤ 2

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제3항. 6ㆍ25전쟁납북피해진상규명및납북피해자명예회복위원회 중 ‘15명 이내’. -/
abbrev bound4p3 (people : Nat) : Prop :=
  people ≤ 15

/-- 제5조제3항. 6ㆍ25전쟁납북피해진상규명및납북피해자명예회복실무위원회 중 ‘15명 이내’. -/
abbrev bound5p3 (people : Nat) : Prop :=
  people ≤ 15

/-- 제9조제1항. 납북자 관련 자료의 수집 및 분석 중 ‘4년 이내’. -/
abbrev bound9p1 (years : Nat) : Prop :=
  years ≤ 4

/-- 제9조제2항. 납북자 관련 자료의 수집 및 분석 중 ‘1년 이내’. -/
abbrev bound9p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제10조제1항. 진상조사보고서 작성 중 ‘6개월 이내’. -/
abbrev bound10p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제11조의2제1항. 6ㆍ25전쟁 납북자 기억의 날 중 ‘매년’의 주기. -/
abbrev annual11s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제13조. 납북자 등의 신고처 설치 및 공고 중 ‘30일 이내’. -/
abbrev bound13 (days : Nat) : Prop :=
  days ≤ 30

/-- 제18조. 벌칙 중 ‘2년 이하’. -/
abbrev bound18 (years : Nat) : Prop :=
  years ≤ 2

/-- 제18조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount18 (won : Nat) : Prop :=
  won ≤ 20000000

end KoreanLaw.WartimeAbduction
