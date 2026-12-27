import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 공공보건의료에 관한 법률 -/

namespace KoreanLaw.PublicHealthCare

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«공공보건의료» : LegalTerm .publicHealthCare :=
  ⟨"공공보건의료", "제2조제1호", "“공공보건의료”란 국가, 지방자치단체 및 보건의료기관이 지역ㆍ계층ㆍ분야에 관계없이 국민의 보편적인 의료 이용을 보장하고 건강을 보호ㆍ증진하는 모든 활동을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«공공보건의료사업» : LegalTerm .publicHealthCare :=
  ⟨"공공보건의료사업", "제2조제2호", "“공공보건의료사업”이란 다음 각 목의 사업을 말한다.\n가. 보건의료 공급이 원활하지 못한 지역 및 분야에 대한 의료 공급에 관한 사업\n나. 보건의료 보장이 취약한 계층에 대한 의료 공급에 관한 사업\n다. 발생 규모, 심각성 등의 사유로 국가와 지방자치단체의 대응이 필요한 감염병과 비감염병의 예방 및 관리, 재난으로 인한 환자의 진료 등 관리, 건강 증진, 보건교육에 관한 사업\n라. 그 밖에 국가가 관리할 필요가 있는 보건의료로서 보건복지부령으로 정하는 사업"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«공공보건의료기관» : LegalTerm .publicHealthCare :=
  ⟨"공공보건의료기관", "제2조제3호", "“공공보건의료기관”이란 국가나 지방자치단체 또는 대통령령으로 정하는 공공단체(이하 “공공단체”라 한다)가 공공보건의료의 제공을 주요한 목적으로 하여 설립ㆍ운영하는 보건의료기관을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«공공보건의료 수행기관» : LegalTerm .publicHealthCare :=
  ⟨"공공보건의료 수행기관", "제2조제4호", "“공공보건의료 수행기관”이란 다음 각 목의 보건의료기관을 말한다.\n가. 공공보건의료기관\n나. 제13조에 따른 의료취약지 거점의료기관\n다. 제14조에 따른 공공전문진료센터\n라. 제16조제2항에 따라 보건복지부장관, 특별시장ㆍ광역시장ㆍ도지사ㆍ특별자치도지사(이하 “시ㆍ도지사”라 한다) 또는 시장ㆍ군수ㆍ구청장(자치구의 구청장을 말한다. 이하 같다)과 협약을 체결한 의료기관\n마. 제14조의2에 따른 책임의료기관\n바. 「심뇌혈관질환의 예방 및 관리에 관한 법률」 제12조에 따른 중앙심뇌혈관질환센터와 제13조에 따른 권역심뇌혈관질환센터 및 지역심뇌혈관질환센터\n사. 「응급의료에 관한 법률」 제2조제5호에 따른 응급의료기관, 제30조의2에 따른 권역외상센터 및 제30조의3에 따른 지역외상센터\n아. 「암관리법」 제19조에 따른 지역암센터\n자. 그 밖에 공공보건의료의 제공을 위하여 필요하다고 인정하여 보건복지부령으로 정하는 기관"⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«공공보건의료 전달체계» : LegalTerm .publicHealthCare :=
  ⟨"공공보건의료 전달체계", "제2조제5호", "“공공보건의료 전달체계”란 국가 또는 지방자치단체가 제7조제1항 각 호의 사항을 제공하기 위하여 다음 각 목의 보건의료기관 간의 역할 수행 체계를 구축하는 것을 말한다.\n가. 「국립중앙의료원의 설립 및 운영에 관한 법률」에 따른 국립중앙의료원\n나. 「서울대학교병원 설치법」에 따른 서울대학교병원 및 「국립대학병원 설치법」에 따른 국립대학병원\n다. 권역별로 설치ㆍ운영되며, 보건복지부장관이 지정하는 보건의료기관\n라. 「지방의료원의 설립 및 운영에 관한 법률」에 따른 지방의료원\n마. 가목부터 라목까지를 제외한 보건의료기관 중 공공보건의료 수행기관"⟩

/-- 제5조제1항. 설치 선언. -/
def «설치».«공공보건의료정책심의위원회» : Institution .publicHealthCare :=
  ⟨"공공보건의료정책심의위원회", "제5조제1항", .required, "공공보건의료에 관한 주요 시책을 심의하기 위하여 보건복지부장관 소속으로 공공보건의료정책심의위원회(이하 “심의위원회”라 한다)를 둔다."⟩

/-- 제5조제7항. 설치 선언. -/
def «설치».«분과위원회» : Institution .publicHealthCare :=
  ⟨"분과위원회", "제5조제7항", .optional, "심의위원회의 효율적인 운영을 위하여 위원회에 분야별로 분과위원회를 둘 수 있다."⟩

/-- 제5조의2제1항. 설치 선언. -/
def «설치».«시ㆍ도 공공보건의료위원회» : Institution .publicHealthCare :=
  ⟨"시ㆍ도 공공보건의료위원회", "제5조의2제1항", .required, "공공보건의료에 관한 중요 사항을 심의하기 위하여 특별시ㆍ광역시ㆍ도ㆍ특별자치도(이하 “시ㆍ도”라 한다)에 시ㆍ도 공공보건의료위원회(이하 “시ㆍ도위원회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제2항. 공공보건의료정책심의위원회 위원장 포함 정원과 비공무원 과반수. -/
abbrev composition (total chairs nonOfficials : Nat) : Prop :=
  chairs = 1 ∧ chairs ≤ total ∧ total ≤ 20 ∧ nonOfficials ≤ total ∧ total < 2 * nonOfficials

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 공공보건의료 기본계획 중 ‘5년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 5

/-- 제4조제1항. 공공보건의료 기본계획 중 ‘매년’의 주기. -/
abbrev annual4p1 (years : Nat) : Prop :=
  years = 1

/-- 제4조제2항. 공공보건의료 기본계획 중 각 호의 결합(모두). -/
abbrev allItems4p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제4조제4항. 공공보건의료 기본계획 중 ‘매년’의 주기. -/
abbrev annual4p4 (years : Nat) : Prop :=
  years = 1

/-- 제4조제5항. 공공보건의료 기본계획 중 ‘매년’의 주기. -/
abbrev annual4p5 (years : Nat) : Prop :=
  years = 1

/-- 제5조제2항. 공공보건의료정책심의위원회 중 ‘20명 이내’. -/
abbrev bound5p2 (people : Nat) : Prop :=
  people ≤ 20

/-- 제5조제6항. 공공보건의료정책심의위원회 중 ‘매년’의 주기. -/
abbrev annual5p6 (years : Nat) : Prop :=
  years = 1

/-- 제7조제3항. 공공보건의료기관의 의무 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation7p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제8조제1항. 공공보건의료계획의 수립 중 ‘매년’의 주기. -/
abbrev annual8p1 (years : Nat) : Prop :=
  years = 1

/-- 제18조제1항. 의료취약지 거점의료기관 등의 지정 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제18조제2항. 의료취약지 거점의료기관 등의 지정 취소 중 ‘2년 이내’. -/
abbrev bound18p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제23조제2항. 자료의 제공 요청 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation23p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제25조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount25p1 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.PublicHealthCare
