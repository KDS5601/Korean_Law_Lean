import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 공공감사에 관한 법률 -/

namespace KoreanLaw.PublicAudit

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«자체감사» : LegalTerm .publicAudit :=
  ⟨"자체감사", "제2조제1호", "“자체감사”란 중앙행정기관, 지방자치단체 및 공공기관의 감사기구의 장이 그 소속되어 있는 기관(그 소속 기관 및 소관 단체를 포함한다) 및 그 기관에 속한 자의 모든 업무와 활동 등을 조사ㆍ점검ㆍ확인ㆍ분석ㆍ검증하고 그 결과를 처리하는 것을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«중앙행정기관» : LegalTerm .publicAudit :=
  ⟨"중앙행정기관", "제2조제2호", "“중앙행정기관”이란 「정부조직법」 제2조에 따른 부ㆍ처ㆍ청과 감사원, 국가인권위원회, 국민권익위원회, 공정거래위원회, 금융위원회, 방송미디어통신위원회 및 그 밖에 대통령령으로 정하는 기관을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«지방자치단체» : LegalTerm .publicAudit :=
  ⟨"지방자치단체", "제2조제3호", "“지방자치단체”란 특별시ㆍ광역시ㆍ도(제주특별자치도를 제외한다. 이하 같다)ㆍ시ㆍ군ㆍ자치구 및 특별시ㆍ광역시ㆍ도의 교육청을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«공공기관» : LegalTerm .publicAudit :=
  ⟨"공공기관", "제2조제4호", "“공공기관”이란 「공공기관의 운영에 관한 법률」 제4조에 따라 지정된 기관(같은 법 제5조제4항에 따른 기타공공기관으로서 직원의 정원이 100명 미만인 기관은 제외한다)과 「감사원법」 제22조제1항 및 제23조에 따른 감사원 감사의 대상기관으로서 대통령령으로 정하는 기관 또는 단체를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«자체감사기구» : LegalTerm .publicAudit :=
  ⟨"자체감사기구", "제2조제5호", "“자체감사기구”란 중앙행정기관, 지방자치단체 및 공공기관에 설치되어 자체감사를 수행하는 기관 또는 부서를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«감사기구의 장» : LegalTerm .publicAudit :=
  ⟨"감사기구의 장", "제2조제6호", "“감사기구의 장”이란 자체감사기구의 업무를 총괄하고 감사담당자를 지휘ㆍ감독하는 사람 및 제6조제1항에 따른 합의제감사기구를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«감사담당자» : LegalTerm .publicAudit :=
  ⟨"감사담당자", "제2조제7호", "“감사담당자”란 자체감사기구에 소속되어 감사활동을 수행하는 사람을 말한다."⟩

/-- 제5조제3항. 설치 선언. -/
def «설치».«감사자문위원회» : Institution .publicAudit :=
  ⟨"감사자문위원회", "제5조제3항", .optional, "중앙행정기관등은 자체감사에 관하여 중앙행정기관등의 장 또는 감사기구의 장의 자문에 응하게 하기 위하여 대통령령으로 정하는 바에 따라 감사자문위원회를 둘 수 있다."⟩

/-- 제31조제1항. 설치 선언. -/
def «설치».«감사활동조정협의회» : Institution .publicAudit :=
  ⟨"감사활동조정협의회", "제31조제1항", .required, "감사원 감사(감사원이 「감사원법」에 따라 하는 감사를 말한다. 이하 같다), 자체감사 및 그 밖에 중앙행정기관등이 「감사원법」 외의 개별 관계 법령에 따라 하는 감사(이하 “감사원 감사등”이라 한다)제도의 개선ㆍ발전에 관한 사항을 협의ㆍ조정하기 위하여 감사원에 감사활동조정협의회(이하 “협의회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제4호. ‘공공기관’의 정의 중 ‘100명 미만’. -/
abbrev bound2i4 (people : Nat) : Prop :=
  people < 100

/-- 제6조제1항. 합의제감사기구의 운영 중 ‘3명 이상 7명 이하’. -/
abbrev bound6p1 (people : Nat) : Prop :=
  people ≥ 3 ∧ people ≤ 7

/-- 제9조제1항. 감사기구의 장의 임기 중 ‘2년 이상’. -/
abbrev bound9p1 (years : Nat) : Prop :=
  years ≥ 2

/-- 제10조. 감사기구의 장의 신분보장 중 각 호의 결합(어느 하나). -/
abbrev anyItem10 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제11조제1항제1호. 감사기구의 장의 자격 중 ‘3년 이상’. -/
abbrev bound11p1i1 (years : Nat) : Prop :=
  years ≥ 3

/-- 제11조제1항제2호. 감사기구의 장의 자격 중 ‘3년 이상’. -/
abbrev bound11p1i2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제11조제1항제3호. 감사기구의 장의 자격 중 ‘3년 이상’. -/
abbrev bound11p1i3 (years : Nat) : Prop :=
  years ≥ 3

/-- 제11조제1항제4호. 감사기구의 장의 자격 중 ‘3년 이상’. -/
abbrev bound11p1i4 (years : Nat) : Prop :=
  years ≥ 3

/-- 제11조제1항제5호. 감사기구의 장의 자격 중 ‘3년 이상’. -/
abbrev bound11p1i5 (years : Nat) : Prop :=
  years ≥ 3

/-- 제20조제3항. 자료 제출 요구 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation20p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제23조제1항. 감사결과의 통보 및 처리 중 ‘60일 이내’. -/
abbrev bound23p1 (days : Nat) : Prop :=
  days ≤ 60

/-- 제24조제1항. 징계 또는 문책사유의 시효정지 중 ‘10일 이내’. -/
abbrev bound24p1 (days : Nat) : Prop :=
  days ≤ 10

/-- 제25조제1항. 재심의신청 등 중 ‘1개월 이내’. -/
abbrev bound25p1 (months : Nat) : Prop :=
  months ≤ 1

/-- 제25조제5항. 재심의신청 등 중 ‘2개월 이내’. -/
abbrev bound25p5 (months : Nat) : Prop :=
  months ≤ 2

/-- 제31조제3항. 감사활동조정협의회의 설치 중 ‘20명 이내’. -/
abbrev bound31p3 (people : Nat) : Prop :=
  people ≤ 20

/-- 제40조. 벌칙 중 ‘3년 이하’. -/
abbrev bound40 (years : Nat) : Prop :=
  years ≤ 3

/-- 제40조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount40 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제41조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제41조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount41p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.PublicAudit
