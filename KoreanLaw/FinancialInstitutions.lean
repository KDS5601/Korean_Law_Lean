import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국제금융기구에의 가입조치에 관한 법률 -/

namespace KoreanLaw.FinancialInstitutions

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항. 정의 선언. -/
def «정의».«국제금융기구» : LegalTerm .financialInstitutions :=
  ⟨"국제금융기구", "제2조제1항", "이 법에서 “국제금융기구”란 다음 각 호의 어느 하나에 해당하는 기구를 말한다.\n1. 국제통화기금\n2. 국제부흥개발은행\n3. 국제개발협회\n4. 국제금융공사\n5. 아시아개발은행\n6. 아프리카개발기금\n7. 아프리카개발은행\n8. 상품공동기금\n9. 국제투자보증기구\n10. 유럽부흥개발은행\n11. 국제결제은행\n12. 미주개발은행\n13. 미주투자공사\n14. 다자투자기금\n15. 아시아 인프라 투자은행\n16. 아세안 및 한ㆍ중ㆍ일 거시경제조사기구\n17. 중미경제통합은행"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 국제금융기구 정위원과 대리위원의 원칙 및 국제결제은행의 한국은행 총재 정위원 특례. -/
abbrev representatives (internationalSettlements ministerMember governorDeputy governorMember :
    Prop) : Prop :=
  (¬internationalSettlements → ministerMember ∧ governorDeputy) ∧ (internationalSettlements
    → governorMember)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제1항. 출자대상기구와 출자금 중 각 호의 결합(어느 하나). -/
abbrev anyItem2p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 item17 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16 ∨ item17

/-- 제2조제4항. 출자대상기구와 출자금 중 ‘매년’의 주기. -/
abbrev annual2p4 (years : Nat) : Prop :=
  years = 1

end KoreanLaw.FinancialInstitutions
