"""Convert pinned National Law Information Center editions to Lean data.

Run from any directory with Python 3.10+, beautifulsoup4 and lxml.
The offline directory holds lsInfoR HTML or archived Markdown files by lsiSeq.
"""
import argparse
import json
from pathlib import Path
import re
from urllib.parse import quote
import urllib.request

from bs4 import BeautifulSoup

ROOT = Path(__file__).resolve().parents[1] / "KoreanLaw" / "Source"
# module, title, lsiSeq, efYd, final main number, entries, deleted entries, addenda
HTML_EDITIONS = [
    ("Constitution", "대한민국헌법", 61603, "19880225", 130, 130, 0, 1),
    ("Civil", "민법", 284415, "20260317", 1118, 1193, 77, 37),
    ("Criminal", "형법", 290185, "20261002", 372, 402, 7, 30),
    ("Commercial", "상법", 273629, "20260910", 935, 1186, 41, 33),
    ("CivilProcedure", "민사소송법", 290113, "20261002", 502, 523, 0, 24),
    ("CriminalProcedure", "형사소송법", 290189, "20261002", 494, 617, 13, 47),
    ("Administrative", "행정기본법", 269955, "20260319", 40, 41, 0, 4),
    ("October27", "10ㆍ27법난 피해자의 명예회복 등에 관한 법률", 253527, "20230808", 7, 8, 1, 7),
    ("Itaewon", "10ㆍ29이태원참사 피해자 권리보장과 진상규명 및 재발방지를 위한 특별법", 289579, "20260915", 80, 84, 0, 4),
    ("Report112", "112신고의 운영 및 처리에 관한 법률", 257787, "20240703", 18, 18, 0, 1),
    ("Rescue119", "119구조ㆍ구급에 관한 법률", 266637, "20250604", 30, 43, 0, 14),
    ("Emergency119", "119긴급신고의 관리 및 운영에 관한 법률", 257743, "20240703", 27, 27, 0, 1),
    ("FlightDecember29", "12ㆍ29여객기참사 피해구제 및 지원 등을 위한 특별법", 285359, "20260708", 39, 40, 0, 3),
    ("Veterans1959", "1959년 12월 31일 이전에 퇴직한 군인의 퇴직급여금지급에 관한 특별법", 283697, "20260528", 17, 17, 0, 6),
    ("Dismissal1980", "1980년해직공무원의보상등에관한특별조치법", 3274, "19890329", 6, 6, 0, 1),
    ("SoloEnterprise", "1인 창조기업 육성에 관한 법률", 281977, "20260331", 23, 24, 0, 9),
    ("PyeongChang2018", "2018 평창 동계올림픽대회 및 동계패럴림픽대회 지원 등에 관한 특별법", 265869, "20241022", 92, 99, 0, 38),
    ("AdministrativeProcedure", "행정절차법", 239291, "20230324", 56, 70, 0, 15),
    ("AdministrativeAppeals", "행정심판법", 249041, "20230321", 61, 65, 0, 8),
    ("AdministrativeLitigation", "행정소송법", 285913, "20260512", 46, 46, 1, 11),
    ("AdministrativeInvestigation", "행정조사기본법", 285391, "20261208", 29, 29, 0, 7),
    ("PublicOrder", "질서위반행위규제법", 290635, "20261002", 57, 61, 0, 9),
    ("CivilExecution", "민사집행법", 268837, "20260201", 312, 313, 1, 14),
    ("NonContentious", "비송사건절차법", 290717, "20261002", 251, 288, 131, 25),
    ("CourtOrganization", "법원조직법", 290233, "20261002", 82, 132, 2, 51),
    ("NationalTaxes", "국세기본법", 289999, "20261002", 90, 142, 11, 76),
    ("LocalTaxes", "지방세기본법", 290139, "20261002", 154, 165, 0, 21),
    ("Nationality", "국적법", 286415, "20261203", 27, 32, 0, 15),
    ("ConstitutionalCourt", "헌법재판소법", 284151, "20260312", 79, 86, 1, 24),
    ("NationalAssembly", "국회법", 289167, "20261002", 169, 218, 3, 64),
    ("GovernmentOrganization", "정부조직법", 285135, "20261002", 48, 49, 1, 28),
    ("LocalAutonomy", "지방자치법", 285291, "20261015", 211, 215, 0, 15),
    ("NationalOfficials", "국가공무원법", 286457, "20261203", 85, 138, 9, 72),
    ("LocalOfficials", "지방공무원법", 286499, "20261203", 83, 132, 6, 63),
    ("Petition", "청원법", 224695, "20221223", 27, 27, 0, 1),
    ("InformationDisclosure", "공공기관의 정보공개에 관한 법률", 251019, "20231117", 29, 33, 0, 14),
    ("PersonalInformation", "개인정보 보호법", 283839, "20260911", 76, 131, 2, 13),
    ("EnvironmentalPolicy", "환경정책기본법", 276839, "20260102", 61, 71, 1, 44),
    ("FireServices", "소방기본법", 286459, "20260903", 57, 90, 19, 48),
    ("ConstructionIndustry", "건설산업기본법", 273435, "20251127", 101, 148, 7, 61),
    ("SustainableDevelopment", "지속가능발전 기본법", 238845, "20220705", 32, 32, 0, 1),
    ("Youth", "청소년 기본법", 285387, "20261208", 66, 91, 27, 33),
    ("Agriculture", "농업ㆍ농촌 및 식품산업 기본법", 281879, "20260701", 64, 81, 0, 25),
    ("CarbonNeutrality", "기후위기 대응을 위한 탄소중립ㆍ녹색성장 기본법", 279771, "20261112", 83, 89, 0, 8),
    ("MicroEnterprises", "소상공인기본법", 280155, "20260603", 37, 37, 0, 5),
    ("ArtificialIntelligence", "인공지능 발전과 신뢰 기반 조성 등에 관한 기본법", 282791, "20260721", 43, 46, 0, 3),
    ("DataIndustry", "데이터 산업진흥 및 이용촉진에 관한 기본법", 283739, "20260828", 48, 48, 0, 4),
]

# 국가법령정보센터 시행본 번호와 일치하는 법령 원문 보관본. 시행 예정 개정 이전의 판은 별도로 고정한다.
ARCHIVE_REVISION = "325ccb98a77793892148cff3916654fc328e0219"
ARCHIVE_PREVIOUS = {
    "PublicRecords": "8f86302800954021ca886badfde7a6f8aa659879",
    "Arbitration": "2fa9135082de959a21b1a3b001fd41f199fccce7",
    "SocialSecurity": "0c54c26cd2d3afd9d9d44747667b2648cf3ede3b",
    "Healthcare": "c6cdd1fbe26ba723acbb20a791a5680198eca0ac",
    "HealthInsurance": "c0143770b7bd89df5c9c38e35ea41c14d4a8ad47",
    "SmallEnterprises": "0cbc86dbddab2d059d2b6db7a509a48dab4b8429",
    "ScienceTechnology": "89ed5bbc0b5d0498c726559d47a108152d2fbec7",
}
ARCHIVE_EDITIONS = [
    ("Promulgation", "법령 등 공포에 관한 법률", 204777, "20181016", 14, 15, 1, 7),
    ("GenderEquality", "양성평등기본법", 283895, "20260911", 54, 58, 0, 18),
    ("AdministrativeRegulation", "행정규제기본법", 285947, "20261113", 37, 50, 0, 19),
    ("CivilPetitions", "민원 처리에 관한 법률", 286421, "20261203", 46, 51, 1, 6),
    ("ElectronicGovernment", "전자정부법", 286423, "20261203", 78, 100, 4, 28),
    ("PublicRecords", "공공기록물 관리에 관한 법률", 277313, "20251001", 53, 63, 2, 15),
    ("PublicData", "공공데이터의 제공 및 이용 활성화에 관한 법률", 283737, "20260828", 40, 42, 0, 7),
    ("GovernmentEvaluation", "정부업무평가 기본법", 277285, "20260102", 34, 34, 0, 11),
    ("Statistics", "통계법", 285539, "20260722", 42, 58, 1, 17),
    ("StateCompensation", "국가배상법", 268079, "20250107", 17, 19, 2, 12),
    ("LegalAid", "법률구조법", 239375, "20230112", 39, 45, 4, 14),
    ("CivilConciliation", "민사조정법", 213779, "20200305", 43, 48, 0, 12),
    ("Arbitration", "중재법", 276293, "20251001", 41, 50, 0, 8),
    ("FamilyLitigation", "가사소송법", 265309, "20260101", 73, 90, 2, 21),
    ("PrivateInternational", "국제사법", 238791, "20220705", 96, 96, 0, 1),
    ("FamilyRegistration", "가족관계의 등록 등에 관한 법률", 290741, "20261002", 124, 139, 1, 21),
    ("RealEstateRegistration", "부동산등기법", 265377, "20250131", 113, 121, 1, 15),
    ("CommercialRegistration", "상업등기법", 265393, "20250131", 91, 91, 4, 5),
    ("CourtDeposit", "공탁법", 290669, "20261002", 41, 44, 6, 14),
    ("ResidentRegistration", "주민등록법", 268555, "20250722", 40, 57, 2, 23),
    ("NationalFinance", "국가재정법", 288569, "20260811", 102, 128, 3, 78),
    ("LocalFinance", "지방재정법", 291245, "20261020", 98, 148, 54, 49),
    ("NationalAccounting", "국가회계법", 276077, "20260102", 28, 29, 10, 16),
    ("LocalAccounting", "지방회계법", 291205, "20261020", 55, 55, 0, 6),
    ("NationalContracts", "국가를 당사자로 하는 계약에 관한 법률", 283877, "20260611", 35, 44, 1, 25),
    ("LocalContracts", "지방자치단체를 당사자로 하는 계약에 관한 법률", 291241, "20261020", 43, 54, 1, 26),
    ("LaborStandards", "근로기준법", 290781, "20261002", 116, 133, 5, 32),
    ("EmploymentPolicy", "고용정책 기본법", 276847, "20260102", 42, 51, 0, 21),
    ("LaborRelations", "노동조합 및 노동관계조정법", 273667, "20260310", 96, 108, 3, 13),
    ("MinimumWage", "최저임금법", 285389, "20261208", 31, 34, 2, 16),
    ("SocialSecurity", "사회보장기본법", 289735, "20260915", 44, 48, 0, 13),
    ("SocialWelfare", "사회복지사업법", 270405, "20250401", 58, 98, 22, 53),
    ("Healthcare", "보건의료기본법", 279701, "20260512", 57, 65, 0, 21),
    ("HealthInsurance", "국민건강보험법", 285273, "20261008", 119, 150, 2, 37),
    ("Education", "교육기본법", 285783, "20260506", 29, 44, 0, 26),
    ("HealthyFamily", "건강가정기본법", 276869, "20251001", 37, 44, 2, 15),
    ("HigherEducation", "고등교육법", 286083, "20261120", 64, 108, 1, 60),
    ("LifelongEducation", "평생교육법", 286439, "20261203", 46, 72, 4, 25),
    ("Culture", "문화기본법", 270161, "20250325", 13, 21, 0, 9),
    ("KoreanLanguage", "국어기본법", 286629, "20260903", 27, 29, 0, 15),
    ("Consumers", "소비자기본법", 283837, "20260911", 86, 99, 0, 18),
    ("SmallEnterprises", "중소기업기본법", 283405, "20260219", 28, 37, 0, 27),
    ("Cooperatives", "협동조합 기본법", 280423, "20260624", 119, 152, 0, 11),
    ("ScienceTechnology", "과학기술기본법", 285191, "20260701", 36, 71, 17, 42),
    ("IntelligentInformatization", "지능정보화 기본법", 276249, "20260102", 70, 71, 5, 6),
    ("ElectronicDocuments", "전자문서 및 전자거래 기본법", 236053, "20221020", 46, 81, 7, 34),
    ("NationalTerritory", "국토기본법", 286527, "20260602", 33, 40, 3, 24),
    ("WaterManagement", "물관리기본법", 276731, "20251001", 45, 46, 0, 4),
    ("InternationalDevelopment", "국제개발협력기본법", 283905, "20260911", 25, 26, 0, 5),
    ("Architecture", "건축기본법", 276923, "20251001", 26, 26, 0, 8),
    ("HealthScreening", "건강검진기본법", 279681, "20260212", 28, 29, 0, 9),
    ("SupplyChains", "경제안보를 위한 공급망 안정화 지원 기본법", 285519, "20260421", 50, 52, 0, 4),
    ("PoliceWelfare", "경찰공무원 보건안전 및 복지 기본법", 260447, "20240220", 12, 14, 0, 8),
    ("Tourism", "관광기본법", 285651, "20261029", 16, 17, 1, 9),
    ("SpatialData", "국가공간정보 기본법", 280073, "20261203", 42, 52, 9, 13),
    ("VeteransPolicy", "국가보훈 기본법", 260195, "20240213", 30, 31, 0, 10),
    ("Heritage", "국가유산기본법", 285655, "20260517", 35, 38, 0, 5),
    ("Standards", "국가표준기본법", 283385, "20260219", 31, 40, 3, 19),
    ("SafetyEducation", "국민 안전교육 진흥 기본법", 213521, "20200129", 20, 20, 0, 3),
    ("Leisure", "국민여가활성화기본법", 239563, "20220719", 17, 17, 0, 4),
    ("MilitaryMeals", "군급식기본법", 272923, "20260123", 18, 18, 0, 1),
    ("MilitaryWelfare", "군인복지기본법", 286699, "20261210", 17, 20, 2, 17),
    ("MilitaryService", "군인의 지위 및 복무에 관한 기본법", 286751, "20261210", 52, 62, 0, 10),
    ("WorkerWelfare", "근로복지기본법", 243061, "20230611", 99, 120, 3, 21),
    ("RemoteEducation", "디지털 기반의 원격교육 활성화 기본법", 283889, "20260911", 25, 25, 0, 2),
    ("CulturalIndustry", "문화산업진흥 기본법", 285643, "20260729", 59, 83, 13, 56),
    ("CivilDefense", "민방위기본법", 270361, "20250401", 39, 44, 0, 21),
    ("Communications", "방송통신발전 기본법", 283381, "20260820", 48, 57, 0, 27),
    ("Charges", "부담금관리 기본법", 276119, "20260102", 10, 14, 0, 107),
    ("Forestry", "산림기본법", 268867, "20260201", 32, 37, 0, 9),
    ("LifeSafety", "생명안전기본법", 286349, "20261203", 25, 25, 0, 1),
    ("FirefighterWelfare", "소방공무원 보건안전 및 복지 기본법", 291075, "20261013", 18, 19, 0, 10),
    ("Fisheries", "수산업ㆍ어촌 발전 기본법", 277075, "20260102", 52, 54, 0, 14),
    ("Sports", "스포츠기본법", 234571, "20220211", 27, 27, 0, 1),
    ("FoodSafety", "식품안전기본법", 277147, "20251001", 30, 36, 0, 20),
    ("ViolencePrevention", "여성폭력방지기본법", 290739, "20261002", 22, 23, 0, 7),
    ("Film", "영상진흥기본법", 81895, "20071221", 16, 16, 1, 2),
    ("Population", "인구전략기본법", 286721, "20260910", 48, 48, 0, 1),
    ("HumanResources", "인적자원개발 기본법", 286589, "20260602", 14, 17, 0, 15),
    ("Qualifications", "자격기본법", 246585, "20230628", 42, 47, 0, 13),
    ("Volunteering", "자원봉사활동 기본법", 253969, "20240217", 20, 21, 0, 8),
    ("OverseasKoreans", "재외동포기본법", 286711, "20260609", 16, 17, 1, 3),
    ("ForeignResidents", "재한외국인 처우 기본법", 268701, "20250131", 23, 25, 0, 8),
    ("ElectricityIndustry", "전기산업발전기본법", 284409, "20260317", 18, 18, 0, 3),
    ("Telecommunications", "전기통신기본법", 206003, "20190625", 53, 71, 63, 38),
    ("ProductSafety", "제품안전기본법", 280055, "20260603", 27, 42, 1, 14),
    ("Housing", "주거기본법", 280141, "20260603", 25, 26, 0, 10),
    ("Infrastructure", "지속가능한 기반시설 관리 기본법", 237427, "20221208", 29, 30, 0, 3),
    ("IntellectualProperty", "지식재산 기본법", 289725, "20260915", 40, 41, 0, 4),
    ("TruthCommission", "진실ㆍ화해를 위한 과거사정리 기본법", 290637, "20261002", 66, 66, 0, 2),
    ("Railways", "철도산업발전기본법", 286949, "20260917", 42, 43, 0, 17),
    ("YoungAdults", "청년기본법", 277289, "20251001", 28, 34, 0, 5),
    ("KoreanWave", "한류산업진흥 기본법", 286113, "20261120", 25, 25, 0, 2),
    ("MaritimeSafety", "해사안전기본법", 252901, "20240126", 33, 33, 0, 1),
    ("OceanPolicy", "해양수산발전 기본법", 277095, "20251001", 36, 40, 3, 15),
    ("Museums", "박물관 및 미술관 진흥법", 285667, "20260517", 35, 48, 1, 28),
    ("Disability", "장애인복지법", 290211, "20261002", 90, 147, 7, 55),
    ("OlderPersons", "노인복지법", 290133, "20261002", 62, 107, 23, 60),
    ("PublicHealth", "국민건강증진법", 285763, "20260430", 36, 64, 2, 57),
    ("YouthProtection", "청소년 보호법", 285397, "20261008", 64, 67, 1, 24),
]

EDITIONS = HTML_EDITIONS + ARCHIVE_EDITIONS

TABLES = {
    # 환경정책기본법 부칙에서 개정한 토지이용규제 기본법 별표 연번 235의 근거 법률란.
    "6186609": ("「환경정책기본법」 제38조",),
    # Rows 245 and 246 in two images, retained in their historical wording.
    "8435303": (
        "245 | 「2018 평창 동계올림픽대회 및 장애인동계올림픽대회 지원 등에 관한 특별법」 제32조 | 대회관련시설 설치ㆍ이용지역",
        "246 | 「2018 평창 동계올림픽대회 및 장애인동계올림픽대회 지원 등에 관한 특별법」 제45조 | 2018 평창동계올림픽 특별구역",
    ),
    "24738852": (
        "245 | 「2018 평창 동계올림픽대회 및 동계패럴림픽대회 지원 등에 관한 특별법」 제32조 | 대회관련시설 설치ㆍ이용지역",
        "246 | 「2018 평창 동계올림픽대회 및 동계패럴림픽대회 지원 등에 관한 특별법」 제45조 | 2018 평창동계올림픽 특별구역",
    ),
    # 정부조직법 부칙에 이미지로 실린 표. 각 행의 두 열을 | 로 구분한다.
    "13364974": (
        "국무총리실의 소관사무 중 이 법 제20조제1항에 규정된 사무 | 국무조정실",
        "국무총리실의 소관사무 중 이 법 제21조제1항에 규정된 사무 | 국무총리비서실",
        "특임장관의 소관사무 | 국무총리비서실",
        "기획재정부장관의 소관사무 중 무역협정 국내대책에 관한 사무 | 산업통상자원부장관",
        "교육과학기술부장관의 소관사무 중 이 법 제28조에 규정된 사무 | 미래창조과학부장관",
        "교육과학기술부장관의 소관사무 중 이 법 제29조제1항에 규정된 사무 | 교육부장관",
        "외교통상부장관의 소관사무 중 이 법 제30조제1항에 규정된 사무 | 외교부장관",
        "외교통상부장관의 소관사무 중 이 법 제37조제1항에 규정된 사무 | 산업통상자원부장관",
        "행정안전부장관의 소관사무 중 이 법 제28조에 규정된 사무 | 미래창조과학부장관",
        "행정안전부장관의 소관사무 중 이 법 제34조제1항에 규정된 사무 | 안전행정부장관",
        "문화체육관광부장관의 소관사무 중 디지털콘텐츠에 관한 사무 | 미래창조과학부장관",
        "문화체육관광부장관의 소관사무 중 해양 레저스포츠에 관한 사무 | 해양수산부장관",
        "농림수산식품부장관의 소관사무 중 이 법 제25조제1항에 규정된 사무 | 식품의약품안전처장",
        "농림수산식품부장관의 소관사무 중 이 법 제36조제1항에 규정된 사무 | 농림축산식품부장관",
        "농림수산식품부장관의 소관사무 중 이 법 제43조제1항에 규정된 사무 | 해양수산부장관",
        "지식경제부장관의 소관사무 중 이 법 제28조에 규정된 사무 | 미래창조과학부장관",
        "지식경제부장관의 소관사무 중 이 법 제37조제1항에 규정된 사무 | 산업통상자원부장관",
        "지식경제부장관의 소관사무 중 이 법 제37조제3항에 규정된 사무 | 중소기업청장",
        "보건복지부장관의 소관사무 중 이 법 제25조제1항에 규정된 사무 | 식품의약품안전처장",
        "식품의약품안전청장의 소관사무 중 이 법 제25조제1항에 규정된 사무 | 식품의약품안전처장",
        "국토해양부장관의 소관사무 중 이 법 제42조제1항에 규정된 사무 | 국토교통부장관",
        "국토해양부장관의 소관사무 중 이 법 제43조제1항에 규정된 사무 | 해양수산부장관",
        "방송통신위원회의 소관사무 중 이 법 제28조에 규정된 사무 | 미래창조과학부장관",
        "국가과학기술위원회의 소관사무 중 이 법 제28조에 규정된 사무 | 미래창조과학부장관",
    ),
    "13364998": (
        "대통령실 | 대통령령으로 정하는 바에 따라 대통령비서실 또는 국가안보실",
        "경호처 | 대통령령으로 정하는 바에 따라 대통령경호실",
        "국무총리실 | 대통령령으로 정하는 바에 따라 국무조정실 또는 국무총리비서실",
        "특임장관실 | 대통령령으로 정하는 바에 따라 국무조정실 또는 국무총리비서실",
        "기획재정부 | 대통령령으로 정하는 바에 따라 기획재정부 또는 산업통상자원부",
        "교육과학기술부 | 대통령령으로 정하는 바에 따라 미래창조과학부 또는 교육부",
        "외교통상부 | 대통령령으로 정하는 바에 따라 외교부 또는 산업통상자원부",
        "행정안전부 | 대통령령으로 정하는 바에 따라 미래창조과학부 또는 안전행정부",
        "문화체육관광부 | 대통령령으로 정하는 바에 따라 미래창조과학부ㆍ문화체육관광부 또는 해양수산부",
        "농림수산식품부 | 대통령령으로 정하는 바에 따라 농림축산식품부ㆍ해양수산부 또는 식품의약품안전처",
        "지식경제부 | 대통령령으로 정하는 바에 따라 미래창조과학부ㆍ산업통상자원부 또는 중소기업청",
        "보건복지부 | 대통령령으로 정하는 바에 따라 보건복지부 또는 식품의약품안전처",
        "국토해양부 | 대통령령으로 정하는 바에 따라 국토교통부 또는 해양수산부",
        "식품의약품안전청 | 대통령령으로 정하는 바에 따라 식품의약품안전처",
        "방송통신위원회 | 대통령령으로 정하는 바에 따라 미래창조과학부 또는 방송통신위원회",
        "국가과학기술위원회 | 대통령령으로 정하는 바에 따라 미래창조과학부",
    ),
    "13365012": (
        "국무위원 후보자(기획재정부장관) | 국무위원 후보자(부총리 겸 기획재정부장관)",
        "국무위원 후보자(교육과학기술부장관) | 국무위원 후보자(교육부장관)",
        "국무위원 후보자(외교통상부장관) | 국무위원 후보자(외교부장관)",
        "국무위원 후보자(통일부장관) | 국무위원 후보자(통일부장관)",
        "국무위원 후보자(법무부장관) | 국무위원 후보자(법무부장관)",
        "국무위원 후보자(국방부장관) | 국무위원 후보자(국방부장관)",
        "국무위원 후보자(행정안전부장관) | 국무위원 후보자(안전행정부장관)",
        "국무위원 후보자(문화체육관광부장관) | 국무위원 후보자(문화체육관광부장관)",
        "국무위원 후보자(농림수산식품부장관) | 국무위원 후보자(농림축산식품부장관)",
        "국무위원 후보자(지식경제부장관) | 국무위원 후보자(산업통상자원부장관)",
        "국무위원 후보자(보건복지부장관) | 국무위원 후보자(보건복지부장관)",
        "국무위원 후보자(환경부장관) | 국무위원 후보자(환경부장관)",
        "국무위원 후보자(고용노동부장관) | 국무위원 후보자(고용노동부장관)",
        "국무위원 후보자(여성가족부장관) | 국무위원 후보자(여성가족부장관)",
        "국무위원 후보자(국토해양부장관) | 국무위원 후보자(국토교통부장관)",
    ),
    "18536510": (
        "안전행정부장관의 소관사무 중 이 법 제22조의2 제1항에 규정된 사무 | 국민안전처장관",
        "안전행정부장관의 소관사무 중 이 법 제22조의3 제1항에 규정된 사무 | 인사혁신처장",
        "안전행정부장관의 소관사무 중 이 법 제34조제1항에 규정된 사무 | 행정자치부장관",
        "해양수산부장관의 소관사무 중 해상교통관제센터에 관한 사무 | 국민안전처장관",
        "소방방재청장의 소관사무 | 국민안전처장관",
        "해양경찰청장의 소관사무 중 이 법 제22조의2제1항에 규정된 사무 | 국민안전처장관",
        "해양경찰청장의 소관사무 중 수사 및 정보에 관한 사무(해상에서 발생한 사건의 수사 및 정보에 관한 사무는 제외) | 경찰청장",
    ),
    "18536535": (
        "안전행정부 | 대통령령으로 정하는 바에 따라 행정자치부, 국민안전처 또는 인사혁신처",
        "해양수산부 | 대통령령으로 정하는 바에 따라 해양수산부 또는 국민안전처",
        "소방방재청 | 대통령령으로 정하는 바에 따라 국민안전처",
        "해양경찰청 | 대통령령으로 정하는 바에 따라 국민안전처 또는 경찰청",
    ),
    "18536536": (
        "국무위원 후보자(교육부장관) | 국무위원 후보자(부총리 겸 교육부장관)",
    ),
    "30587837": (
        "대통령경호실장의 소관사무 | 대통령경호처장",
        "국민안전처장관의 소관사무 중 이 법 제34조제1항에 규정된 사무 | 행정안전부장관",
        "국민안전처장관의 소관사무 중 이 법 제34조제7항에 규정된 사무 | 소방청장",
        "국민안전처장관의 소관사무 중 이 법 제43조제2항에 규정된 사무 | 해양경찰청장",
        "미래창조과학부장관의 소관사무 | 과학기술정보통신부장관",
        "미래창조과학부장관의 소관사무 중 기술창업활성화 관련 창조경제 진흥에 관한 사무 | 중소벤처기업부장관",
        "행정자치부장관의 소관사무 | 행정안전부장관",
        "산업통상자원부장관의 소관사무 중 이 법 제44조에 규정된 사무 및 지역산업 지원에 관한 사무 | 중소벤처기업부장관",
        "경찰청장의 소관사무 중 이 법 제43조제2항에 규정된 사무(법률 제12844호 정부조직법 일부개정법률 부칙 제2조제1항에 따라 경찰청장이 승계한 사무를 말한다) | 해양경찰청장",
        "중소기업청장의 소관사무 중 이 법 제37조제1항에 규정된 사무 | 산업통상자원부장관",
        "중소기업청장의 소관사무 중 이 법 제44조에 규정된 사무 | 중소벤처기업부장관",
        "금융위원회의 소관사무 중 기술보증기금 관리에 관한 사무 | 중소벤처기업부장관",
    ),
    "30587838": (
        "대통령경호실 | 대통령령으로 정하는 바에 따라 대통령경호처",
        "국민안전처 | 대통령령으로 정하는 바에 따라 행정안전부ㆍ소방청 또는 해양경찰청",
        "미래창조과학부 | 대통령령으로 정하는 바에 따라 과학기술정보통신부 또는 중소벤처기업부",
        "행정자치부 | 대통령령으로 정하는 바에 따라 행정안전부",
        "산업통상자원부 | 대통령령으로 정하는 바에 따라 산업통상자원부 또는 중소벤처기업부",
        "경찰청 | 대통령령으로 정하는 바에 따라 경찰청 또는 해양경찰청",
        "중소기업청 | 대통령령으로 정하는 바에 따라 산업통상자원부 또는 중소벤처기업부",
        "금융위원회 | 대통령령으로 정하는 바에 따라 중소벤처기업부 또는 금융위원회",
    ),
    "30587839": (
        "국무위원 후보자(미래창조과학부장관) | 국무위원 후보자(과학기술정보통신부장관)",
        "국무위원 후보자(행정자치부장관) | 국무위원 후보자(행정안전부장관)",
        "국무위원 후보자(산업통상자원부장관) | 국무위원 후보자(산업통상자원부장관)",
    ),
    "34746684": (
        "국토교통부장관의 소관사무 중 이 법 제39조제1항에 규정된 사무 | 환경부장관",
    ),
    "91780267": (
        "국토교통부장관의 소관사무 중 이 법 제39조제1항에 규정된 사무 | 환경부장관",
    ),
    "125689249": (
        "국가보훈처장의 소관사무 | 국가보훈부장관",
        "외교부장관의 소관사무 중 이 법 제30조제3항에 규정된 사무 | 재외동포청장",
    ),
    "125689355": (
        "국가보훈처 | 대통령령으로 정하는 바에 따라 국가보훈부",
        "외교부 | 대통령령으로 정하는 바에 따라 외교부 또는 재외동포청",
    ),
    "135560601": (
        "보건복지부장관의 소관사무 중 이 법 제28조제1항에 규정된 사무 | 교육부장관",
    ),
    "156623127": (
        "기획재정부장관의 소관사무 중 이 법 제23조제1항에 규정된 사무 | 기획예산처장관",
        "기획재정부장관의 소관사무 중 이 법 제30조제1항에 규정된 사무 | 재정경제부장관",
        "과학기술정보통신부장관의 소관사무 중 이 법 제28조제1항에 규정된 사무 | 지식재산처장",
        "산업통상자원부장관의 소관사무 중 이 법 제41조제1항에 규정된 사무 | 산업통상부장관",
        "산업통상자원부장관의 소관사무 중 이 법 제43조제1항에 규정된 사무 | 기후에너지환경부장관",
        "환경부장관의 소관사무 | 기후에너지환경부장관",
        "고용노동부장관의 소관사무 중 이 법 제45조에 규정된 사무 | 성평등가족부장관",
        "여성가족부장관의 소관사무 | 성평등가족부장관",
        "통계청장의 소관사무 | 국가데이터처장",
        "특허청장의 소관사무 | 지식재산처장",
    ),
    "156623129": (
        "기획재정부 | 대통령령으로 정하는 바에 따라 기획예산처 또는 재정경제부",
        "과학기술정보통신부 | 대통령령으로 정하는 바에 따라 과학기술정보통신부 또는 지식재산처",
        "산업통상자원부 | 대통령령으로 정하는 바에 따라 산업통상부 또는 기후에너지환경부",
        "환경부 | 기후에너지환경부",
        "고용노동부 | 대통령령으로 정하는 바에 따라 고용노동부 또는 성평등가족부",
        "여성가족부 | 성평등가족부",
        "통계청 | 국가데이터처",
        "특허청 | 지식재산처",
    ),
    "156623131": (
        "국무위원 후보자(부총리 겸 기획재정부장관) | 국무위원 후보자(부총리 겸 재정경제부장관)",
        "국무위원 후보자(부총리 겸 교육부장관) | 국무위원 후보자(교육부장관)",
        "국무위원 후보자(과학기술정보통신부장관) | 국무위원 후보자(부총리 겸 과학기술정보통신부장관)",
        "국무위원 후보자(산업통상자원부장관) | 국무위원 후보자(산업통상부장관)",
        "국무위원 후보자(환경부장관) | 국무위원 후보자(기후에너지환경부장관)",
        "국무위원 후보자(여성가족부장관) | 국무위원 후보자(성평등가족부장관)",
    ),
}


def quoted(text):
    return json.dumps(text, ensure_ascii=False)


def lines(node):
    # Keep paragraph and line boundaries, including amendment notes.
    for br in node.select("br"):
        br.replace_with("\n")
    return "\n".join(line for p in node.select("p") for part in p.text.split("\n")
                     if (line := " ".join(part.split())))


def split_article(body, text):
    """Use the source layout, not punctuation inside a legal sentence."""
    heading = " ".join(body.select_one("label").text.split())
    result, rendered = [], []
    for tag in body.select("p"):
        part = "\n".join(s for line in tag.text.split("\n") if (s := " ".join(line.split())))
        if not part:
            continue
        style, = tag["class"]
        if style == "pty1_p4":
            part = part.removeprefix(heading).strip()
            kind = ".paragraph 1" if part.startswith("①") else ".body"
        elif style == "pty1_de2_1":
            if not "②" <= part[0] <= "⑳":
                raise ValueError(f"Check paragraph: {part}")
            kind = f".paragraph {ord(part[0]) - ord('①') + 1}"
        elif style == "pty1_de2h":
            number, sub = re.match(r"^(\d+)(?:의(\d+))?\.", part).groups()
            kind = f".item ⟨{number}, {sub or 0}⟩"
        elif style == "pty1_de3":
            kind = ".subitem " + quoted(re.match(r"^([가-힣])\.", part)[1])
        elif style == "pty1_de4_1":
            kind = ".detail " + re.match(r"^(\d+)\)", part)[1]
        elif style == "pty1_de2":
            kind = ".note"
        else:
            raise ValueError(f"Unknown style {style}")
        result.append(f"    ⟨{kind}, {quoted(part)}⟩")
        rendered.append(part)
    if not result or heading + " " + "\n".join(rendered) != text:
        raise ValueError(f"Lost text: {text[:100]}")
    return quoted(heading) + ", #[\n" + ",\n".join(result) + "]"


def convert(html, module, title, seq, effective, last, count, deleted_count, supplements):
    soup = BeautifulSoup(html, "lxml")
    for key, expected in [("lsNm", title), ("lsiSeq", str(seq)), ("efYd", effective)]:
        if soup.select_one("#" + key)["value"] != expected:
            raise ValueError(f"{title} {key} mismatch")
    for image in soup.select("div.lawcon img, #arDivArea p:not(.pty3) img"):
        if image.get("alt") == "위임행정규칙" and image.find_parent("div", class_="btn_rule"):
            continue
        key = image["src"].split("flSeq=")[-1]
        alt = image.get("alt", "")
        if alt.startswith("@@LATEX@@"):
            # Preserve the official accessible formula and the definitions of its variables.
            formula, end, definitions = alt.removeprefix("@@LATEX@@").partition("@@/LATEX@@")
            if not end or not formula:
                raise ValueError(f"Incomplete formula in {key}")
            image.replace_with("\n" + formula + definitions + "\n")
            continue
        if key not in TABLES:
            raise ValueError(f"Check for text in {image['src']}")
        image.replace_with("\n".join(TABLES[key]))
    description = " ".join(soup.select_one("#conTop .ct_sub").text.split())
    articles, preamble, headings = [], [], {}
    numbers, deleted = [], 0
    levels = "편장절관항목"
    for group in soup.select("#conScroll > div.pgroup"):
        heading = group.select_one("p.gtit")
        if heading:
            label = " ".join(heading.text.split())
            level = levels.index(re.match(r"제\d+(.)", label)[1])
            headings = {k: v for k, v in headings.items() if k < level}
            headings[level] = label
            continue
        body = group.select_one("div.lawcon")
        box = body.select_one("input[name=joNoList]")
        text = lines(body)
        if not box or box["value"].startswith("0:"):
            if module != "Constitution" or articles:
                raise ValueError(f"Unnumbered provision: {text[:50]}")
            preamble.append(text)
            continue
        n, sub = map(int, box["value"].split(":")[:2])
        number = f"제{n}조" + (f"의{sub}" if sub else "")
        if not text.startswith(number) or len(text) <= len(number):
            raise ValueError(f"Check {number}: {text[:50]}")
        numbers.append((n, sub))
        removed = bool(body.select_one('input[id^="delJo"]'))
        if removed != text[len(number):].strip().startswith("삭제"):
            raise ValueError(f"Check deletion marker: {text[:50]}")
        deleted += removed
        path = " / ".join(headings.values())
        content = split_article(body, text)
        articles.append(f"  ⟨⟨{n}, {sub}⟩, {str(removed).lower()}, {quoted(path)}, {content}⟩")
    addenda = [lines(group) for group in soup.select("#arDivArea > div.pgroup")]
    return render_edition(module, title, seq, effective, last, count, deleted_count, supplements,
                          description, preamble, articles, numbers, deleted, addenda)


def render_edition(module, title, seq, effective, last, count, deleted_count, supplements,
                   description, preamble, articles, numbers, deleted, addenda, *, archived=False):
    if numbers != sorted(set(numbers)) or [n for n, sub in numbers if not sub] != list(range(1, last + 1)):
        raise ValueError(f"{title}: missing, duplicate or unsorted article")
    if (len(articles), deleted, len(addenda)) != (count, deleted_count, supplements):
        raise ValueError(f"{title}: got {len(articles)}, {deleted}, {len(addenda)}")
    if module == "Constitution" and len(preamble) != 3:
        raise ValueError("Check preamble")

    code = module[0].lower() + module[1:]
    out = ["import KoreanLaw.Source.Types", "",
           ("-- 국가법령정보센터 원문 보관본(legalize-kr)에서 scripts/import_laws.py로 생성한 자료입니다."
            if archived else "-- 국가법령정보센터 시행본에서 scripts/import_laws.py로 생성한 자료입니다."),
           f"namespace KoreanLaw.Source.{module}", ""]
    # Bounded literals also keep Lean's generated functions small.
    chunks = []
    for i in range(0, len(articles), 32):
        name = f"part{len(chunks)}"
        chunks.append(name)
        out += [f"private def {name} : Array Article := #[",
                ",\n".join(articles[i:i + 32]), "]", ""]
    out += ["def edition : Edition where", f"  code := .{code}", f"  seq := {seq}",
            f"  effective := {quoted(effective)}", f"  description := {quoted(description)}",
            "  preamble := " + quoted("\n".join(preamble)),
            "  articles := " + " ++ ".join(chunks),
            "  addenda := #[", ",\n".join("    " + quoted(x) for x in addenda),
            "  ]", "", f"end KoreanLaw.Source.{module}", ""]
    return "\n".join(out)


def archive_url(module, title):
    revision = ARCHIVE_PREVIOUS.get(module, ARCHIVE_REVISION)
    # 폐지된 동명 법률과 별도로 수록된 현행본의 파일명.
    filename = "법률(법률).md" if module in {"LaborStandards", "LaborRelations"} else "법률.md"
    path = quote(title.replace(" ", "") + "/" + filename)
    return f"https://raw.githubusercontent.com/legalize-kr/legalize-kr/{revision}/kr/{path}"


def archive_lines(body, heading):
    # 국민건강보험법의 산식은 원문 보관본이 제공하는 텍스트를 보존한다.
    body = re.sub(r'\s*<img [^>]*>\s*┌─+┐\s*│([^│]+)│\s*└─+┘\s*</img>', r' \1', body)
    if "<img" in body:
        raise ValueError(f"{heading}: unsupported image")
    result = []
    for raw in body.splitlines():
        line = " ".join(raw.split()).replace(r"\.", ".")
        if not line:
            continue
        if m := re.fullmatch(r"\*\*([①-⑳㉑-㉟])\*\*(.*)", line):
            ch, content = m.groups()
            n = ord(ch) - ord("①") + 1 if ch <= "⑳" else ord(ch) - ord("㉑") + 21
            line = ch + content
            kind = f".paragraph {n}"
        elif m := re.match(r"^(\d+)(?:의(\d+))?\.", line):
            kind = f".item ⟨{m[1]}, {m[2] or 0}⟩"
        elif m := re.match(r"^([가-힣])\.", line):
            kind = ".subitem " + quoted(m[1])
        elif m := re.match(r"^(\d+)\)", line):
            kind = ".detail " + m[1]
        elif not result:
            kind = ".body"
        else:
            raise ValueError(f"{heading}: unsupported line structure")
        result.append(f"    ⟨{kind}, {quoted(line)}⟩")
    if not result:
        raise ValueError(f"{heading}: empty article")
    return quoted(heading) + ", #[\n" + ",\n".join(result) + "]"


def convert_archive(text, module, title, seq, effective, last, count, deleted_count, supplements):
    _, metadata, text = text.split("---\n", 2)

    def field(name):
        match = re.search(rf"^{name}: (.+)$", metadata, re.M)
        if not match:
            raise ValueError(f"{title}: missing {name}")
        return match[1].strip("'\"")

    if (field("제목") != title or field("법령구분") != "법률" or field("상태") != "시행"
            or int(field("법령MST")) != seq or field("시행일자").replace("-", "") != effective):
        raise ValueError(f"{title}: check edition")
    description = (f"[시행 {field('시행일자')}] [법률 제{int(field('공포번호'))}호, "
                   f"{field('공포일자')}, 공포]")
    body, annex = text.split("\n## 부칙\n")
    parts = re.split(r"(?m)^(?=부칙(?:[ \t]*\([^\n<]*\))?[ \t]*<)", annex)
    if parts[0].strip():
        raise ValueError(f"{title}: unexpected addendum heading")
    addenda = ["\n".join(line.strip() for line in part.splitlines() if line.strip())
               for part in parts[1:]]
    levels, headings = "편장절관", {}
    articles, numbers, deleted = [], [], 0
    sections = re.split(r"(?m)^#{1,5} ", body)
    if sections[0].strip() or sections[1].strip() != title:
        raise ValueError(f"{title}: unexpected preamble")
    for section in sections[2:]:
        label, _, content = section.partition("\n")
        if m := re.match(r"제\d+([편장절관])", label):
            if content.strip():
                raise ValueError(f"{title}: unexpected section text")
            level = levels.index(m[1])
            headings = {k: v for k, v in headings.items() if k < level}
            headings[level] = label.strip()
            continue
        m = re.fullmatch(r"(제(\d+)조(?:의(\d+))?)\s*(.*)", label)
        if not m:
            raise ValueError(f"{title}: unexpected article heading")
        n, sub = int(m[2]), int(m[3] or 0)
        heading = m[1] + m[4]
        removed = content.lstrip().startswith("삭제")
        numbers.append((n, sub))
        deleted += removed
        path = " / ".join(headings.values())
        article = archive_lines(content, heading)
        articles.append(f"  ⟨⟨{n}, {sub}⟩, {str(removed).lower()}, {quoted(path)}, {article}⟩")
    return render_edition(module, title, seq, effective, last, count, deleted_count, supplements,
                          description, [], articles, numbers, deleted, addenda, archived=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--html-dir", type=Path, help="read <lsiSeq>.html and <lsiSeq>.md files offline")
    parser.add_argument("--check", action="store_true", help="fail on any difference without writing")
    args = parser.parse_args()
    for spec in EDITIONS:
        module, title, seq, effective, *_ = spec
        archived = spec in ARCHIVE_EDITIONS
        if args.html_dir:
            suffix = ".md" if archived else ".html"
            raw = (args.html_dir / f"{seq}{suffix}").read_text(encoding="utf-8")
        else:
            if archived:
                url = archive_url(module, title)
            else:
                url = (f"https://www.law.go.kr/LSW/lsInfoR.do?lsiSeq={seq}&efYd={effective}"
                       "&chrClsCd=010202&urlMode=lsInfoP")
            with urllib.request.urlopen(url, timeout=60) as response:
                raw = response.read().decode("utf-8")
        source = (convert_archive if archived else convert)(raw, *spec)
        path = ROOT / f"{module}.lean"
        if args.check:
            if path.read_text(encoding="utf-8") != source:
                raise SystemExit(f"{path} differs")
        else:
            path.write_text(source, encoding="utf-8")
        print(title, seq, effective, path.name)


if __name__ == "__main__":
    main()
