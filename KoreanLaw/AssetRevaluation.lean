import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 자산재평가법 -/

namespace KoreanLaw.AssetRevaluation

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항. 정의 선언. -/
def «정의».«재평가» : LegalTerm .assetRevaluation :=
  ⟨"재평가", "제2조제1항", "이 법에서 “재평가”라 함은 법인 또는 개인의 기업에 소속된 자산을 현실에 적합한 가액으로 그 장부가액을 증액하는 것을 말한다."⟩

/-- 제2조제2항. 정의 선언. -/
def «정의».«평가액» : LegalTerm .assetRevaluation :=
  ⟨"평가액", "제2조제2항", "이 법에서 “평가액”이라 함은 대차대조표(貸借對照表를 備置하지 아니한 경우에는 財産目錄 또는 이에 準하는 帳簿書類 이하 같다)에 계상된 자산의 장부가액을 말한다. 이 경우 자산의 상각액을 그 자산의 장부가액에서 직접 감액하지 아니하고 감가상각누계액으로 계상하고 있을 때에는 그 감가상각누계액을 공제한 가액을 평가액으로 하고, 법인세법 제36조ㆍ제37조ㆍ제38조ㆍ제44조ㆍ제46조ㆍ제50조, 소득세법 제31조ㆍ제32조 또는 조세특례제한법 제23조의 규정에 의하여 손금 또는 필요경비로 산입된 금액을 당해고정자산의 장부가액에 계상하지 아니한 때에는 그 상당액을 장부가액에 합산한 가액을 평가액으로 한다."⟩

/-- 제2조제3항. 정의 선언. -/
def «정의».«재평가액» : LegalTerm .assetRevaluation :=
  ⟨"재평가액", "제2조제3항", "이 법에서 “재평가액”이라 함은 법인 또는 개인의 자산을 재평가함으로써 평가액이 증액되는 경우의 증액된 후의 평가액을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제28조제1항. 재평가일 전날 이월결손금 공제 후 적립할 비음수 잔액. -/
abbrev reserve (corporateRevaluation : Prop) (gain priorLoss reserveAmount : Nat) : Prop :=
  corporateRevaluation → reserveAmount = gain - priorLoss

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항제2호. 재평가일 중 ‘매년’의 주기. -/
abbrev annual4p1i2 (years : Nat) : Prop :=
  years = 1

/-- 제10조제3항. 납세의무의 승계 중 ‘2인이상’. -/
abbrev bound10p3 (people : Nat) : Prop :=
  people ≥ 2

end KoreanLaw.AssetRevaluation
