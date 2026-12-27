import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국제형사재판소 관할 범죄의 처벌 등에 관한 법률 -/

namespace KoreanLaw.InternationalCrimes

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«집단살해죄등» : LegalTerm .internationalCrimes :=
  ⟨"집단살해죄등", "제2조제1호", "“집단살해죄등”이란 제8조부터 제14조까지의 죄를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«국제형사재판소» : LegalTerm .internationalCrimes :=
  ⟨"국제형사재판소", "제2조제2호", "“국제형사재판소”란 1998년 7월 17일 이탈리아 로마에서 개최된 국제연합 전권외교회의에서 채택되어 2002년 7월 1일 발효된 「국제형사재판소에 관한 로마규정」(이하 “국제형사재판소규정”이라 한다)에 따라 설립된 재판소를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«제네바협약» : LegalTerm .internationalCrimes :=
  ⟨"제네바협약", "제2조제3호", "“제네바협약”이란 「육전에 있어서의 군대의 부상자 및 병자의 상태 개선에 관한 1949년 8월 12일자 제네바협약」(제1협약), 「해상에 있어서의 군대의 부상자, 병자 및 조난자의 상태 개선에 관한 1949년 8월 12일자 제네바협약」(제2협약), 「포로의 대우에 관한 1949년 8월 12일자 제네바협약」(제3협약) 및 「전시에 있어서의 민간인의 보호에 관한 1949년 8월 12일자 제네바협약」(제4협약)을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«외국인» : LegalTerm .internationalCrimes :=
  ⟨"외국인", "제2조제4호", "“외국인”이란 대한민국의 국적을 가지지 아니한 사람을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«노예화» : LegalTerm .internationalCrimes :=
  ⟨"노예화", "제2조제5호", "“노예화”란 사람에 대한 소유권에 부속되는 모든 권한의 행사를 말하며, 사람 특히 여성과 아동을 거래하는 과정에서 그러한 권한을 행사하는 것을 포함한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«강제임신» : LegalTerm .internationalCrimes :=
  ⟨"강제임신", "제2조제6호", "“강제임신”이란 주민의 민족적 구성에 영향을 미치거나 다른 중대한 국제법 위반을 실행할 의도로 강제로 임신시키거나 강제로 임신하게 된 여성을 정당한 사유 없이 불법적으로 감금하여 그 임신 상태를 유지하도록 하는 것을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«인도에 관한 국제법규에 따라 보호되는 사람» : LegalTerm .internationalCrimes :=
  ⟨"인도에 관한 국제법규에 따라 보호되는 사람", "제2조제7호", "“인도(人道)에 관한 국제법규에 따라 보호되는 사람”이란 다음 각 목의 어느 하나에 해당하는 사람을 말한다.\n가. 국제적 무력충돌의 경우에 제네바협약 및 「1949년 8월 12일자 제네바협약에 대한 추가 및 국제적 무력충돌의 희생자 보호에 관한 의정서」(제1의정서)에 따라 보호되는 부상자, 병자, 조난자, 포로 또는 민간인\n나. 비국제적 무력충돌의 경우에 부상자, 병자, 조난자 또는 적대행위에 직접 참여하지 아니한 사람으로서 무력충돌 당사자의 지배하에 있는 사람\n다. 국제적 무력충돌 또는 비국제적 무력충돌의 경우에 항복하거나 전투 능력을 잃은 적대 당사자 군대의 구성원이나 전투원"⟩

/-- 제16조제6항. 정의 선언. -/
def «정의».«국제형사재판소 직원» : LegalTerm .internationalCrimes :=
  ⟨"국제형사재판소 직원", "제16조제6항", "이 조에서 “국제형사재판소 직원”이란 재판관, 소추관, 부소추관, 사무국장 및 사무차장을 포함하여 국제형사재판소규정에 따라 국제형사재판소의 사무를 담당하는 사람을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제7조. 집단살해죄등의 국제형사재판소 유죄·무죄 확정판결에 따른 면소판결. -/
abbrev finalJudgment (convictedByICC acquittedByICC dismissal : Prop) : Prop :=
  convictedByICC ∨ acquittedByICC → dismissal

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제8조제1항. 집단살해죄 중 ‘7년 이상’. -/
abbrev bound8p1 (years : Nat) : Prop :=
  years ≥ 7

/-- 제8조제2항. 집단살해죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제8조제2항. 집단살해죄 중 ‘5년 이상’. -/
abbrev bound8p2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제8조제4항. 집단살해죄 중 ‘5년 이상’. -/
abbrev bound8p4 (years : Nat) : Prop :=
  years ≥ 5

/-- 제9조제1항. 인도에 반한 죄 중 ‘7년 이상’. -/
abbrev bound9p1 (years : Nat) : Prop :=
  years ≥ 7

/-- 제9조제2항. 인도에 반한 죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제9조제2항. 인도에 반한 죄 중 ‘5년 이상’. -/
abbrev bound9p2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제10조제1항. 사람에 대한 전쟁범죄 중 ‘7년 이상’. -/
abbrev bound10p1 (years : Nat) : Prop :=
  years ≥ 7

/-- 제10조제2항. 사람에 대한 전쟁범죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조제2항. 사람에 대한 전쟁범죄 중 ‘5년 이상’. -/
abbrev bound10p2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제10조제3항. 사람에 대한 전쟁범죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제10조제3항. 사람에 대한 전쟁범죄 중 ‘3년 이상’. -/
abbrev bound10p3 (years : Nat) : Prop :=
  years ≥ 3

/-- 제10조제4항. 사람에 대한 전쟁범죄 중 ‘1년 이상’. -/
abbrev bound10p4 (years : Nat) : Prop :=
  years ≥ 1

/-- 제10조제5항. 사람에 대한 전쟁범죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제10조제5항. 사람에 대한 전쟁범죄 중 ‘3년 이상’. -/
abbrev bound10p5 (years : Nat) : Prop :=
  years ≥ 3

/-- 제10조제6항. 사람에 대한 전쟁범죄 중 ‘7년 이상’. -/
abbrev bound10p6 (years : Nat) : Prop :=
  years ≥ 7

/-- 제11조제1항. 재산 및 권리에 대한 전쟁범죄 중 ‘3년 이상’. -/
abbrev bound11p1 (years : Nat) : Prop :=
  years ≥ 3

/-- 제11조제2항. 재산 및 권리에 대한 전쟁범죄 중 ‘3년 이상’. -/
abbrev bound11p2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제12조제1항. 인도적 활동이나 식별표장 등에 관한 전쟁범죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조제1항. 인도적 활동이나 식별표장 등에 관한 전쟁범죄 중 ‘3년 이상’. -/
abbrev bound12p1 (years : Nat) : Prop :=
  years ≥ 3

/-- 제12조제2항제1호. 인도적 활동이나 식별표장 등에 관한 전쟁범죄 중 ‘7년 이상’. -/
abbrev bound12p2i1 (years : Nat) : Prop :=
  years ≥ 7

/-- 제12조제2항제2호. 인도적 활동이나 식별표장 등에 관한 전쟁범죄 중 ‘5년 이상’. -/
abbrev bound12p2i2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제13조제1항. 금지된 방법에 의한 전쟁범죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제13조제1항. 금지된 방법에 의한 전쟁범죄 중 ‘3년 이상’. -/
abbrev bound13p1 (years : Nat) : Prop :=
  years ≥ 3

/-- 제13조제2항제1호. 금지된 방법에 의한 전쟁범죄 중 ‘7년 이상’. -/
abbrev bound13p2i1 (years : Nat) : Prop :=
  years ≥ 7

/-- 제13조제2항제2호. 금지된 방법에 의한 전쟁범죄 중 ‘5년 이상’. -/
abbrev bound13p2i2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제13조제3항. 금지된 방법에 의한 전쟁범죄 중 ‘3년 이상’. -/
abbrev bound13p3 (years : Nat) : Prop :=
  years ≥ 3

/-- 제14조제1항. 금지된 무기를 사용한 전쟁범죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조제1항. 금지된 무기를 사용한 전쟁범죄 중 ‘5년 이상’. -/
abbrev bound14p1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제14조제2항. 금지된 무기를 사용한 전쟁범죄 중 ‘7년 이상’. -/
abbrev bound14p2 (years : Nat) : Prop :=
  years ≥ 7

/-- 제15조제1항. 지휘관 등의 직무태만죄 중 ‘7년 이하’. -/
abbrev bound15p1 (years : Nat) : Prop :=
  years ≤ 7

/-- 제15조제2항. 지휘관 등의 직무태만죄 중 ‘5년 이하’. -/
abbrev bound15p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제15조제3항. 지휘관 등의 직무태만죄 중 ‘5년 이하’. -/
abbrev bound15p3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제16조제1항. 사법방해죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제16조제1항. 사법방해죄 중 ‘5년 이하’. -/
abbrev bound16p1 (years : Nat) : Prop :=
  years ≤ 5

end KoreanLaw.InternationalCrimes
