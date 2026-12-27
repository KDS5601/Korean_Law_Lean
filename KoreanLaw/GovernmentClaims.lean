import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국가채권 관리법 -/

namespace KoreanLaw.GovernmentClaims

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«채권» : LegalTerm .governmentClaims :=
  ⟨"채권", "제2조제1호", "\"채권\"이란 금전의 지급을 목적으로 하는 국가의 권리를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«중앙관서의 장» : LegalTerm .governmentClaims :=
  ⟨"중앙관서의 장", "제2조제2호", "\"중앙관서의 장\"이란 국회의장, 대법원장, 헌법재판소장, 「대한민국헌법」ㆍ「정부조직법」이나 그 밖의 법률에 따라 설치된 중앙관서의 장을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«채권관리사무» : LegalTerm .governmentClaims :=
  ⟨"채권관리사무", "제2조제3호", "\"채권관리사무\"란 국가채권에 대하여 채권자로서 하는 채권의 보전(保全), 행사(行使), 내용 변경 및 소멸에 관한 사무 중 다음 각 목의 사무를 제외한 사무를 말한다.\n가. 「국가를 당사자로 하는 소송에 관한 법률」에 따라 법무부장관의 권한에 속하는 사무\n나. 법령에 따라 체납처분을 집행하는 자가 수행하는 사무\n다. 변제(辨濟)의 수령에 관한 사무\n라. 「물품관리법」에 따른 동산(動産)의 보관에 관한 사무"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«채권관리관» : LegalTerm .governmentClaims :=
  ⟨"채권관리관", "제2조제4호", "\"채권관리관\"이란 채권관리사무를 담당하는 사람으로서 제6조제1항부터 제3항까지에 규정된 사람을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제28조제1항. 채권관리관이 제27조에 따라 연장할 때 종전 이행기한부터의 월수 상한. -/
abbrev extension (extending : Prop) (monthsFromDue : Nat) : Prop :=
  extending → monthsFromDue ≤ 5 * 12

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제14조제1항. 독촉 중 ‘7일 이내’. -/
abbrev bound14p1 (days : Nat) : Prop :=
  days ≤ 7

/-- 제14조제1항. 독촉 중 ‘15일 이내’. -/
abbrev bound14p1n2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제17조. 채권의 신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem17 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제24조제1항. 관리정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조의2제1항. 체납 또는 관리정지 자료의 제공 중 각 호의 결합(어느 하나). -/
abbrev anyItem25s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조의2제1항제2호. 체납 또는 관리정지 자료의 제공 중 ‘3회 이상’. -/
abbrev bound25s2p1i2 (times : Nat) : Prop :=
  times ≥ 3

/-- 제27조제1항. 이행연기특약 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제32조제1항. 연체금에 관한 특례 중 ‘1만원 미만’(원 단위). -/
abbrev amount32p1 (won : Nat) : Prop :=
  won < 10000

end KoreanLaw.GovernmentClaims
