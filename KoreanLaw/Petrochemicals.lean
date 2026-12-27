import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 석유화학산업의 경쟁력 강화 및 지원에 관한 특별법 -/

namespace KoreanLaw.Petrochemicals

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«석유화학산업» : LegalTerm .petrochemicals :=
  ⟨"석유화학산업", "제2조제1호", "“석유화학산업”이란 석유ㆍ천연가스 또는 바이오매스 등을 원료로 기초유분을 생산하거나 이를 주원료로 합성수지ㆍ합섬원료ㆍ합성고무 등의 제품을 생산하는 것과 관련된 산업으로서 대통령령으로 정하는 산업을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«석유화학 핵심전략기술» : LegalTerm .petrochemicals :=
  ⟨"석유화학 핵심전략기술", "제2조제2호", "“석유화학 핵심전략기술”이란 석유화학산업의 고부가 전환 및 온실가스 감축에 필요한 기술로서 대통령령으로 정하는 기술을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«고부가 전환» : LegalTerm .petrochemicals :=
  ⟨"고부가 전환", "제2조제3호", "“고부가 전환”이란 희소성ㆍ수익성ㆍ환경성 등이 높은 고부가 제품 생산 및 원가혁신 등을 통한 고부가화 등 대통령령으로 정하는 기준에 따른 사업혁신 활동을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«석유화학사업자» : LegalTerm .petrochemicals :=
  ⟨"석유화학사업자", "제2조제4호", "“석유화학사업자”란 석유화학산업을 영위하는 자를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«사업재편» : LegalTerm .petrochemicals :=
  ⟨"사업재편", "제2조제5호", "“사업재편”이란 「기업 활력 제고를 위한 특별법」 제2조제2호에 따른 사업재편을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«사업재편계획» : LegalTerm .petrochemicals :=
  ⟨"사업재편계획", "제2조제6호", "“사업재편계획”이란 「기업 활력 제고를 위한 특별법」 제2조제3호에 따른 사업재편계획을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«사업재편 승인기업» : LegalTerm .petrochemicals :=
  ⟨"사업재편 승인기업", "제2조제7호", "“사업재편 승인기업”이란 「기업 활력 제고를 위한 특별법」 제10조에 따라 사업재편계획의 승인을 받은 석유화학사업자를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조제1항. 국가ㆍ지방자치단체의 석유화학산업 발전 시책. -/
abbrev policies (nationalPolicyAdopted nationalPolicyImplemented localPolicyAdopted
    localPolicyImplemented : Prop) : Prop :=
  nationalPolicyAdopted ∧ nationalPolicyImplemented ∧ localPolicyAdopted ∧ localPolicyImplemented

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제8조제1항. 기업결합 신고에 관한 특례 중 ‘30일 이내’. -/
abbrev bound8p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제9조제1항. 공동행위에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제9조제2항. 공동행위에 관한 특례 중 각 호의 결합(모두). -/
abbrev allItems9p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

end KoreanLaw.Petrochemicals
