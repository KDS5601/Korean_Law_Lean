import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 소상공인 보호 및 지원에 관한 법률 -/

namespace KoreanLaw.MicrobusinessSupport

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«소상공인» : LegalTerm .microbusinessSupport :=
  ⟨"소상공인", "제2조제1호", "“소상공인”이란 「소상공인기본법」 제2조에 따른 소상공인을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«백년소상공인» : LegalTerm .microbusinessSupport :=
  ⟨"백년소상공인", "제2조제2호", "“백년소상공인”이란 장기간 사업을 운영하면서 사회에 기여한 바가 크고, 축적한 경험을 바탕으로 지속적인 성장이 기대되는 소상공인으로서 제16조의 요건을 갖추고, 제16조의2에 따라 지정된 소상공인을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«사업승계» : LegalTerm .microbusinessSupport :=
  ⟨"사업승계", "제2조제3호", "“사업승계”란 소상공인이 대통령령으로 정하는 바에 따라 동일성을 유지하면서 양도, 합병, 상속을 통하여 그 소상공인의 영업상의 권리ㆍ의무를 다른 자에게 포괄적으로 이전하는 것을 말한다."⟩

/-- 제12조제2항. 설치 선언. -/
def «설치».«소상공인폐업지원센터» : Institution .microbusinessSupport :=
  ⟨"소상공인폐업지원센터", "제12조제2항", .optional, "중소벤처기업부장관은 제1항의 사업을 실시하기 위하여 소상공인폐업지원센터를 설치ㆍ운영할 수 있다."⟩

/-- 제12조의4제1항. 설치 선언. -/
def «설치».«손실보상 심의위원회» : Institution .microbusinessSupport :=
  ⟨"손실보상 심의위원회", "제12조의4제1항", .required, "제12조의2에 따른 손실보상에 관한 사항을 심의하기 위하여 중소벤처기업부에 손실보상 심의위원회를 둔다."⟩

/-- 제12조의4제6항. 설치 선언. -/
def «설치».«실무위원회» : Institution .microbusinessSupport :=
  ⟨"실무위원회", "제12조의4제6항", .optional, "심의위원회의 업무를 효율적으로 처리하기 위하여 심의위원회에 실무위원회를 둘 수 있다."⟩

/-- 제15조제1항. 설치 선언. -/
def «설치».«불공정거래 피해상담센터» : Institution .microbusinessSupport :=
  ⟨"불공정거래 피해상담센터", "제15조제1항", .optional, "중소벤처기업부장관과 지방자치단체의 장은 불공정거래로 인하여 피해를 입은 소상공인의 보호 및 지원을 위하여 소상공인 불공정거래 피해상담센터(이하 이 조에서 “상담센터”라 한다)를 설치ㆍ운영할 수 있다."⟩

/-- 제15조의4제1항. 설치 선언. -/
def «설치».«디지털전환자문위원회» : Institution .microbusinessSupport :=
  ⟨"디지털전환자문위원회", "제15조의4제1항", .optional, "소상공인 디지털 전환 정책수립 및 평가 과정에서 다음 각 호의 사항에 관하여 중소벤처기업부장관의 자문에 응하기 위하여 「소상공인기본법」 제10조에 따른 소상공인정책심의회의 분과별 전문위원회로서 디지털전환자문위원회(이하 “자문위원회”라 한다)를 둘 수 있다.\n1. 디지털 전환 정책 및 기본방향\n2. 디지털 전환 사업에 대한 정기적 평가 및 보완대책\n3. 그 밖에 디지털 전환 사업과 관련하여 중소벤처기업부장관이 자문하는 사항"⟩

/-- 제17조제1항. 설치 선언. -/
def «설치».«소상공인시장진흥공단» : Institution .microbusinessSupport :=
  ⟨"소상공인시장진흥공단", "제17조제1항", .required, "소상공인의 경영안정과 성장 및 「전통시장 및 상점가 육성을 위한 특별법」 제2조에 따른 전통시장, 상점가 및 상권활성화구역(이하 “전통시장등”이라 한다)의 활성화를 위한 사업을 효율적으로 수행하기 위하여 소상공인시장진흥공단(이하 “공단”이라 한다)을 설립한다."⟩

/-- 제23조제1항. 설치 선언. -/
def «설치».«기금운용위원회» : Institution .microbusinessSupport :=
  ⟨"기금운용위원회", "제23조제1항", .required, "기금의 관리ㆍ운용에 관한 주요 사항을 심의하기 위하여 중소벤처기업부에 기금운용위원회를 둔다."⟩

/-- 제24조제1항. 설치 선언. -/
def «설치».«소상공인연합회» : Institution .microbusinessSupport :=
  ⟨"소상공인연합회", "제24조제1항", .optional, "다음 각 호의 요건을 모두 갖춘 법인ㆍ조합 및 단체는 소상공인연합회(이하 “연합회”라 한다)를 설립할 수 있다.\n1. 회원의 100분의 90 이상이 소상공인일 것\n2. 대표자가 소상공인일 것"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제12조의3제1항. 제12조의2제4항부터 제6항까지의 처분 등에 대한 통지일부터 중소벤처기업부장관에게 이의신청 가능 기간. -/
abbrev objection (disputes mayFile : Prop) (daysFromNotice : Nat) : Prop :=
  disputes ∧ daysFromNotice ≤ 30 → mayFile

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제12조의3제1항. 이의신청 중 ‘30일 이내’. -/
abbrev bound12s3p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제12조의4제2항. 손실보상 심의위원회 중 ‘15명 이내’. -/
abbrev bound12s4p2 (people : Nat) : Prop :=
  people ≤ 15

/-- 제12조의5제1항. 정보 제공 요청 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation12s5p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제13조제2항. 상권정보시스템의 구축 및 운영 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation13p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제15조의5제2항. 소상공인 개방형 빅데이터 플랫폼 구축 및 운영 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation15s5p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제15조의7제1항. 플랫폼 활용 촉진 중 각 호의 결합(어느 하나). -/
abbrev anyItem15s7p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조제1항제1호. 백년소상공인의 요건 중 ‘15년 이상’. -/
abbrev bound16p1i1 (years : Nat) : Prop :=
  years ≥ 15

/-- 제16조제1항제2호. 백년소상공인의 요건 중 ‘30년 이상’. -/
abbrev bound16p1i2 (years : Nat) : Prop :=
  years ≥ 30

/-- 제16조의3제1항. 백년소상공인 지정의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s3p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제17조제6항. 소상공인시장진흥공단의 설립 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation17p6 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제21조의2제1항. 정보 제공 요청 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation21s2p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제24조제1항. 소상공인연합회의 설립 및 운영 중 각 호의 결합(모두). -/
abbrev allItems24p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제24조제1항제1호. 소상공인연합회의 설립 및 운영 중 ‘100분의 90 이상’. -/
abbrev ratio24p1i1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 90 * base

/-- 제29조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제29조제1항. 벌칙 중 ‘2년 이하’. -/
abbrev bound29p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제29조제1항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount29p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제29조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount29p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제30조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount30p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제30조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제30조제2항. 과태료 중 ‘3백만원 이하’(원 단위). -/
abbrev amount30p2 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.MicrobusinessSupport
