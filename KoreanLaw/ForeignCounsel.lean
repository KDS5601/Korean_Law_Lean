import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 외국법자문사법 -/

namespace KoreanLaw.ForeignCounsel

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«변호사» : LegalTerm .foreignCounsel :=
  ⟨"변호사", "제2조제1호", "“변호사”란 「변호사법」에 따른 변호사를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«외국변호사» : LegalTerm .foreignCounsel :=
  ⟨"외국변호사", "제2조제2호", "“외국변호사”란 외국에서 변호사에 해당하는 법률 전문직의 자격을 취득하여 보유한 사람을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«외국법자문사» : LegalTerm .foreignCounsel :=
  ⟨"외국법자문사", "제2조제3호", "“외국법자문사”란 외국변호사의 자격을 취득한 후 제6조에 따라 법무부장관으로부터 자격승인을 받고 제10조제1항에 따라 대한변호사협회에 등록한 사람을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«외국법자문법률사무소» : LegalTerm .foreignCounsel :=
  ⟨"외국법자문법률사무소", "제2조제4호", "“외국법자문법률사무소”란 외국법사무를 수행하기 위하여 이 법에 따라 개설하는 사무소를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«원자격국» : LegalTerm .foreignCounsel :=
  ⟨"원자격국", "제2조제5호", "“원자격국(原資格國)”이란 외국변호사가 그 자격을 취득한 후 법률사무 수행에 필요한 절차를 마친 국가로서 대한민국에서 그 국가의 법령 등에 관한 자문 업무 등을 수행할 수 있도록 법무부장관이 지정한 국가를 말한다. 다만, 어느 국가 내에 지역적으로 한정된 자격이 부여되는 여러 개의 도(道)ㆍ주(州)ㆍ성(省)ㆍ자치구 등이 있는 경우에는 그 국가의 법령 등에 따라 그 자격이 통용되는 지역의 전부를 원자격국으로 본다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«외국법사무» : LegalTerm .foreignCounsel :=
  ⟨"외국법사무", "제2조제6호", "“외국법사무”란 원자격국의 법령(원자격국에서 효력을 가지거나 가졌던 것을 말한다. 이하 같다)에 관한 자문 등 제24조에 따라 외국법자문사가 수행하도록 허용된 업무를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«국제중재사건» : LegalTerm .foreignCounsel :=
  ⟨"국제중재사건", "제2조제7호", "“국제중재사건”이란 대한민국을 중재지로 하고, 대한민국 외 국가의 법령, 대한민국과 외국 간 체결된 조약, 대한민국 외 국가 간 조약 또는 일반적으로 승인된 국제관습법이 적용되거나 또는 적용될 수 있는 민사ㆍ상사의 중재사건을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«자유무역협정등» : LegalTerm .foreignCounsel :=
  ⟨"자유무역협정등", "제2조제8호", "“자유무역협정등”이란 명칭 여하를 불문하고 대한민국이 외국(국가연합, 경제공동체 등 국가의 연합체를 포함한다) 또는 국제기구와 외국법사무 분야를 포함한 포괄적인 교역의 자유화를 내용으로 하여 체결하고 그 효력이 발생한 모든 합의를 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«합작법무법인» : LegalTerm .foreignCounsel :=
  ⟨"합작법무법인", "제2조제9호", "“합작법무법인”이란 외국법사무와 이 법에서 규정하는 국내법사무 등을 수행하기 위하여 이 법에 따라 설립된 법인을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«국내 합작참여자» : LegalTerm .foreignCounsel :=
  ⟨"국내 합작참여자", "제2조제10호", "“국내 합작참여자”란 합작법무법인 설립에 참여하는 「변호사법」에 따른 법무법인, 법무법인(유한) 또는 법무조합을 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«외국 합작참여자» : LegalTerm .foreignCounsel :=
  ⟨"외국 합작참여자", "제2조제11호", "“외국 합작참여자”란 합작법무법인 설립에 참여하는 자로서 제35조의2제1항에 따라 법무부장관이 고시하는 자유무역협정등 당사국에서 그 법적 형태를 불문하고 법률사무의 수행을 주된 목적으로 설립된 자를 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«합작참여자» : LegalTerm .foreignCounsel :=
  ⟨"합작참여자", "제2조제12호", "“합작참여자”란 국내 합작참여자 및 외국 합작참여자를 말한다."⟩

/-- 제14조제1항. 설치 선언. -/
def «설치».«외국법자문사등록심사위원회» : Institution .foreignCounsel :=
  ⟨"외국법자문사등록심사위원회", "제14조제1항", .required, "다음 각 호의 사항을 심사하기 위하여 대한변호사협회에 외국법자문사등록심사위원회를 둔다.\n1. 제12조에 따른 등록거부 또는 등록의 갱신거부에 관한 사항\n2. 제13조제1항제3호 단서 및 같은 조 제2항에 따른 등록취소에 관한 사항"⟩

/-- 제31조제2항. 설치 선언. -/
def «설치».«외국법자문사광고심사위원회» : Institution .foreignCounsel :=
  ⟨"외국법자문사광고심사위원회", "제31조제2항", .required, "제1항의 광고에 관한 사항을 심사하기 위하여 대한변호사협회에 외국법자문사광고심사위원회를 둔다."⟩

/-- 제38조제2항. 설치 선언. -/
def «설치».«외국법자문사징계위원회» : Institution .foreignCounsel :=
  ⟨"외국법자문사징계위원회", "제38조제2항", .required, "법무부와 대한변호사협회에 각각 외국법자문사징계위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제35조의5제3항. 합작법무법인의 성립 시점. 주사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

/-- 제35조의6제2항. 합작법무법인 이외의 자가 합작법무법인 또는 유사 명칭을 사용하는 금지행위. -/
abbrev reservedName (entitledEntity usesExact usesSimilar : Prop) : Prop :=
  ¬entitledEntity ∧ (usesExact ∨ usesSimilar)

/-- 제35조의29제2항. 합작법무법인의 설립인가를 취소하려는 경우 청문을 해야 한다. 해당 처분의 근거와 권한은 별도로 확인한다. -/
abbrev priorHearing (competentAuthority specifiedDispositionIntended hearingHeld : Prop) : Prop :=
  competentAuthority ∧ specifiedDispositionIntended → hearingHeld

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 직무 경력 중 ‘3년 이상’. -/
abbrev bound4p1 (years : Nat) : Prop :=
  years ≥ 3

/-- 제4조제3항. 직무 경력 중 ‘2년 이내’. -/
abbrev bound4p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제5조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem5 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제6조제1항. 자격승인 등 중 각 호의 결합(모두). -/
abbrev allItems6p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제7조제1항. 자격승인 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제7조제2항. 자격승인 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제7조제2항제4호. 자격승인 취소 중 ‘1년 이내’. -/
abbrev bound7p2i4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제7조제2항제5호. 자격승인 취소 중 ‘3년 이내’. -/
abbrev bound7p2i5 (years : Nat) : Prop :=
  years ≤ 3

/-- 제12조제1항. 등록거부 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제12조제2항. 등록거부 등 중 ‘3개월 이내’. -/
abbrev bound12p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제13조제1항. 등록취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제13조제2항. 등록취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조제1항. 설립인가 중 각 호의 결합(모두). -/
abbrev allItems16p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제16조제1항제1호. 설립인가 중 ‘5년 이상’. -/
abbrev bound16p1i1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제16조제1항제3호. 설립인가 중 ‘3년 이상’. -/
abbrev bound16p1i3 (years : Nat) : Prop :=
  years ≥ 3

/-- 제16조제1항제3호. 설립인가 중 ‘5년 이상’. -/
abbrev bound16p1i3n2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제16조제3항. 설립인가 중 ‘3개월 이내’. -/
abbrev bound16p3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제18조제1항. 외국법자문법률사무소의 등록 중 ‘3개월 이내’. -/
abbrev bound18p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제18조제4항. 외국법자문법률사무소의 등록 중 ‘1개월 이내’. -/
abbrev bound18p4 (months : Nat) : Prop :=
  months ≤ 1

/-- 제19조제1항. 설립인가의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제19조제1항제3호. 설립인가의 취소 중 ‘3개월 이내’. -/
abbrev bound19p1i3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제19조제1항제8호. 설립인가의 취소 중 ‘3개월 이내’. -/
abbrev bound19p1i8 (months : Nat) : Prop :=
  months ≤ 3

/-- 제23조제3항. 외국법자문법률사무소의 운영 등 중 ‘2명 이상’. -/
abbrev bound23p3 (people : Nat) : Prop :=
  people ≥ 2

/-- 제24조의2제2항. 외국법자문사 아닌 외국변호사의 국제중재사건 대리 중 ‘90일 이상’. -/
abbrev bound24s2p2 (days : Nat) : Prop :=
  days ≥ 90

/-- 제25조제1항. 업무수행의 방식 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제29조제1항. 체류 의무 중 ‘180일 이상’. -/
abbrev bound29p1 (days : Nat) : Prop :=
  days ≥ 180

/-- 제34조의5제1항. 공동 사건 처리 등의 신고 중 ‘매년’의 주기. -/
abbrev annual34s5p1 (years : Nat) : Prop :=
  years = 1

/-- 제35조의4. 정관 기재 사항 중 각 호의 결합(모두). -/
abbrev allItems35s4 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제35조의7제3항. 합작법무법인의 구성 중 ‘3개월 이내’. -/
abbrev bound35s7p3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제35조의8제1항제1호. 합작참여자 중 ‘3년 이상’. -/
abbrev bound35s8p1i1 (years : Nat) : Prop :=
  years ≥ 3

/-- 제35조의8제1항제2호. 합작참여자 중 ‘5년 이상’. -/
abbrev bound35s8p1i2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제35조의8제1항제2호. 합작참여자 중 ‘5명 이상’. -/
abbrev bound35s8p1i2n2 (people : Nat) : Prop :=
  people ≥ 5

/-- 제35조의8제2항제1호. 합작참여자 중 ‘3년 이상’. -/
abbrev bound35s8p2i1 (years : Nat) : Prop :=
  years ≥ 3

/-- 제35조의8제2항제2호. 합작참여자 중 ‘5년 이상’. -/
abbrev bound35s8p2i2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제35조의8제2항제2호. 합작참여자 중 ‘5명 이상’. -/
abbrev bound35s8p2i2n2 (people : Nat) : Prop :=
  people ≥ 5

/-- 제35조의10제2항. 합작참여자의 탈퇴 중 각 호의 결합(어느 하나). -/
abbrev anyItem35s10p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제35조의10제3항. 합작참여자의 탈퇴 중 각 호의 결합(어느 하나). -/
abbrev anyItem35s10p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제35조의11제1항. 선임변호사 및 선임외국법자문사 중 각 호의 결합(모두). -/
abbrev allItems35s11p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제35조의11제1항. 선임변호사 및 선임외국법자문사 중 ‘2명 이상’. -/
abbrev bound35s11p1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제35조의11제1항제2호. 선임변호사 및 선임외국법자문사 중 ‘5년 이상’. -/
abbrev bound35s11p1i2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제35조의11제1항제2호. 선임변호사 및 선임외국법자문사 중 ‘2년 이상’. -/
abbrev bound35s11p1i2n2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제35조의11제1항제2호. 선임변호사 및 선임외국법자문사 중 ‘5년 이상’. -/
abbrev bound35s11p1i2n3 (years : Nat) : Prop :=
  years ≥ 5

/-- 제35조의11제4항. 선임변호사 및 선임외국법자문사 중 ‘3개월 이내’. -/
abbrev bound35s11p4 (months : Nat) : Prop :=
  months ≤ 3

/-- 제35조의12제4항. 소속변호사 및 소속외국법자문사 중 ‘3개월 이내’. -/
abbrev bound35s12p4 (months : Nat) : Prop :=
  months ≤ 3

/-- 제35조의13. 대표 중 각 호의 결합(모두). -/
abbrev allItems35s13 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제35조의25. 수임 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem35s25 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제35조의29제1항. 인가 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem35s29p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제35조의29제1항제3호. 인가 취소 중 ‘3개월 이내’. -/
abbrev bound35s29p1i3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제35조의30제1항. 해산 중 각 호의 결합(어느 하나). -/
abbrev anyItem35s30p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제37조제1항제2호. 징계 사유 중 ‘2회 이상’. -/
abbrev bound37p1i2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제37조제2항. 징계 사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제43조제1항. 징계의 결정 기간 등 중 ‘6개월 이내’. -/
abbrev bound43p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제46조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem46 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제46조. 벌칙 중 ‘7년 이하’. -/
abbrev bound46 (years : Nat) : Prop :=
  years ≤ 7

/-- 제46조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount46 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제47조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem47 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제47조. 벌칙 중 ‘5년 이하’. -/
abbrev bound47 (years : Nat) : Prop :=
  years ≤ 5

/-- 제47조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount47 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제48조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem48 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제48조. 벌칙 중 ‘3년 이하’. -/
abbrev bound48 (years : Nat) : Prop :=
  years ≤ 3

/-- 제48조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount48 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제49조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem49 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제49조. 벌칙 중 ‘1년 이하’. -/
abbrev bound49 (years : Nat) : Prop :=
  years ≤ 1

/-- 제49조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount49 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제50조. 상습범 중 ‘10년 이하’. -/
abbrev bound50 (years : Nat) : Prop :=
  years ≤ 10

/-- 제53조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem53p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제53조제1항. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount53p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제53조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem53p2 (item1 item1s2 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제53조제2항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount53p2 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.ForeignCounsel
