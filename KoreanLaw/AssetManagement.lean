import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 한국자산관리공사 설립 등에 관한 법률 -/

namespace KoreanLaw.AssetManagement

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«금융회사등» : LegalTerm .assetManagement :=
  ⟨"금융회사등", "제2조제1호", "“금융회사등”이란 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 「은행법」 제8조제1항에 따라 인가를 받은 자\n나. 「한국산업은행법」에 따라 설립된 한국산업은행\n다. 「중소기업은행법」에 따라 설립된 중소기업은행\n라. 「한국수출입은행법」에 따라 설립된 한국수출입은행\n마. 「농업협동조합법」에 따라 설립된 농협은행\n바. 「수산업협동조합법」에 따라 설립된 수협은행\n사. 그 밖에 법률에 따라 금융업무를 수행하는 기관으로서 대통령령으로 정하는 것"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«부실채권» : LegalTerm .assetManagement :=
  ⟨"부실채권", "제2조제2호", "“부실채권”이란 금융회사등의 여신거래로 인하여 발생한 대출원리금, 지급보증 및 이에 준하는 채권으로서 대통령령으로 정하는 채권 중 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 부도 등의 사유로 정상적으로 변제되지 아니한 것으로서 회수조치나 관리방법을 마련할 필요가 있는 채권\n나. 채무자의 경영 내용, 재무상태 및 예상되는 현금의 흐름 등으로 보아 채권 회수에 상당한 위험이 발생하였거나 발생할 우려가 있는 경우로서 제22조에 따른 이사회가 인정하는 채권"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«부실징후기업» : LegalTerm .assetManagement :=
  ⟨"부실징후기업", "제2조제3호", "“부실징후기업”이란 금융회사등 또는 금융회사등으로 구성된 단체(이하 “채권금융회사등”이라 한다)가 여신거래기업 중 경영상태가 불량하여 경영위기에 처하거나 부실화될 가능성이 있다고 판단하는 기업을 말한다."⟩

/-- 제2조제3호의2. 정의 선언. -/
def «정의».«구조개선기업» : LegalTerm .assetManagement :=
  ⟨"구조개선기업", "제2조제3호의2", "“구조개선기업”이란 합병ㆍ전환ㆍ정리 등 구조조정 또는 재무구조개선을 도모하는 법인과 그 계열기업을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«비업무용자산» : LegalTerm .assetManagement :=
  ⟨"비업무용자산", "제2조제4호", "“비업무용자산”이란 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 금융회사등이 부실채권을 변제받기 위하여 취득한 자산\n나. 금융회사등이 재무구조 개선 및 경영정상화 등을 위하여 매각하려는 자산으로서 대통령령으로 정하는 것\n다. 「법인세법」, 「지방세법」, 그 밖의 법령에 따른 비업무용자산\n라. 금융회사등이 부실채권을 출자전환하여 취득한 「자본시장과 금융투자업에 관한 법률」 제4조제2항제2호에 따른 지분증권(이하 “지분증권”이라 한다)"⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«국외부실자산» : LegalTerm .assetManagement :=
  ⟨"국외부실자산", "제2조제5호", "“국외부실자산”이란 외국금융회사 등(외국 법령에 따라 설립되어 금융업을 경영하는 자로서 금융회사등에 준하는 자를 말한다) 또는 한국자산관리공사에 준하는 외국의 자산관리기관이 보유하는 자산으로서 부실채권 및 비업무용자산에 준하는 것을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«자구계획» : LegalTerm .assetManagement :=
  ⟨"자구계획", "제2조제6호", "“자구계획”(自救計劃)이란 부실징후기업이 채권금융회사등과 협의하여 경영정상화를 위하여 수립한 부동산, 유가증권 등 보유자산 또는 계열기업(이하 “자구계획대상자산”이라 한다)의 정리계획을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«계열기업» : LegalTerm .assetManagement :=
  ⟨"계열기업", "제2조제7호", "“계열기업”이란 해당 기업의 주주 1인이 「독점규제 및 공정거래에 관한 법률」에 따라 지정된 상호출자제한기업집단 또는 채무보증제한기업집단을 지배하는 경우에 그가 지배하는 그 기업집단에 속하는 기업을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«인수» : LegalTerm .assetManagement :=
  ⟨"인수", "제2조제8호", "“인수”란 한국자산관리공사가 직접 또는 제38조에 따른 부실채권정리기금이나 제43조의2에 따른 구조조정기금의 부담으로 금융회사등이나 기업의 자산을 취득하는 것을 말한다."⟩

/-- 제6조. 설치 선언. -/
def «설치».«한국자산관리공사» : Institution .assetManagement :=
  ⟨"한국자산관리공사", "제6조", .required, "이 법의 목적을 달성하기 위한 업무를 효율적으로 수행하기 위하여 한국자산관리공사(이하 “공사”라 한다)를 설립한다."⟩

/-- 제14조제1항. 설치 선언. -/
def «설치».«운영위원회» : Institution .assetManagement :=
  ⟨"운영위원회", "제14조제1항", .required, "공사에 운영위원회(이하 “위원회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제42조제2항. 회계연도 종료 후 기금 결산 서류 작성과 위원회 보고 후 금융위원회 제출. -/
abbrev accounts (statements reportBeforeFiling filed : Prop) (months : Nat) : Prop :=
  statements ∧ reportBeforeFiling ∧ filed ∧ months ≤ 2

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제11조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems11p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12 ∧ item13

/-- 제16조제5항. 위원회의 운영 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes16p5 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제17조제1항. 임원 중 ‘5명 이내’. -/
abbrev bound17p1 (people : Nat) : Prop :=
  people ≤ 5

/-- 제19조. 임원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem19 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제20조. 임원의 신분보장 중 각 호의 결합(어느 하나). -/
abbrev anyItem20 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제30조제2항. 업무계획, 예산 및 결산 중 ‘3개월 이내’. -/
abbrev bound30p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제32조제1항제2호. 손익금의 처리 중 ‘100분의 20 이상’. -/
abbrev ratio32p1i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 20 * base

/-- 제36조제3항. 자료 제공의 요청 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation36p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제36조제6항. 자료 제공의 요청 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p6 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제42조제2항. 기금의 운용계획 등 중 ‘2개월 이내’. -/
abbrev bound42p2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제49조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제49조제1항. 벌칙 중 ‘2년 이하’. -/
abbrev bound49p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제49조제1항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount49p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제49조의2제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount49s2p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.AssetManagement
