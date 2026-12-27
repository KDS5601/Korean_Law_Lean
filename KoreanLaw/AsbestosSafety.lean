import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 석면안전관리법 -/

namespace KoreanLaw.AsbestosSafety

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«석면» : LegalTerm .asbestosSafety :=
  ⟨"석면", "제2조제1호", "“석면”(石綿)이란 자연적으로 생성되며 섬유상 형태를 갖는 규산염(硅酸鹽) 광물류로서 기후에너지환경부령으로 정하는 물질을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«석면함유제품» : LegalTerm .asbestosSafety :=
  ⟨"석면함유제품", "제2조제2호", "“석면함유제품”이란 석면을 포함하고 있는 제품으로서 제11조제1항에 따른 석면함유가능물질을 가공ㆍ변형한 제품을 제외한 제품을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«개발사업» : LegalTerm .asbestosSafety :=
  ⟨"개발사업", "제2조제3호", "“개발사업”이란 국가 또는 지방자치단체로부터 승인ㆍ허가ㆍ면허 등(신고에 대한 수리를 포함하며, 이하 “승인등”이라 한다)을 받아 시행하는 다음 각 목의 사업으로서 석면이 비산(飛散)되거나 비산될 가능성이 있는 대통령령으로 정하는 사업을 말한다.\n가. 「환경영향평가법」 제22조에 따른 환경영향평가 대상사업\n나. 「환경영향평가법」 제43조에 따른 소규모 환경영향평가 대상사업\n다. 그 밖에 건축물의 건축, 토석채취 등에 따라 석면에 대한 관리가 필요한 사업"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«승인기관» : LegalTerm .asbestosSafety :=
  ⟨"승인기관", "제2조제4호", "“승인기관”이란 개발사업에 대한 승인등을 하는 기관을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«건축물석면지도» : LegalTerm .asbestosSafety :=
  ⟨"건축물석면지도", "제2조제5호", "“건축물석면지도”란 건축물의 천장, 바닥, 벽면, 배관 및 담장 등에 대하여 석면 함유물질의 위치, 면적 및 상태 등을 표시하여 나타낸 지도를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«석면건축자재» : LegalTerm .asbestosSafety :=
  ⟨"석면건축자재", "제2조제6호", "“석면건축자재”란 석면을 포함하고 있는 건축자재로서 기후에너지환경부령으로 정하는 것을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제41조제1항. 석면해체작업감리인의 등록을 취소하려는 경우 청문을 해야 한다. 해당 처분의 근거와 권한은 별도로 확인한다. -/
abbrev priorHearing (competentAuthority specifiedDispositionIntended hearingHeld : Prop) : Prop :=
  competentAuthority ∧ specifiedDispositionIntended → hearingHeld

/-- 제43조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
제42조제2항에 따라 위탁받은 업무에 종사하는 관계 전문기관의 임직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 석면관리 기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 석면관리 기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제6조제1항. 시행계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual6p1 (years : Nat) : Prop :=
  years = 1

/-- 제7조제3항. 실태조사 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation7p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제21조제1항. 건축물석면조사 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조제1항. 건축물석면조사 중 ‘1년 이내’. -/
abbrev bound21p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제21조제2항. 건축물석면조사 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조제1항. 건축물석면조사 결과에 따른 조치 중 ‘1개월 이내’. -/
abbrev bound22p1 (months : Nat) : Prop :=
  months ≤ 1

/-- 제23조제1항. 석면건축물안전관리인의 지정 등 중 ‘1명 이상’. -/
abbrev bound23p1 (people : Nat) : Prop :=
  people ≥ 1

/-- 제30조의3. 등록의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem30s3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제30조의6제1항. 석면해체작업감리인의 등록 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem30s6p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제30조의6제1항. 석면해체작업감리인의 등록 취소 등 중 ‘6개월 이내’. -/
abbrev bound30s6p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제30조의6제1항제4호. 석면해체작업감리인의 등록 취소 등 중 ‘2개월 이내’. -/
abbrev bound30s6p1i4 (months : Nat) : Prop :=
  months ≤ 2

/-- 제30조의6제1항제5호. 석면해체작업감리인의 등록 취소 등 중 ‘3회 이상’. -/
abbrev bound30s6p1i5 (times : Nat) : Prop :=
  times ≥ 3

/-- 제30조의6제2항. 석면해체작업감리인의 등록 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem30s6p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제34조제1항. 석면환경센터의 지정 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제44조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem44 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제44조. 벌칙 중 ‘5년 이하’. -/
abbrev bound44 (years : Nat) : Prop :=
  years ≤ 5

/-- 제44조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount44 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제45조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem45 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제45조. 벌칙 중 ‘3년 이하’. -/
abbrev bound45 (years : Nat) : Prop :=
  years ≤ 3

/-- 제45조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount45 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제46조. 벌칙 중 ‘2년 이하’. -/
abbrev bound46 (years : Nat) : Prop :=
  years ≤ 2

/-- 제46조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount46 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제47조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem47 (item1 item2 item3 item3s2 item3s3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item3s3 ∨ item4 ∨ item5

/-- 제47조. 벌칙 중 ‘1년 이하’. -/
abbrev bound47 (years : Nat) : Prop :=
  years ≤ 1

/-- 제47조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount47 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제47조의2. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount47s2 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제48조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare48 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제49조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제49조제1항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount49p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제49조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제49조제2항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount49p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제49조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p3 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제49조제3항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount49p3 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제49조제4항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p4 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제49조제4항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount49p4 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.AsbestosSafety
