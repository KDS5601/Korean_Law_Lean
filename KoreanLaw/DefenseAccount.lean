import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국방ㆍ군사시설이전 특별회계법 -/

namespace KoreanLaw.DefenseAccount

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«국방ㆍ군사시설» : LegalTerm .defenseAccount :=
  ⟨"국방ㆍ군사시설", "제2조제1호", "\"국방ㆍ군사시설\"이라 함은 다음 각 목의 어느 하나에 해당하는 시설을 말한다.\n가. 군사작전, 전투준비, 교육ㆍ훈련, 병영생활 등에 필요한 시설\n나. 국방ㆍ군사에 관한 연구ㆍ시험시설\n다. 군용 유류(油類) 및 폭발물의 저장ㆍ처리시설\n라. 진지(陣地) 구축시설\n마. 군사목적을 위한 장애물이나 폭발물에 관한 시설\n바. 군 병원 등 의료시설과 군 의료에 관한 연구ㆍ교육 등에 필요한 시설\n사. 그 밖에 군부대에 부속된 시설로서 군인의 주거(매입 관사를 포함한다)ㆍ복지ㆍ체육 또는 휴양 등을 위하여 필요한 시설"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«토지 등» : LegalTerm .defenseAccount :=
  ⟨"토지 등", "제2조제2호", "\"토지 등\"이라 함은 「공익사업을 위한 토지 등의 취득 및 보상에 관한 법률」 제2조제1호의 \"토지 등\"을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«주변지역» : LegalTerm .defenseAccount :=
  ⟨"주변지역", "제2조제3호", "\"주변지역\"이라 함은 국방ㆍ군사시설물이 위치하는 읍ㆍ면ㆍ동 지역을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«국방ㆍ군사시설이전사업» : LegalTerm .defenseAccount :=
  ⟨"국방ㆍ군사시설이전사업", "제2조제4호", "\"국방ㆍ군사시설이전사업\"이라 함은 기존의 국방ㆍ군사시설을 다른 장소로 이전하거나 2개 이상의 지역에 위치한 국방ㆍ군사시설을 통합하고 조정하기 위하여 필요한 시설을 확보하는 사업을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제9조. 국방부장관의 매년 국회 보고 대상과 기한. -/
abbrev annualReport (relocationReported purchaseAndCompensationReported byMay31 : Prop) : Prop :=
  relocationReported ∧ purchaseAndCompensationReported ∧ byMay31

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제9조. 보고 중 ‘매년’의 주기. -/
abbrev annual9 (years : Nat) : Prop :=
  years = 1

end KoreanLaw.DefenseAccount
