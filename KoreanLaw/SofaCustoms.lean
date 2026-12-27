import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 대한민국과 아메리카합중국 간의 상호방위조약 제4조에 의한 시설과 구역 및 대한민국에서의 합중국군대의 지위에 관한 협정의 실시에 따른 관세법 등의 임시특례에 관한 법률 -/

namespace KoreanLaw.SofaCustoms

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항. 정의 선언. -/
def «정의».«군용선» : LegalTerm .sofaCustoms :=
  ⟨"군용선", "제2조제1항", "이 법에서 “군용선”(軍用船)이란 「대한민국과 아메리카합중국 간의 상호방위조약 제4조에 의한 시설과 구역 및 대한민국에서의 합중국군대의 지위에 관한 협정」(이하 “협정”이라 한다) 제10조에 따라 공용(公用)으로 운항되는 선박을 말한다."⟩

/-- 제2조제2항. 정의 선언. -/
def «정의».«군용기» : LegalTerm .sofaCustoms :=
  ⟨"군용기", "제2조제2항", "이 법에서 “군용기”(軍用機)란 협정 제10조에 따라 공용으로 운항되는 항공기를 말한다."⟩

/-- 제2조제3항. 정의 선언. -/
def «정의».«면세기관» : LegalTerm .sofaCustoms :=
  ⟨"면세기관", "제2조제3항", "이 법에서 “면세기관”이란 협정 제9조에 따른 관세와 그 밖의 과징금이 부과되지 아니하는 합중국군대(合衆國軍隊), 그 공인 조달기관과 비세출자금기관(非歲出資金機關)을 말한다."⟩

/-- 제2조제4항. 정의 선언. -/
def «정의».«면세대상자» : LegalTerm .sofaCustoms :=
  ⟨"면세대상자", "제2조제4항", "이 법에서 “면세대상자”란 협정 제1조에 따른 합중국군대의 구성원ㆍ군속(軍屬) 및 그들의 가족 또는 협정 제15조에 따른 초청계약자를 말한다."⟩

/-- 제2조제5항. 정의 선언. -/
def «정의».«비면세대상자» : LegalTerm .sofaCustoms :=
  ⟨"비면세대상자", "제2조제5항", "이 법에서 “비면세대상자”란 면세기관 및 면세대상자 외의 자를 말한다."⟩

/-- 제2조제6항. 정의 선언. -/
def «정의».«군납품» : LegalTerm .sofaCustoms :=
  ⟨"군납품", "제2조제6항", "이 법에서 “군납품”이란 면세기관이 아닌 자가 합중국군대의 전용(專用)에 제공하거나 합중국군대가 사용할 물품 또는 시설에 최종적으로 합체(合體)하기 위하여 수입하는 물품으로서 합중국군대가 해당 물품을 이러한 목적으로 사용한다는 것을 합중국군대의 권한 있는 기관에 의하여 증명된 것을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조제2항. 개항을 이용하지 않는 군용기 외국 왕래 시 준용. -/
abbrev customs (militaryPlane internationalTravel usesOpenPort paragraphOneApplies : Prop) : Prop :=
  militaryPlane ∧ internationalTravel ∧ ¬usesOpenPort → paragraphOneApplies

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조. 관세 등 각종 세금의 추징 중 각 호의 결합(어느 하나). -/
abbrev anyItem6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제7조제1항. 관세 면제 물품의 제조 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

end KoreanLaw.SofaCustoms
