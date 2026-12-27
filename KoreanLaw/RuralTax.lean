import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 농어촌특별세법 -/

namespace KoreanLaw.RuralTax

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항. 정의 선언. -/
def «정의».«감면» : LegalTerm .ruralTax :=
  ⟨"감면", "제2조제1항", "이 법에서 “감면”이란 「조세특례제한법」ㆍ「관세법」ㆍ「지방세법」 또는 「지방세특례제한법」에 따라 소득세ㆍ법인세ㆍ관세ㆍ취득세 또는 등록에 대한 등록면허세가 부과되지 아니하거나 경감되는 경우로서 다음 각 호의 어느 하나에 해당하는 것을 말한다.\n1. 비과세ㆍ세액면제ㆍ세액감면ㆍ세액공제 또는 소득공제\n2. 「조세특례제한법」 제72조제1항에 따른 조합법인 등에 대한 법인세 특례세율의 적용 또는 같은 법 제89조제1항 및 제89조의3에 따른 이자소득ㆍ배당소득에 대한 소득세 특례세율의 적용\n3. 「지방세법」 제15조제1항에 따른 취득세 특례세율의 적용"⟩

/-- 제2조제2항. 정의 선언. -/
def «정의».«본세» : LegalTerm .ruralTax :=
  ⟨"본세", "제2조제2항", "이 법에서 “본세”란 다음 각 호의 것을 말한다.\n1. 제5조제1항제1호에 따른 농어촌특별세의 경우에는 감면을 받는 해당 소득세ㆍ법인세ㆍ관세ㆍ취득세 또는 등록에 대한 등록면허세\n2. 제5조제1항제2호에 따른 농어촌특별세의 경우에는 소득세\n3. 삭제\n4. 제5조제1항제4호에 따른 농어촌특별세의 경우에는 개별소비세\n5. 제5조제1항제5호에 따른 농어촌특별세의 경우에는 증권거래세\n6. 제5조제1항제6호에 따른 농어촌특별세의 경우에는 취득세\n7. 제5조제1항제7호에 따른 농어촌특별세의 경우에는 레저세\n8. 제5조제1항제8호에 따른 농어촌특별세의 경우에는 종합부동산세"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제9조제2항. 본세 미분납 시 농어촌특별세 분납 허용 요건. -/
abbrev installments (belowMainTaxThreshold mainNotSplit underDecree maySplit : Prop) (amount : Nat)
    : Prop :=
  belowMainTaxThreshold ∧ mainNotSplit ∧ 5000000 < amount ∧ underDecree → maySplit

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제1항. 정의 중 각 호의 결합(어느 하나). -/
abbrev anyItem2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제3조. 납세의무자 중 각 호의 결합(어느 하나). -/
abbrev anyItem3 (item1 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제4조. 비과세 중 각 호의 결합(어느 하나). -/
abbrev anyItem4 (item1 item2 item3 item3s2 item3s3 item4 item4s2 item4s3 item5 item6 item7 item7s2 item8 item9 item10 item10s2 item10s3 item10s4 item10s5 item11 item11s2 item11s3 item11s4 item12 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item3s3 ∨ item4 ∨ item4s2 ∨ item4s3 ∨ item5 ∨ item6 ∨ item7 ∨ item7s2 ∨ item8 ∨ item9 ∨ item10 ∨ item10s2 ∨ item10s3 ∨ item10s4 ∨ item10s5 ∨ item11 ∨ item11s2 ∨ item11s3 ∨ item11s4 ∨ item12

end KoreanLaw.RuralTax
