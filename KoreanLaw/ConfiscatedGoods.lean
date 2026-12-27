import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 몰수금품 등 처리에 관한 임시특례법 -/

namespace KoreanLaw.ConfiscatedGoods

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«이 법에서 몰수금품» : LegalTerm .confiscatedGoods :=
  ⟨"이 법에서 몰수금품", "제2조", "이 법에서 몰수금품이라 함은 다음 각 호의 어느 하나에 해당하는 자로부터 몰수한 무기류, 통신기재, 장비, 그 밖의 물품과 유가증권, 통화 등 공작금품으로서 확정판결에서 몰수되거나 「국가보안법」 제15조제2항 및 제22조에 따라 국고귀속명령된 것을 말한다.\n1. 북한괴뢰집단 및 그 구성원\n2. 북한괴뢰집단에 동조하는 반국가단체 및 그 구성원\n3. 제1호 및 제2호에 규정된 자로부터 지령을 받아 활동을 하는 자\n4. 북한괴뢰집단에 동조하여 반국가적인 활동을 하는 자"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조제2항. 몰수한 대한민국화폐 직접 사용액 공제와 국고 납부. -/
abbrev deposit (directUseOfConfiscatedKoreanMoney fromIntelligenceBudget toTreasury : Prop) (used
    deducted paid : Nat) : Prop :=
  directUseOfConfiscatedKoreanMoney → deducted = used ∧ paid = deducted ∧ fromIntelligenceBudget ∧ toTreasury

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조. 몰수금품의 정의 중 각 호의 결합(어느 하나). -/
abbrev anyItem2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

end KoreanLaw.ConfiscatedGoods
