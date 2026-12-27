import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 실용신안법 -/

namespace KoreanLaw.UtilityModels

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«고안» : LegalTerm .utilityModels :=
  ⟨"고안", "제2조제1호", "“고안”이란 자연법칙을 이용한 기술적 사상의 창작을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«등록실용신안» : LegalTerm .utilityModels :=
  ⟨"등록실용신안", "제2조제2호", "“등록실용신안”이란 실용신안등록을 받은 고안을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«실시» : LegalTerm .utilityModels :=
  ⟨"실시", "제2조제3호", "“실시”란 고안에 관한 물품을 생산ㆍ사용ㆍ양도ㆍ대여ㆍ수출 또는 수입하거나 그 물품의 양도 또는 대여의 청약(양도 또는 대여를 위한 전시를 포함한다. 이하 같다)을 하는 행위를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제32조제4항. 제1항·제3항 통상실시권자의 권리자 등 대가 지급과 귀책 없는 지급불능 시 공탁. -/
abbrev consideration (licensed unableWithoutFault paid deposited : Prop) : Prop :=
  (licensed ∧ ¬unableWithoutFault → paid) ∧ (licensed ∧ unableWithoutFault → deposited)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 실용신안등록의 요건 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제4조제3항. 실용신안등록의 요건 중 각 호의 결합(모두). -/
abbrev allItems4p3 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제4조제4항. 실용신안등록의 요건 중 각 호의 결합(모두). -/
abbrev allItems4p4 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제6조. 실용신안등록을 받을 수 없는 고안 중 각 호의 결합(어느 하나). -/
abbrev anyItem6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제7조제4항. 선출원 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제8조제3항. 실용신안등록출원 중 각 호의 결합(모두). -/
abbrev allItems8p3 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제8조제4항. 실용신안등록출원 중 각 호의 결합(모두). -/
abbrev allItems8p4 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제10조제6항. 변경출원 중 ‘3개월 이내’. -/
abbrev bound10p6 (months : Nat) : Prop :=
  months ≤ 3

/-- 제12조제2항. 실용신안등록출원심사의 청구 중 ‘3년 이내’. -/
abbrev bound12p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제12조제3항. 실용신안등록출원심사의 청구 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제13조. 실용신안등록거절결정 중 각 호의 결합(어느 하나). -/
abbrev anyItem13 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제14조제1항. 거절이유통지 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조제1항. 등록료 중 ‘매년’의 주기. -/
abbrev annual16p1 (years : Nat) : Prop :=
  years = 1

/-- 제21조제2항. 실용신안권의 설정등록 및 등록공고 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제22조의3제2항. 등록지연에 따른 실용신안권의 존속기간의 연장등록출원 중 ‘3개월 이내’. -/
abbrev bound22s3p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제22조의4. 등록지연에 따른 실용신안권의 존속기간의 연장등록거절결정 중 각 호의 결합(어느 하나). -/
abbrev anyItem22s4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제24조. 실용신안권의 효력이 미치지 아니하는 범위 중 각 호의 결합(어느 하나). -/
abbrev anyItem24 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제26조제1항. 무효심판청구 등록 전의 실시에 의한 통상실시권 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제27조제2항. 디자인권의 존속기간 만료 후의 통상실시권 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제30조의2제1항. 실용신안등록취소신청 중 각 호의 결합(어느 하나). -/
abbrev anyItem30s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조제1항. 실용신안등록의 무효심판 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제31조의2제1항. 실용신안권의 존속기간의 연장등록의 무효심판 중 각 호의 결합(어느 하나). -/
abbrev anyItem31s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제38조. 출원심사청구시기의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem38 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제40조제1항. 결정에 의하여 실용신안등록출원으로 되는 국제출원 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제45조제1항. 침해죄 중 ‘7년 이하’. -/
abbrev bound45p1 (years : Nat) : Prop :=
  years ≤ 7

/-- 제45조제1항. 침해죄 중 ‘1억원 이하’(원 단위). -/
abbrev amount45p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제46조. 비밀누설죄 등 중 ‘5년 이하’. -/
abbrev bound46 (years : Nat) : Prop :=
  years ≤ 5

/-- 제46조. 비밀누설죄 등 중 ‘5천만원 이하’(원 단위). -/
abbrev amount46 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제47조제1항. 위증죄 중 ‘5년 이하’. -/
abbrev bound47p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제47조제1항. 위증죄 중 ‘5천만원 이하’(원 단위). -/
abbrev amount47p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제48조. 허위표시의 죄 중 ‘3년 이하’. -/
abbrev bound48 (years : Nat) : Prop :=
  years ≤ 3

/-- 제48조. 허위표시의 죄 중 ‘3천만원 이하’(원 단위). -/
abbrev amount48 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제49조. 거짓행위의 죄 중 ‘3년 이하’. -/
abbrev bound49 (years : Nat) : Prop :=
  years ≤ 3

/-- 제49조. 거짓행위의 죄 중 ‘3천만원 이하’(원 단위). -/
abbrev amount49 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제49조의2제1항. 비밀유지명령 위반죄 중 ‘5년 이하’. -/
abbrev bound49s2p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제49조의2제1항. 비밀유지명령 위반죄 중 ‘5천만원 이하’(원 단위). -/
abbrev amount49s2p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제49조의3. 외국에의 출원 금지 또는 비밀취급명령 위반죄 중 ‘5년 이하’. -/
abbrev bound49s3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제49조의3. 외국에의 출원 금지 또는 비밀취급명령 위반죄 중 ‘5천만원 이하’(원 단위). -/
abbrev amount49s3 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제50조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare50 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제50조제1호. 양벌규정 중 ‘3억원 이하’(원 단위). -/
abbrev amount50i1 (won : Nat) : Prop :=
  won ≤ 300000000

/-- 제50조제2호. 양벌규정 중 ‘6천만원 이하’(원 단위). -/
abbrev amount50i2 (won : Nat) : Prop :=
  won ≤ 60000000

/-- 제50조제3호. 양벌규정 중 ‘1억원 이하’(원 단위). -/
abbrev amount50i3 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제52조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem52p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제52조제1항. 과태료 중 ‘50만원 이하’(원 단위). -/
abbrev amount52p1 (won : Nat) : Prop :=
  won ≤ 500000

end KoreanLaw.UtilityModels
