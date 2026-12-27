import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 에너지 및 자원사업 특별회계법 -/

namespace KoreanLaw.EnergyAccount

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«에너지 및 자원 관련 사업» : LegalTerm .energyAccount :=
  ⟨"에너지 및 자원 관련 사업", "제2조", "이 법에서 “에너지 및 자원 관련 사업”이란 다음 각 호의 사업을 말한다.\n1. 에너지 및 지하자원(해양광물자원을 포함한다. 이하 같다)의 개발ㆍ생산ㆍ수송ㆍ비축ㆍ공급ㆍ품질관리 사업\n2. 에너지 및 지하자원 관련 산업의 구조조정 사업\n3. 에너지 절약과 신에너지 및 재생에너지 사업\n4. 가스의 안전관리와 유통구조의 개선 사업\n5. 에너지복지 사업\n6. 제1호부터 제5호까지의 사업과 관련된 연구개발 및 부대사업"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제8조제3항. 회계연도 내 일시차입금 원리금 상환. -/
abbrev repayment (temporaryLoan principalPaid interestPaid sameFiscalYear : Prop) : Prop :=
  temporaryLoan → principalPaid ∧ interestPaid ∧ sameFiscalYear

end KoreanLaw.EnergyAccount
