import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 모자보건법 -/

namespace KoreanLaw.MaternalHealth

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«임산부» : LegalTerm .maternalHealth :=
  ⟨"임산부", "제2조제1호", "“임산부”란 임신 중이거나 분만 후 6개월 미만인 여성을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«모성» : LegalTerm .maternalHealth :=
  ⟨"모성", "제2조제2호", "“모성”이란 임산부와 가임기(可姙期) 여성을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«영유아» : LegalTerm .maternalHealth :=
  ⟨"영유아", "제2조제3호", "“영유아”란 출생 후 6년 미만인 사람을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«신생아» : LegalTerm .maternalHealth :=
  ⟨"신생아", "제2조제4호", "“신생아”란 출생 후 28일 이내의 영유아를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«미숙아» : LegalTerm .maternalHealth :=
  ⟨"미숙아", "제2조제5호", "“미숙아(未熟兒)”란 신체의 발육이 미숙한 채로 출생한 영유아로서 대통령령으로 정하는 기준에 해당하는 영유아를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«선천성이상아» : LegalTerm .maternalHealth :=
  ⟨"선천성이상아", "제2조제6호", "“선천성이상아(先天性異常兒)”란 선천성 기형(奇形) 또는 변형(變形)이 있거나 염색체에 이상이 있는 영유아로서 대통령령으로 정하는 기준에 해당하는 영유아를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«인공임신중절수술» : LegalTerm .maternalHealth :=
  ⟨"인공임신중절수술", "제2조제7호", "“인공임신중절수술”이란 태아가 모체 밖에서는 생명을 유지할 수 없는 시기에 태아와 그 부속물을 인공적으로 모체 밖으로 배출시키는 수술을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«모자보건사업» : LegalTerm .maternalHealth :=
  ⟨"모자보건사업", "제2조제8호", "“모자보건사업”이란 모성과 영유아에게 전문적인 보건의료서비스 및 그와 관련된 정보를 제공하고, 모성의 생식건강(生殖健康) 관리와 임신ㆍ출산ㆍ양육 지원을 통하여 이들이 신체적ㆍ정신적ㆍ사회적으로 건강을 유지하게 하는 사업을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«산후조리업» : LegalTerm .maternalHealth :=
  ⟨"산후조리업", "제2조제10호", "“산후조리업(産後調理業)”이란 산후조리 및 요양 등에 필요한 인력과 시설을 갖춘 곳(이하 “산후조리원”이라 한다)에서 분만 직후의 임산부나 출생 직후의 영유아에게 급식ㆍ요양과 그 밖에 일상생활에 필요한 편의를 제공하는 업(業)을 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«난임» : LegalTerm .maternalHealth :=
  ⟨"난임", "제2조제11호", "“난임(難姙)”이란 부부(사실상의 혼인관계에 있는 경우를 포함한다. 이하 이 호에서 같다)가 피임을 하지 아니한 상태에서 부부간 정상적인 성생활을 하고 있음에도 불구하고 1년이 지나도 임신이 되지 아니하는 상태를 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«보조생식술» : LegalTerm .maternalHealth :=
  ⟨"보조생식술", "제2조제12호", "“보조생식술”이란 임신을 목적으로 자연적인 생식과정에 인위적으로 개입하는 의료행위로서 인간의 정자와 난자의 채취 등 보건복지부령으로 정하는 시술을 말한다."⟩

/-- 제11조의4제1항. 설치 선언. -/
def «설치».«중앙난임ㆍ임산부심리상담센터» : Institution .maternalHealth :=
  ⟨"중앙난임ㆍ임산부심리상담센터", "제11조의4제1항", .optional, "보건복지부장관은 난임 극복, 산전ㆍ산후우울증 극복 및 유산ㆍ사산 예방을 위한 다음 각 호의 업무를 전문적이고 체계적으로 수행하기 위하여 중앙난임ㆍ임산부심리상담센터(이하 “중앙상담센터”라 한다)를 설치ㆍ운영할 수 있다.\n1. 산전ㆍ산후우울증 관련 검사\n2. 난임 극복, 산전ㆍ산후우울증 극복 및 유산ㆍ사산 예방 관련 상담 및 교육\n3. 제2항에 따른 권역별 난임ㆍ임산부심리상담센터 종사자에 대한 교육\n4. 제2항에 따른 권역별 난임ㆍ임산부심리상담센터와의 정보 교류 및 협력\n5. 난임 극복, 산전ㆍ산후우울증 극복 및 유산ㆍ사산 예방을 위한 조사 및 연구\n6. 그 밖에 난임 극복, 산전ㆍ산후우울증 극복 및 유산ㆍ사산 예방을 위하여 보건복지부장관이 정하는 업무"⟩

/-- 제11조의4제2항. 설치 선언. -/
def «설치».«난임ㆍ임산부심리상담센터» : Institution .maternalHealth :=
  ⟨"난임ㆍ임산부심리상담센터", "제11조의4제2항", .optional, "특별시장ㆍ광역시장ㆍ특별자치시장ㆍ도지사 또는 특별자치도지사(이하 “시ㆍ도지사”라 한다)는 난임 극복, 산전ㆍ산후우울증 극복 및 유산ㆍ사산 예방 관련 상담 및 교육 등의 업무를 전문적으로 수행하기 위하여 권역별 난임ㆍ임산부심리상담센터(이하 “권역별 상담센터”라 한다)를 설치ㆍ운영할 수 있다."⟩

/-- 제16조제1항. 설치 선언. -/
def «설치».«인구보건복지협회» : Institution .maternalHealth :=
  ⟨"인구보건복지협회", "제16조제1항", .required, "모자보건사업 및 출산 지원에 관한 조사ㆍ연구ㆍ교육 및 홍보 등의 업무를 하기 위하여 인구보건복지협회(이하 “협회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제24조. 모자보건사업에서 알게 된 타인의 비밀 누설ㆍ공표 금지와 특별규정 예외. -/
abbrev confidentiality (learnedAtWork statutoryException disclosed published : Prop) : Prop :=
  learnedAtWork ∧ ¬statutoryException → ¬disclosed ∧ ¬published

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제1호. ‘임산부’의 정의 중 ‘6개월 미만’. -/
abbrev bound2i1 (months : Nat) : Prop :=
  months < 6

/-- 제2조제3호. ‘영유아’의 정의 중 ‘6년 미만’. -/
abbrev bound2i3 (years : Nat) : Prop :=
  years < 6

/-- 제2조제4호. ‘신생아’의 정의 중 ‘28일 이내’. -/
abbrev bound2i4 (days : Nat) : Prop :=
  days ≤ 28

/-- 제10조의5제2항. 임산부의 정신건강 증진을 위한 지원 중 각 호의 결합(모두). -/
abbrev allItems10s5p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제10조의6제2항. 중앙모자의료센터 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s6p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제11조제2항. 난임ㆍ유산ㆍ사산 극복 지원사업 중 각 호의 결합(모두). -/
abbrev allItems11p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제11조제3항. 난임ㆍ유산ㆍ사산 극복 지원사업 중 각 호의 결합(모두). -/
abbrev allItems11p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제11조의3제3항. 난임시술 의료기관의 지정 등 중 ‘3년마다’. -/
abbrev cycle11s3p3 (years : Nat) : Prop :=
  years = 3

/-- 제11조의6제2항. 통계관리 등 중 각 호의 결합(모두). -/
abbrev allItems11s6p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제14조제1항. 인공임신중절수술의 허용한계 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제15조의2. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem15s2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제15조의3제1항. 산후조리업의 승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem15s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조의3제2항. 산후조리업의 승계 중 ‘1개월 이내’. -/
abbrev bound15s3p2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제15조의5제1항. 건강진단 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15s5p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조의8. 시정명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem15s8 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제15조의8. 시정명령 중 ‘3개월 이내’. -/
abbrev bound15s8 (months : Nat) : Prop :=
  months ≤ 3

/-- 제15조의9제1항. 산후조리원의 폐쇄 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15s9p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조의9제1항. 산후조리원의 폐쇄 등 중 ‘6개월 이내’. -/
abbrev bound15s9p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제15조의9제2항. 산후조리원의 폐쇄 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15s9p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제15조의9제2항제2호. 산후조리원의 폐쇄 등 중 ‘3개월 이내’. -/
abbrev bound15s9p2i2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제15조의11제1항. 과징금 중 ‘3천만원 이하’(원 단위). -/
abbrev amount15s11p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제15조의12제1항. 행정제재처분 효과의 승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem15s12p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조의19제2항. 산후조리도우미의 자격 중 각 호의 결합(어느 하나). -/
abbrev anyItem15s19p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제15조의19제4항. 산후조리도우미의 자격 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation15s19p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제15조의21제1항. 산후조리 관련 실태조사 중 ‘3년마다’. -/
abbrev cycle15s21p1 (years : Nat) : Prop :=
  years = 3

/-- 제15조의21제2항. 산후조리 관련 실태조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation15s21p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제21조제1항제1호. 경비의 보조 중 ‘3분의 2 이내’. -/
abbrev ratio21p1i1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≤ 2 * base

/-- 제21조제1항제2호. 경비의 보조 중 ‘2분의 1 이내’. -/
abbrev ratio21p1i2 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≤ 1 * base

/-- 제23조제1항. 위반사실 등의 공표 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제26조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p1 (item1 item3 item4 : Prop) : Prop :=
  item1 ∨ item3 ∨ item4

/-- 제26조제1항. 벌칙 중 ‘1년 이하’. -/
abbrev bound26p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제26조제1항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount26p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제26조제2항. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount26p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제26조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제26조제3항. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount26p3 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제26조의2. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare26s2 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제27조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p1 (item1 item1s2 item2 item2s2 item3 item3s2 item4 item5 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item2s2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item5

/-- 제27조제1항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount27p1 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제27조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제27조제2항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount27p2 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.MaternalHealth
