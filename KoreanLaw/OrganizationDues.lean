import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국제기구 분담금 관리에 관한 법률 -/

namespace KoreanLaw.OrganizationDues

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«국제기구 분담금» : LegalTerm .organizationDues :=
  ⟨"국제기구 분담금", "제2조", "이 법에서 \"국제기구 분담금\"이란 정부가 국제기구에 의무적으로 납부하여야 하는 경비 또는 국제기구와 협력사업 추진을 위하여 재량적으로 납부하는 경비를 말한다. 다만, 「국제금융기구에의 가입조치에 관한 법률」에 따른 국제금융기구 및 「녹색기후기금의 운영지원에 관한 법률」에 따른 녹색기후기금에 납입하는 출자금 또는 출연금은 제외한다."⟩

/-- 제5조제1항. 설치 선언. -/
def «설치».«국제기구 분담금 심의위원회» : Institution .organizationDues :=
  ⟨"국제기구 분담금 심의위원회", "제5조제1항", .required, "국제기구 분담금 관리에 관한 주요사항을 심의ㆍ조정하기 위하여 외교부장관 소속으로 국제기구 분담금 심의위원회(이하 \"위원회\"라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조제3항. 외교부장관의 연례 심의·조정 결과 송부와 기획예산처장관의 다음 연도 예산안 편성. -/
abbrev budgetReview (sentByMay31 received respectedInNextBudget : Prop) : Prop :=
  sentByMay31 ∧ (received → respectedInNextBudget)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제3항. 국제기구 분담금 심의위원회 중 ‘20명 이내’. -/
abbrev bound5p3 (people : Nat) : Prop :=
  people ≤ 20

/-- 제6조제1항. 국제기구 분담금 납부실적에 대한 자체평가 등 중 ‘매년’의 주기. -/
abbrev annual6p1 (years : Nat) : Prop :=
  years = 1

/-- 제6조제2항. 국제기구 분담금 납부실적에 대한 자체평가 등 중 ‘매년’의 주기. -/
abbrev annual6p2 (years : Nat) : Prop :=
  years = 1

/-- 제6조제3항. 국제기구 분담금 납부실적에 대한 자체평가 등 중 ‘매년’의 주기. -/
abbrev annual6p3 (years : Nat) : Prop :=
  years = 1

/-- 제6조제4항. 국제기구 분담금 납부실적에 대한 자체평가 등 중 ‘매년’의 주기. -/
abbrev annual6p4 (years : Nat) : Prop :=
  years = 1

end KoreanLaw.OrganizationDues
