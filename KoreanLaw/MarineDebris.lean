import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 해양폐기물 및 해양오염퇴적물 관리법 -/

namespace KoreanLaw.MarineDebris

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«폐기물» : LegalTerm .marineDebris :=
  ⟨"폐기물", "제2조제1호", "“폐기물”이란 「해양환경관리법」 제2조제4호에 따른 폐기물을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«배출» : LegalTerm .marineDebris :=
  ⟨"배출", "제2조제2호", "“배출”이란 「해양환경관리법」 제2조제3호에 따른 배출을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«해양» : LegalTerm .marineDebris :=
  ⟨"해양", "제2조제3호", "“해양”이란 「해양수산발전 기본법」 제3조제1호에 따른 해양을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«바닷가» : LegalTerm .marineDebris :=
  ⟨"바닷가", "제2조제4호", "“바닷가”란 「공간정보의 구축 및 관리 등에 관한 법률」 제6조제1항제4호에 따른 해안선으로부터 지적공부(地籍公簿)에 등록된 지역까지의 사이를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«해양폐기물» : LegalTerm .marineDebris :=
  ⟨"해양폐기물", "제2조제5호", "“해양폐기물”이란 해양 및 바닷가에 유입ㆍ투기ㆍ방치된 폐기물을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«해양오염퇴적물» : LegalTerm .marineDebris :=
  ⟨"해양오염퇴적물", "제2조제6호", "“해양오염퇴적물”이란 해양에 퇴적된 물질로서 「해양환경 보전 및 활용에 관한 법률」 제13조에 따른 해양환경기준을 초과하는 물질을 포함하고 있거나 사람의 건강, 재산, 생활환경 또는 자연환경에 해로운 영향을 미치는 물질을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«해역관리청» : LegalTerm .marineDebris :=
  ⟨"해역관리청", "제2조제7호", "“해역관리청”이란 「해양환경 보전 및 활용에 관한 법률」 제2조제8호에 따른 해역관리청을 말한다."⟩

/-- 제5조의2제1항. 설치 선언. -/
def «설치».«해양폐기물관리위원회» : Institution .marineDebris :=
  ⟨"해양폐기물관리위원회", "제5조의2제1항", .required, "해양폐기물 관리에 관한 사항을 심의ㆍ조정하기 위하여 해양수산부에 해양폐기물관리위원회(이하 “위원회”라 한다)를 둔다."⟩

/-- 제5조의2제6항. 설치 선언. -/
def «설치».«실무위원회» : Institution .marineDebris :=
  ⟨"실무위원회", "제5조의2제6항", .optional, "위원회의 업무를 효율적으로 지원하기 위하여 실무위원회를 둘 수 있다."⟩

/-- 제27조제1항. 설치 선언. -/
def «설치».«해양폐기물 및 해양오염퇴적물 관리센터» : Institution .marineDebris :=
  ⟨"해양폐기물 및 해양오염퇴적물 관리센터", "제27조제1항", .optional, "해양수산부장관은 해양폐기물 및 해양오염퇴적물에 대한 종합적이고 체계적인 관리를 위하여 해양폐기물 및 해양오염퇴적물 관리센터를 설치ㆍ운영할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제23조제3항. 해양폐기물관리업자의 권리·의무 승계 후 신고 기한. -/
abbrev succession (succeeded reportedWithinMonth : Prop) : Prop :=
  succeeded → reportedWithinMonth

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 해양폐기물 및 해양오염퇴적물 관리 기본계획의 수립 등 중 ‘10년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 10

/-- 제5조제2항. 해양폐기물 및 해양오염퇴적물 관리 기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제7조제7항. 폐기물의 해양배출 금지 등 중 ‘1개월 이내’. -/
abbrev bound7p7 (months : Nat) : Prop :=
  months ≤ 1

/-- 제8조제1항. 자연재해 등으로 인한 폐기물의 해양배출 중 각 호의 결합(모두). -/
abbrev allItems8p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제9조제1항. 폐기물의 매립 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제19조제1항. 해양폐기물관리업의 등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제20조. 등록의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem20 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제23조제3항. 권리ㆍ의무의 승계 중 ‘1개월 이내’. -/
abbrev bound23p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제24조제1항. 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제24조제1항. 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound24p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제24조제1항제2호. 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound24p1i2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제24조제1항제3호. 등록의 취소 등 중 ‘2회 이상’. -/
abbrev bound24p1i3 (times : Nat) : Prop :=
  times ≥ 2

/-- 제24조제1항제8호. 등록의 취소 등 중 ‘1년 이내’. -/
abbrev bound24p1i8 (years : Nat) : Prop :=
  years ≤ 1

/-- 제24조제1항제8호. 등록의 취소 등 중 ‘1년 이상’. -/
abbrev bound24p1i8n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제26조제1항. 전문기관의 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제26조제1항. 전문기관의 지정취소 등 중 ‘6개월 이내’. -/
abbrev bound26p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제26조제1항제2호. 전문기관의 지정취소 등 중 ‘6개월 이내’. -/
abbrev bound26p1i2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제26조제1항제3호. 전문기관의 지정취소 등 중 ‘2회 이상’. -/
abbrev bound26p1i3 (times : Nat) : Prop :=
  times ≥ 2

/-- 제28조. 대집행 중 각 호의 결합(어느 하나). -/
abbrev anyItem28 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제29조제1항. 행정적ㆍ재정적 및 기술적 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p1 (item1 item2 item3 item4 item5 item6 item6s2 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item6s2 ∨ item7

/-- 제31조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem31 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제35조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem35 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제35조. 벌칙 중 ‘3년 이하’. -/
abbrev bound35 (years : Nat) : Prop :=
  years ≤ 3

/-- 제35조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount35 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제36조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem36 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제36조. 벌칙 중 ‘2년 이하’. -/
abbrev bound36 (years : Nat) : Prop :=
  years ≤ 2

/-- 제36조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount36 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제37조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem37 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제37조. 벌칙 중 ‘1년 이하’. -/
abbrev bound37 (years : Nat) : Prop :=
  years ≤ 1

/-- 제37조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount37 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제38조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare38 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제39조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제39조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount39p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제39조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제39조제2항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount39p2 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.MarineDebris
