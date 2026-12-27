import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국방과학기술혁신 촉진법 -/

namespace KoreanLaw.DefenseTechnology

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«무기체계» : LegalTerm .defenseTechnology :=
  ⟨"무기체계", "제2조제1호", "“무기체계”란 「방위사업법」 제3조제3호에 따른 무기체계를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«국방과학기술» : LegalTerm .defenseTechnology :=
  ⟨"국방과학기술", "제2조제2호", "“국방과학기술”이란 군사적 목적으로 활용하기 위한 「방위사업법」 제3조제2호에 따른 군수품의 개발ㆍ제조ㆍ가동ㆍ개량ㆍ개조ㆍ시험ㆍ측정 등에 필요한 과학기술을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«국방과학기술혁신» : LegalTerm .defenseTechnology :=
  ⟨"국방과학기술혁신", "제2조제3호", "“국방과학기술혁신”이란 국방과학기술 발전을 위한 역량을 확보하고 첨단기술을 확보ㆍ활용하여 유용한 성과를 창출하는 일련의 과정을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«미래도전국방기술» : LegalTerm .defenseTechnology :=
  ⟨"미래도전국방기술", "제2조제4호", "“미래도전국방기술(未來挑戰國防技術)”이란 「방위사업법」 제15조제1항에 따른 소요(所要)가 결정되지 않거나 소요가 예정되지 않은 무기체계에 대한 적용을 목적으로 하는 혁신적이고 도전적인 국방과학기술을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«국방연구개발» : LegalTerm .defenseTechnology :=
  ⟨"국방연구개발", "제2조제5호", "“국방연구개발”이란 다음 각 목의 연구개발을 말한다.\n가. 무기체계의 연구개발\n나. 「방위사업법」 제15조제1항에 따라 소요가 결정되거나 소요 결정이 예상되는 무기체계의 연구개발에 필요한 핵심기술의 연구개발\n다. 미래도전국방기술의 연구개발\n라. 그 밖에 신기술을 활용한 연구개발 등 방위사업청장이 정하는 연구개발\n마. 「방위사업법」 제3조제4호에 따른 전력지원체계의 연구개발"⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«개발성과물» : LegalTerm .defenseTechnology :=
  ⟨"개발성과물", "제2조제6호", "“개발성과물”이란 국방연구개발의 과정에서 얻어지거나 결과로 도출되는 제품[시제품(試製品) 및 시작품(試作品)을 포함한다], 연구장비 및 시설 등의 유형적 성과와 기술데이터, 지식재산권 등의 무형적 성과를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«대학» : LegalTerm .defenseTechnology :=
  ⟨"대학", "제2조제7호", "“대학”이란 「고등교육법」 제2조에 따른 대학ㆍ산업대학ㆍ전문대학 또는 기술대학을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제18조. 위탁 업무 전·현직 임직원 직무상 비밀 누설 금지와 방위사업청장의 혁신 필요 인정 예외. -/
abbrev entrustedSecrets (currentStaff formerStaff necessaryForInnovation disclosed : Prop) : Prop :=
  (currentStaff ∨ formerStaff) ∧ ¬necessaryForInnovation → ¬disclosed

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항. 국방과학기술혁신 기본계획 등의 수립 중 ‘5년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 5

/-- 제6조제2항. 국방과학기술혁신 기본계획 등의 수립 중 각 호의 결합(모두). -/
abbrev allItems6p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제6조제3항. 국방과학기술혁신 기본계획 등의 수립 중 ‘매년’의 주기. -/
abbrev annual6p3 (years : Nat) : Prop :=
  years = 1

/-- 제6조제4항. 국방과학기술혁신 기본계획 등의 수립 중 ‘매년’의 주기. -/
abbrev annual6p4 (years : Nat) : Prop :=
  years = 1

/-- 제9조제1항. 국방연구개발사업에 대한 참여제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제9조제4항. 국방연구개발사업에 대한 참여제한 등 중 ‘5배 이내’. -/
abbrev bound9p4 (multiple : Nat) : Prop :=
  multiple ≤ 5

/-- 제12조제4항. 국방과학기술 지식ㆍ정보의 관리 중 ‘3년마다’. -/
abbrev cycle12p4 (years : Nat) : Prop :=
  years = 3

/-- 제20조. 벌칙 중 ‘3년 이하’. -/
abbrev bound20 (years : Nat) : Prop :=
  years ≤ 3

/-- 제20조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount20 (won : Nat) : Prop :=
  won ≤ 30000000

end KoreanLaw.DefenseTechnology
