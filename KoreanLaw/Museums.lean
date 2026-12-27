import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 박물관 및 미술관 진흥법 -/

namespace KoreanLaw.Museums

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«박물관» : LegalTerm .museums :=
  ⟨"박물관", "제2조제1호", "“박물관”이란 문화ㆍ예술ㆍ학문의 발전과 일반 공중의 문화향유 및 평생교육 증진에 이바지하기 위하여 역사ㆍ고고(考古)ㆍ인류ㆍ민속ㆍ예술ㆍ동물ㆍ식물ㆍ광물ㆍ과학ㆍ기술ㆍ산업 등에 관한 자료를 수집ㆍ관리ㆍ보존ㆍ조사ㆍ연구ㆍ전시ㆍ교육하는 시설을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«미술관» : LegalTerm .museums :=
  ⟨"미술관", "제2조제2호", "“미술관”이란 문화ㆍ예술의 발전과 일반 공중의 문화향유 및 평생교육 증진에 이바지하기 위하여 박물관 중에서 특히 서화ㆍ조각ㆍ공예ㆍ건축ㆍ사진 등 미술에 관한 자료를 수집ㆍ관리ㆍ보존ㆍ조사ㆍ연구ㆍ전시ㆍ교육하는 시설을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«박물관자료» : LegalTerm .museums :=
  ⟨"박물관자료", "제2조제3호", "“박물관자료”란 박물관이 수집ㆍ관리ㆍ보존ㆍ조사ㆍ연구ㆍ전시하는 역사ㆍ고고ㆍ인류ㆍ민속ㆍ예술ㆍ동물ㆍ식물ㆍ광물ㆍ과학ㆍ기술ㆍ산업 등에 관한 인간과 환경의 유형적ㆍ무형적 증거물로서 학문적ㆍ예술적 가치가 있는 자료 중 대통령령으로 정하는 기준에 부합하는 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«미술관자료» : LegalTerm .museums :=
  ⟨"미술관자료", "제2조제4호", "“미술관자료”란 미술관이 수집ㆍ관리ㆍ보존ㆍ조사ㆍ연구ㆍ전시하는 예술에 관한 자료로서 학문적ㆍ예술적 가치가 있는 자료를 말한다."⟩

/-- 제7조제1항. 설치 선언. -/
def «설치».«운영 위원회» : Institution .museums :=
  ⟨"운영 위원회", "제7조제1항", .required, "제16조에 따라 등록한 국ㆍ공립의 박물관과 미술관(각 지방 분관을 포함한다)은 전문성 제고와 공공 시설물로서의 효율적 운영 및 경영 합리화를 위하여 그 박물관이나 미술관에 운영 위원회를 둔다."⟩

/-- 제35조제1항. 설치 선언. -/
def «설치».«국립박물관문화재단» : Institution .museums :=
  ⟨"국립박물관문화재단", "제35조제1항", .required, "정부는 문화유산의 보존ㆍ계승 및 이용촉진과 국민의 문화향유 증진을 위하여 국립박물관문화재단(이하 “문화재단”이라 한다)을 설립한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제2조의2제1항. 국가 및 지방자치단체의 책무. -/
abbrev promotion (state localGov museumAndGalleryMeasures : Prop) : Prop :=
  (state ∨ localGov) → museumAndGalleryMeasures

/-- 제5조의2제1항. 박물관 및 미술관 진흥 기본계획 중 수치 기준 ‘5년마다’. -/
abbrev bound5s2p1 (years : Nat) : Prop := years = 5

/-- 제5조의2제2항. 박물관 및 미술관 진흥 기본계획 중 각 호의 결합(모두). -/
abbrev items5s2p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제6조의2. 자격취소 중 각 호의 결합(어느 하나). -/
abbrev items6s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조의2제1항. 박물관 및 미술관 자료수집 등의 원칙. -/
abbrev records (museum artGallery faithfulInventory faithfulActivityRecords continuousManagement : Prop) : Prop :=
  (museum ∨ artGallery) → faithfulInventory ∧ faithfulActivityRecords ∧ continuousManagement

/-- 제16조제3항. 등록 등 중 수치 기준 ‘40일 이내’. -/
abbrev bound16p3 (days : Nat) : Prop := days ≤ 40

/-- 제20조제1항. 다른 법률과의 관계 중 각 호의 결합(어느 하나). -/
abbrev items20p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제22조제2항. 폐관 신고 중 수치 기준 ‘14일 이내’. -/
abbrev bound22p2 (days : Nat) : Prop := days ≤ 14

/-- 제27조제1항. 인증 박물관ㆍ미술관의 평가인증 취소 중 각 호의 결합(어느 하나). -/
abbrev items27p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조제3항. 시정 요구와 정관 중 수치 기준 ‘6개월 이내’. -/
abbrev bound28p3 (months : Nat) : Prop := months ≤ 6

/-- 제29조제1항. 등록취소 중 각 호의 결합(어느 하나). -/
abbrev items29p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제29조제1항. 등록취소 중 수치 기준 ‘6개월 이내’. -/
abbrev bound29p1 (months : Nat) : Prop := months ≤ 6

/-- 제29조제2항. 등록취소 중 수치 기준 ‘7일 이내’. -/
abbrev bound29p2 (days : Nat) : Prop := days ≤ 7

/-- 제29조제3항. 등록취소 중 수치 기준 ‘2년 이내’. -/
abbrev bound29p3 (years : Nat) : Prop := years ≤ 2

/-- 제30조제1항. 보고 중 주기 ‘매년’. -/
def intervalYears30p1 : Nat := 1

/-- 제30조제2항. 보고 중 수치 기준 ‘7일 이내’. -/
abbrev bound30p2 (days : Nat) : Prop := days ≤ 7

/-- 제31조. 청문 중 각 호의 결합(어느 하나). -/
abbrev items31 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

end KoreanLaw.Museums
