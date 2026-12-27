import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 본인서명사실 확인 등에 관한 법률 -/

namespace KoreanLaw.SignatureConfirmation

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«서명» : LegalTerm .signatureConfirmation :=
  ⟨"서명", "제2조제1호", "“서명”이란 본인 고유의 필체로 자신의 성명을 제3자가 알아볼 수 있도록 기재하는 것을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«전자서명» : LegalTerm .signatureConfirmation :=
  ⟨"전자서명", "제2조제2호", "“전자서명”이란 「전자서명법」 제2조제2호에 따른 전자서명(서명자의 실지명의를 확인할 수 있는 것을 말한다)을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«본인서명사실확인서» : LegalTerm .signatureConfirmation :=
  ⟨"본인서명사실확인서", "제2조제3호", "“본인서명사실확인서”란 본인이 직접 서명한 사실을 제5조에 따른 발급기관이 확인한 종이문서를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«전자본인서명확인서» : LegalTerm .signatureConfirmation :=
  ⟨"전자본인서명확인서", "제2조제4호", "“전자본인서명확인서”란 본인이 제7조제1항에 따른 발급시스템을 이용하여 용도 등을 기재한 후 전자서명에 의하여 확인함으로써 그 발급시스템에 저장된 표준화된 정보를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제3항. 미성년자 본인서명사실확인서 신청 시 법정대리인 동행과 동의. -/
abbrev minorApplication (minor applying visitedWithAgent agentConsent : Prop) : Prop :=
  minor ∧ applying → visitedWithAgent ∧ agentConsent

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 본인서명사실확인서의 발급 신청 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제6조제5항. 본인서명사실확인서의 발급 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p5 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제7조제1항. 전자본인서명확인서의 발급 및 활용 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제8조제6항. 발급시스템 이용의 승인 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p6 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제12조. 열람의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem12 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조제2항. 인감증명서와의 관계 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

end KoreanLaw.SignatureConfirmation
