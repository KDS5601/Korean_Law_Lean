import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 천안함 피격사건 피해구제 및 지원 등을 위한 특별법 -/

namespace KoreanLaw.Cheonan

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«천안함 피격사건» : LegalTerm .cheonan :=
  ⟨"천안함 피격사건", "제2조제1호", "“천안함 피격사건”이란 2010년 3월 26일 백령도 서남방 해상에서 경계 임무수행 중이던 해군 소속 천안함이 북한 잠수정의 기습 어뢰 공격으로 침몰함에 따라 천안함에 승조한 104명의 장병들이 사망하거나 신체적ㆍ정신적 피해를 입은 사건을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«생존 장병» : LegalTerm .cheonan :=
  ⟨"생존 장병", "제2조제2호", "“생존 장병”이란 천안함 피격사건으로 인하여 사망하거나 신체적ㆍ정신적 피해를 입은 104명의 장병 중 생존한 장병을 말한다. 다만, 「국가유공자 등 예우 및 지원에 관한 법률」에 따라 국가유공자로 등록된 사람은 제외한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«유족» : LegalTerm .cheonan :=
  ⟨"유족", "제2조제3호", "“유족”이란 천안함 피격사건으로 인하여 사망한 46명의 장병의 배우자ㆍ직계존비속ㆍ형제자매를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조. 생존 장병과 유족 피해 회복 지원 대책. -/
abbrev assistance (survivorsAndFamilies physicalRecoveryPolicy mentalRecoveryPolicy
    economicRecoveryPolicy : Prop) : Prop :=
  survivorsAndFamilies ∧ physicalRecoveryPolicy ∧ mentalRecoveryPolicy ∧ economicRecoveryPolicy

end KoreanLaw.Cheonan
