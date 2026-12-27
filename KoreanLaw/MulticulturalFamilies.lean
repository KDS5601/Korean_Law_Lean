import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 다문화가족지원법 -/

namespace KoreanLaw.MulticulturalFamilies

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«다문화가족» : LegalTerm .multiculturalFamilies :=
  ⟨"다문화가족", "제2조제1호", "\"다문화가족\"이란 다음 각 목의 어느 하나에 해당하는 가족을 말한다.\n가. 「재한외국인 처우 기본법」 제2조제3호의 결혼이민자와 「국적법」 제2조부터 제4조까지의 규정에 따라 대한민국 국적을 취득한 자로 이루어진 가족\n나. 「국적법」 제3조 및 제4조에 따라 대한민국 국적을 취득한 자와 같은 법 제2조부터 제4조까지의 규정에 따라 대한민국 국적을 취득한 자로 이루어진 가족"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«결혼이민자등» : LegalTerm .multiculturalFamilies :=
  ⟨"결혼이민자등", "제2조제2호", "\"결혼이민자등\"이란 다문화가족의 구성원으로서 다음 각 목의 어느 하나에 해당하는 자를 말한다.\n가. 「재한외국인 처우 기본법」 제2조제3호의 결혼이민자\n나. 「국적법」 제4조에 따라 귀화허가를 받은 자"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«아동ㆍ청소년» : LegalTerm .multiculturalFamilies :=
  ⟨"아동ㆍ청소년", "제2조제3호", "\"아동ㆍ청소년\"이란 24세 이하인 사람을 말한다."⟩

/-- 제3조의4제1항. 설치 선언. -/
def «설치».«다문화가족정책위원회» : Institution .multiculturalFamilies :=
  ⟨"다문화가족정책위원회", "제3조의4제1항", .required, "다문화가족의 삶의 질 향상과 사회통합에 관한 중요 사항을 심의ㆍ조정하기 위하여 국무총리 소속으로 다문화가족정책위원회(이하 \"정책위원회\"라 한다)를 둔다."⟩

/-- 제3조의4제4항. 설치 선언. -/
def «설치».«실무위원회» : Institution .multiculturalFamilies :=
  ⟨"실무위원회", "제3조의4제4항", .required, "정책위원회에서 심의ㆍ조정할 사항을 미리 검토하고 대통령령에 따라 위임된 사항을 다루기 위하여 정책위원회에 실무위원회를 둔다."⟩

/-- 제11조의2제1항. 설치 선언. -/
def «설치».«다문화가족 종합정보 전화센터» : Institution .multiculturalFamilies :=
  ⟨"다문화가족 종합정보 전화센터", "제11조의2제1항", .optional, "성평등가족부장관은 다국어에 의한 상담ㆍ통역 서비스 등을 결혼이민자등에게 제공하기 위하여 다문화가족 종합정보 전화센터(이하 \"전화센터\"라 한다)를 설치ㆍ운영할 수 있다. 이 경우 「가정폭력방지 및 피해자보호 등에 관한 법률」 제4조의6제1항 후단에 따른 외국어 서비스를 제공하는 긴급전화센터와 통합하여 운영할 수 있다."⟩

/-- 제12조제1항. 설치 선언. -/
def «설치».«다문화가족지원센터» : Institution .multiculturalFamilies :=
  ⟨"다문화가족지원센터", "제12조제1항", .optional, "국가와 지방자치단체는 다문화가족지원센터(이하 \"지원센터\"라 한다)를 설치ㆍ운영할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제3호. ‘아동ㆍ청소년’의 정의 중 ‘24세 이하’. -/
abbrev bound2i3 (age : Nat) : Prop :=
  age ≤ 24

/-- 제3조의2제1항. 다문화가족 지원을 위한 기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle3s2p1 (years : Nat) : Prop :=
  years = 5

/-- 제3조의2제2항. 다문화가족 지원을 위한 기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems3s2p2 (item1 item2 item3 item3s2 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item3s2 ∧ item4 ∧ item5

/-- 제3조의2제6항. 다문화가족 지원을 위한 기본계획의 수립 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation3s2p6 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제3조의3제1항. 연도별 시행계획의 수립ㆍ시행 중 ‘매년’의 주기. -/
abbrev annual3s3p1 (years : Nat) : Prop :=
  years = 1

/-- 제3조의3제2항. 연도별 시행계획의 수립ㆍ시행 중 ‘매년’의 주기. -/
abbrev annual3s3p2 (years : Nat) : Prop :=
  years = 1

/-- 제3조의4제3항. 다문화가족정책위원회의 설치 중 ‘20명 이내’. -/
abbrev bound3s4p3 (people : Nat) : Prop :=
  people ≤ 20

/-- 제4조제1항. 실태조사 등 중 ‘3년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 3

/-- 제4조제2항. 실태조사 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation4p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제10조제3항. 아동ㆍ청소년 보육ㆍ교육 등 중 ‘18세 미만’. -/
abbrev bound10p3 (age : Nat) : Prop :=
  age < 18

/-- 제15조의2제2항. 정보 제공의 요청 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation15s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제17조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount17p1 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.MulticulturalFamilies
