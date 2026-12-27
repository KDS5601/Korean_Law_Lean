import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 경북ㆍ경남ㆍ울산 초대형산불 피해구제 및 지원 등을 위한 특별법 -/

namespace KoreanLaw.WildfireRelief

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«경북ㆍ경남ㆍ울산 초대형산불» : LegalTerm .wildfireRelief :=
  ⟨"경북ㆍ경남ㆍ울산 초대형산불", "제2조제1호", "“경북ㆍ경남ㆍ울산 초대형산불”이란 2025년 3월 21일부터 2025년 3월 30일까지 경상북도 의성군ㆍ안동시ㆍ영덕군ㆍ영양군ㆍ청송군, 경상남도 산청군ㆍ하동군, 울산광역시 울주군에서 발생한 산불을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«피해지역» : LegalTerm .wildfireRelief :=
  ⟨"피해지역", "제2조제2호", "“피해지역”이란 경북ㆍ경남ㆍ울산 초대형산불과 관련하여 「재난 및 안전관리 기본법」 제60조에 따른 특별재난지역으로 선포된 지역을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«피해자» : LegalTerm .wildfireRelief :=
  ⟨"피해자", "제2조제3호", "“피해자”란 다음 각 목의 어느 하나에 해당하는 자 중 경북ㆍ경남ㆍ울산 초대형산불로 인하여 신체적ㆍ정신적ㆍ재산상 피해를 입은 자를 말한다.\n가. 경북ㆍ경남ㆍ울산 초대형산불 당시 피해지역에 거주하고 있던 자\n나. 경북ㆍ경남ㆍ울산 초대형산불 당시 피해지역에서 사업장 운영, 근로활동 또는 학업수행 등을 하고 있던 자\n다. 경북ㆍ경남ㆍ울산 초대형산불 당시 피해지역에 동산ㆍ부동산을 소유하고 있던 자\n라. 그 밖에 경북ㆍ경남ㆍ울산 초대형산불 당시 피해지역에 체류 중이었던 자 등 피해지역과 관련이 있는 자로서 대통령령으로 정하는 자"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«지역재건» : LegalTerm .wildfireRelief :=
  ⟨"지역재건", "제2조제4호", "“지역재건”이란 경북ㆍ경남ㆍ울산 초대형산불 피해지역의 물리적 피해 복구를 넘어 정주환경 개선, 공동체 회복, 지역 인구 유지 및 인구소멸 위기 대응 등 구조적 문제를 해결하고, 중장기적으로 지속가능한 발전 기반을 마련하기 위한 포괄적 복원 및 발전 과정을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«산업단지» : LegalTerm .wildfireRelief :=
  ⟨"산업단지", "제2조제5호", "“산업단지”란 「산업입지 및 개발에 관한 법률」 제2조제8호에 따른 산업단지를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«임시주거시설» : LegalTerm .wildfireRelief :=
  ⟨"임시주거시설", "제2조제6호", "“임시주거시설”이란 경북ㆍ경남ㆍ울산 초대형산불로 인하여 주거지를 상실하거나 사실상 주거가 불가능한 피해자에게 제공되는 시설로 대통령령으로 정하는 숙박시설 등을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«산불폐기물» : LegalTerm .wildfireRelief :=
  ⟨"산불폐기물", "제2조제7호", "“산불폐기물”이란 경북ㆍ경남ㆍ울산 초대형산불이 원인이 되어 발생한 생활폐기물, 건물폐기물 등 각종 폐기물을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«복합기능 집적지구» : LegalTerm .wildfireRelief :=
  ⟨"복합기능 집적지구", "제2조제8호", "“복합기능 집적지구”란 주거, 상업, 공공서비스 기능이 밀집되고, 대중교통 중심의 구조를 갖추며, 에너지 효율과 기후 회복력이 강화된 도시구조를 갖춘 지구를 말한다."⟩

/-- 제5조제1항. 설치 선언. -/
def «설치».«경북ㆍ경남ㆍ울산 초대형산불 피해지원 및 재건위원회» : Institution .wildfireRelief :=
  ⟨"경북ㆍ경남ㆍ울산 초대형산불 피해지원 및 재건위원회", "제5조제1항", .required, "이 법에 따른 피해자 지원 및 지역재건 사업 등에 관한 다음 각 호의 사항을 심의ㆍ의결하기 위하여 국무총리 소속으로 경북ㆍ경남ㆍ울산 초대형산불 피해지원 및 재건위원회(이하 “위원회”라 한다)를 둔다.\n1. 경북ㆍ경남ㆍ울산 초대형산불과 관련하여 「재난 및 안전관리 기본법」 등 다른 법률에 따라 지원 또는 보상한 사항 외에 추가적인 지원 사항\n2. 이 법에 따라 추진되는 사업의 점검 및 그와 관련한 지원 사항\n3. 이 법에 따른 지원금의 지급 점검 및 그와 관련한 사항\n4. 그 밖에 이 법에 따른 업무의 수행과 관련하여 위원장이 필요하다고 인정하여 부의하는 사항"⟩

/-- 제42조제1항. 설치 선언. -/
def «설치».«산림투자선도지구심의회» : Institution .wildfireRelief :=
  ⟨"산림투자선도지구심의회", "제42조제1항", .optional, "선도지구의 지정ㆍ변경 및 해제에 관한 사항을 심의하기 위하여 시ㆍ도지사 소속으로 산림투자선도지구심의회(이하 “선도지구심의회”라 한다)를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제42조제2항. 선도지구심의회의 위원장ㆍ부위원장 포함 인원. -/
abbrev council (members chairs viceChairs : Nat) : Prop :=
  chairs = 1 ∧ viceChairs = 2 ∧ chairs + viceChairs ≤ members ∧ members ≤ 15

/-- 제67조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
위원회의 위원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항. 위원회의 구성 중 ‘15명 이내’. -/
abbrev bound6p1 (people : Nat) : Prop :=
  people ≤ 15

/-- 제6조제1항제2호. 위원회의 구성 중 ‘5년 이상’. -/
abbrev bound6p1i2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제7조제3항. 사실조사 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation7p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제11조제1항. 피해자 단체 중 ‘10명 이상’. -/
abbrev bound11p1 (people : Nat) : Prop :=
  people ≥ 10

/-- 제14조제2항. 공동영농조직 및 스마트농업 지원 중 각 호의 결합(모두). -/
abbrev allItems14p2 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제22조제1항. 지원금 등의 환수 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제30조제3항제2호. 위험목 제거사업 지원 중 ‘30일 이상’. -/
abbrev bound30p3i2 (days : Nat) : Prop :=
  days ≥ 30

/-- 제32조제4항. 피해지역에 대한 권한위임 및 특례 중 ‘3년 이내’. -/
abbrev bound32p4 (years : Nat) : Prop :=
  years ≤ 3

/-- 제41조제4항. 산림투자선도지구 지정 중 ‘14일 이상’. -/
abbrev bound41p4 (days : Nat) : Prop :=
  days ≥ 14

/-- 제42조제2항. 산림투자선도지구심의회 중 ‘15명 이내’. -/
abbrev bound42p2 (people : Nat) : Prop :=
  people ≤ 15

/-- 제43조제2항. 산림투자선도지구개발계획 중 각 호의 결합(모두). -/
abbrev allItems43p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12 ∧ item13

/-- 제46조제1항. 사업시행자의 지정 취소 및 대체지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제46조제1항제2호. 사업시행자의 지정 취소 및 대체지정 등 중 ‘1년 이내’. -/
abbrev bound46p1i2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제47조제2항. 실시계획의 수립 및 승인 등 중 각 호의 결합(모두). -/
abbrev allItems47p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제47조제4항. 실시계획의 수립 및 승인 등 중 ‘14일 이상’. -/
abbrev bound47p4 (days : Nat) : Prop :=
  days ≥ 14

/-- 제47조제5항. 실시계획의 수립 및 승인 등 중 ‘2년 이내’. -/
abbrev bound47p5 (years : Nat) : Prop :=
  years ≤ 2

/-- 제48조제3항. 인ㆍ허가등의 의제 및 규제완화 중 ‘30일 이내’. -/
abbrev bound48p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제48조제5항. 인ㆍ허가등의 의제 및 규제완화 중 ‘3년 이내’. -/
abbrev bound48p5 (years : Nat) : Prop :=
  years ≤ 3

/-- 제56조제3항. 선도지구 내 「산지관리법」 등 적용의 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem56p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제60조제1항. 「환경영향평가법」의 적용에 관한 특례 중 ‘45일 이내’. -/
abbrev bound60p1 (days : Nat) : Prop :=
  days ≤ 45

/-- 제61조제1항. 특례의 존속기한 등 중 ‘3년 이내’. -/
abbrev bound61p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제68조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound68p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제68조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount68p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제68조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem68p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제68조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound68p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제68조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount68p2 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.WildfireRelief
