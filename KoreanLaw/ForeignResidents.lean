import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 재한외국인 처우 기본법 -/

namespace KoreanLaw.ForeignResidents

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«재한외국인» : LegalTerm .foreignResidents :=
  ⟨"재한외국인", "제2조제1호", "\"재한외국인\"이란 대한민국의 국적을 가지지 아니한 자로서 대한민국에 거주할 목적을 가지고 합법적으로 체류하고 있는 자를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«재한외국인에 대한 처우» : LegalTerm .foreignResidents :=
  ⟨"재한외국인에 대한 처우", "제2조제2호", "\"재한외국인에 대한 처우\"란 국가 및 지방자치단체가 재한외국인을 그 법적 지위에 따라 적정하게 대우하는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«결혼이민자» : LegalTerm .foreignResidents :=
  ⟨"결혼이민자", "제2조제3호", "\"결혼이민자\"란 대한민국 국민과 혼인한 적이 있거나 혼인관계에 있는 재한외국인을 말한다."⟩

/-- 제8조제1항. 설치 선언. -/
def «설치».«외국인정책위원회» : Institution .foreignResidents :=
  ⟨"외국인정책위원회", "제8조제1항", .required, "외국인정책에 관한 주요 사항을 심의ㆍ조정하기 위하여 국무총리 소속으로 외국인정책위원회(이하 \"위원회\"라 한다)를 둔다."⟩

/-- 제8조제4항. 설치 선언. -/
def «설치».«외국인정책실무위원회» : Institution .foreignResidents :=
  ⟨"외국인정책실무위원회", "제8조제4항", .required, "위원회에 상정할 안건과 위원회에서 위임한 안건을 처리하기 위하여 위원회에 외국인정책실무위원회(이하 \"실무위원회\"라 한다)를 둔다."⟩

/-- 제20조제2항. 설치 선언. -/
def «설치».«외국인종합안내센터» : Institution .foreignResidents :=
  ⟨"외국인종합안내센터", "제20조제2항", .optional, "법무부장관은 전화 또는 전자통신망을 이용하여 재한외국인과 그 밖에 대통령령으로 정하는 자에게 외국어로 민원을 안내ㆍ상담하거나 민원에 관한 통역ㆍ번역을 지원하기 위하여 외국인종합안내센터를 설치ㆍ운영할 수 있다."⟩

/-- 제22조의2제1항. 설치 선언. -/
def «설치».«이민정책연구원» : Institution .foreignResidents :=
  ⟨"이민정책연구원", "제22조의2제1항", .required, "「대한민국 정부와 국제이주기구 간의 국제이주기구 이민정책연구원 설립 및 운영에 관한 협정」의 이행을 장려하고, 전문적이고 체계적인 이민정책의 수립 등에 필요한 조사ㆍ연구를 추진하기 위하여 이민정책연구원(이하 \"연구원\"이라 한다)을 설립한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조. 국가 및 지방자치단체의 책무. -/
abbrev policy (state localGov adoptionEffort implementationEffort : Prop) : Prop :=
  (state ∨ localGov) → adoptionEffort ∧ implementationEffort

/-- 제4조. 다른 법률과의 관계. -/
abbrev legislation (state enactRelatedLaw amendRelatedLaw fitsPurpose : Prop) : Prop :=
  state ∧ (enactRelatedLaw ∨ amendRelatedLaw) → fitsPurpose

/-- 제5조제1항. 외국인정책의 기본계획 중 수치 기준 ‘5년마다’. -/
abbrev bound5p1 (years : Nat) : Prop := years = 5

/-- 제5조제2항. 외국인정책의 기본계획 중 각 호의 결합(모두). -/
abbrev items5p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제8조제3항. 외국인정책위원회 중 수치 기준 ‘30인 이내’. -/
abbrev bound8p3 (people : Nat) : Prop := people ≤ 30

end KoreanLaw.ForeignResidents
