/-! 여러 법령에서 공통으로 쓰는 조문 식별자와 정족수 계산. -/

namespace KoreanLaw

inductive Code where
  | constitution | civil | criminal | commercial
  | civilProcedure | criminalProcedure | administrative
  | october27 | itaewon | report112 | rescue119
  | emergency119 | flightDecember29 | veterans1959 | dismissal1980
  | soloEnterprise | pyeongChang2018
  | administrativeProcedure | administrativeAppeals | administrativeLitigation
  | administrativeInvestigation | publicOrder | civilExecution
  | nonContentious | courtOrganization | nationalTaxes
  | localTaxes
  | nationality | constitutionalCourt | nationalAssembly
  | governmentOrganization | localAutonomy | nationalOfficials
  | localOfficials | petition | informationDisclosure
  | personalInformation
  | promulgation | genderEquality | administrativeRegulation
  | civilPetitions | electronicGovernment | publicRecords
  | publicData | governmentEvaluation | statistics
  | stateCompensation | legalAid | civilConciliation
  | arbitration | familyLitigation | privateInternational
  | familyRegistration | realEstateRegistration | commercialRegistration
  | courtDeposit | residentRegistration | nationalFinance
  | localFinance | nationalAccounting | localAccounting
  | nationalContracts | localContracts | laborStandards
  | employmentPolicy | laborRelations | minimumWage
  | socialSecurity | socialWelfare | healthcare
  | healthInsurance | education | healthyFamily
  | higherEducation | lifelongEducation | culture
  | koreanLanguage | consumers | smallEnterprises
  | cooperatives | scienceTechnology | intelligentInformatization
  | electronicDocuments | nationalTerritory | waterManagement
  | internationalDevelopment | architecture
  | healthScreening | supplyChains | policeWelfare
  | tourism | spatialData | veteransPolicy
  | heritage | standards | safetyEducation
  | leisure | militaryMeals | militaryWelfare
  | militaryService | workerWelfare | remoteEducation
  | culturalIndustry | civilDefense | communications
  | charges | forestry | lifeSafety
  | firefighterWelfare | fisheries | sports
  | foodSafety | violencePrevention | film
  | population | humanResources | qualifications
  | volunteering | overseasKoreans | foreignResidents
  | electricityIndustry | telecommunications | productSafety
  | housing | infrastructure | intellectualProperty
  | truthCommission | railways | youngAdults
  | koreanWave | maritimeSafety | oceanPolicy
  | museums | disability | olderPersons
  | publicHealth | youthProtection
  | environmentalPolicy | fireServices | constructionIndustry
  | sustainableDevelopment | youth | agriculture
  | carbonNeutrality | microEnterprises | artificialIntelligence
  | dataIndustry
  | boardOfAudit | publicAudit | publicInstitutions
  | publicFundsRecovery | parliamentaryInspection | electionCommission
  | politicalParties | localReferendum | residentRecall
  | antiCorruption | subsidies | localSubsidies
  | procurement | electronicProcurement | administrativeExecution
  | administrativeAgents | governmentCommittees | legalInformation
  | passports | refugees | policeDuties
  | policeOrganization | minorOffenses | martialLaw
  | assembly | communicationsPrivacy | habeasCorpus
  | juryTrial | summaryTrials | juveniles
  | crimeVictims | crimeReporters | pardons
  | extradition | criminalAssistance | civilAssistance
  | stateLitigation | electronicCivilProcedure | electronicCriminalProcedure
  | barExam | housingLease | commercialLease
  | rentalFraud | housingSupport | realtors
  | appraisal | realEstatePrices | realEstateNames
  | specialRegistration | realEstateDevelopment | buildingSales
  | developmentGains | landCompensation | provisionalRegistration
  | movableCollateral | guardianshipRegistry | lostProperty
  | roadAddresses | sealCertificates | charitableTrusts
  | financialConsumers | financialNames | depositProtection
  | electronicFinance | virtualAssets | onlineInvestment
  | voicePhishing | creditInformation | personalDebtors
  | lending | insuranceFraud | financialTransactions
  | standardTerms | electronicCommerce | doorToDoorSales
  | fairTrade | franchiseTransactions | agencyTransactions
  | consumerCooperatives | foreignExchange | employmentInsurance
  | nationalPension | pensionLinkage | retirementBenefits
  | fixedTermWork | dispatchedWorkers | foreignWorkers
  | equalEmployment | ageDiscrimination | youthEmployment
  | jobSeekers | vocationalSkills | technicalQualifications
  | laborAttorneys | officialsUnions | teachersUnions
  | laborCouncil | socialEnterprises | emergencyWelfare
  | longTermCare | domesticViolencePrevention | domesticViolence
  | stalkingPrevention | stalking | sexualViolencePrevention
  | sexualViolence | traffickingPrevention | disabilityDiscrimination
  | multiculturalFamilies | domesticAdoption | internationalAdoption
  | childCare | childAbuse | missingChildren
  | youthCarers | familyFriendly | youthWelfare
  | outOfSchoolYouth | homelessness | lonelyDeaths
  | cancer | dementia | rareDiseases
  | aidsPrevention | oralHealth | nutrition
  | healthFoods | childNutrition | dietaryEducation
  | drinkingWater | bloodManagement | lifeSustainingTreatment
  | bioethics | medicalTechnicians | healthWorkforce
  | localHospitals | healthTechnology | inVitroDiagnostics
  | cosmetics | crisisPregnancy | earlyEducation
  | educationOfficials | teachersStatus | schoolViolence
  | schoolAccidents | schoolMeals | schoolLibraries
  | schoolEnvironment | basicEducation | alternativeEducation
  | studentSupport | careerEducation | giftedEducation
  | academicResearch | artsPromotion | performances
  | popularCulture | artistWelfare | readingCulture
  | pressArbitration | electronicSignature | locationInformation
  | internetAddresses | cloudComputing | informationInfrastructure
  | informationSecurityIndustry | communicationsConvergence | virtualConvergence
  | contentIndustry | knowledgeInformation | supercomputing
  | strategicTechnology | technologyTransfer | industrialTechnologyProtection
  | industrialInnovation | basicResearch | laboratorySafety
  | startupSupport | womenEnterprises | disabilityEnterprises
  | seriousAccidents | childSafety | childProducts
  | firePrevention | fireFacilities | hazardousMaterials
  | electricalSafety | disasterRelief | earthquakeDisasters
  | trafficSafety | accessibleTransport | parking
  | aviationSecurity | noiseVibration | environmentalHealth
  | environmentalAssessment | pollutionDamage | circularEconomy
  | wetlands | groundwater
  | publicEthics | conflictOfInterest | localInitiatives
  | assemblyTestimony | assemblySecretariat | hometownDonations
  | militaryDisclosure | overseasStatus | immigration
  | specialInspector | attorneys | judicialScriveners
  | notaries | corruptionInvestigation | probation
  | criminalProceeds | economicCrimes | aggravatedCrimes
  | violentActs | litigationExpedition | apartmentManagement
  | urbanDevelopment | unitOwnership | privateRental
  | stateProperty | guarantorProtection | fidelityGuarantee
  | trusts | buildingManagement | housingBenefit
  | interestLimit | debtCollection | inclusiveFinance
  | productLiability | fairAdvertising | subcontracting
  | largeRetail | banking | bankOfKorea
  | creditFinance | socialVouchers | basicPension
  | workersCompensation | hiringProcedures | laborInspection
  | laborCommission | socialWorkers | domesticWorkers
  | constructionWorkers | industrialTransition | childWelfare
  | childAllowance | childSexProtection | childSupport
  | minorGuardians | childAbduction | genderAssessment
  | developmentalDisabilities | independentLiving | disabledChildren
  | nursing | infectiousDiseases | emergencyMedicine
  | integratedCare | medicalDisputes | catastrophicExpenses
  | mentalHealth | medicalAid | organTransplant
  | patientSafety | educationCommission | privateSchools
  | privateAcademies | specialEducation | priorLearning
  | educationDisclosure | libraries | games
  | publishing | musicIndustry | informationNetworks
  | software | digitalInclusion | dataAdministration
  | digitalIndustry | inventions | unfairCompetition
  | ventureBusinesses | ventureInvestment | industryDigital
  | facilitySafety | disasterInsurance | natureParks
  | forestProtection | pedestrians | trafficAccidents
  | playgrounds | indoorAir | publicVenues
  | animalProtection
  | entrustedElections | officialTraining | publicWorkforce
  | publicInterestCorporations | nationalSecurityCouncil | localAllocationTax
  | assemblyBudget | legislativeResearch | centralLocalCooperation
  | localEnterprises | prosecutorDiscipline | prosecutionService
  | civilFilingFees | civilCosts | smallClaims
  | securitiesClassActions | enforcementOfficers | criminalCompensation
  | criminalCosts | criminalRecords | buildingAct
  | publicProperty | farmland | housingRedevelopment
  | developmentProjects | propertyReports | realEstateInvestment
  | capitalRegion | housingAct | cadastralResurvey
  | financialBenchmarks | financialServicesCommission | financialInnovation
  | financialGovernance | insuranceBusiness | communityCredit
  | creditUnions | securitization | externalAudit
  | installmentSales | insurancePremiums | officialCouncils
  | basicLivelihood | laborParticipation | laborRelationsSupport
  | seniorJobs | communityChest | disabilityEmployment
  | disabilityPension | employmentServices | marriageBrokers
  | separatedFamilies | interKoreanFamilies | defectorSettlement
  | northKoreanRights | prostitutionPrevention | childPoverty
  | womenCareers | childCareAct | singleParentFamilies
  | tuberculosis | publicHealthCare | publicHygiene
  | universityHospitals | maternalHealth | foodDonations
  | foodLabeling | foodSanitation | medicalDevices
  | medicalService | educationFacilities | universityLibraries
  | culturalDiversity | artsEducation | lawSchools
  | sportsForAll | artistsRights | smallLibraries
  | schoolHealth | schoolSports | designProtection
  | chipLayouts | mediaCommission | broadcasting
  | industrialDesign | trademarks | copyright
  | telecomBusiness | radioWaves | communicationsWorks
  | cleanAir | publicTransport | fireInvestigation
  | waterSupply | autoLiability | disasterSafety
  | consumerProductSafety | sewerage | chemicals
  | environmentDisputes
  | publicHolidays | hearings | intelligenceService
  | presidentialTransition | presidentialRecords | presidentialSecurity
  | assemblyAssistants | assemblyArchives | assemblyFuture
  | economicAdvisory | scienceAdvisory | stateFunerals
  | armedForces | diplomaticAcademy | militaryCivilService
  | diplomaticMissions | honors | aerospaceAgency
  | formerPresidents | localOfficialTraining | roadTraffic
  | privateSecurity | policeOfficials | seriousCrimeOffice
  | specialCounsel | violentOffenses | suspectDisclosure
  | unpaidFines | juvenileTreatment | medicalTreatmentCustody
  | appealsToSupremeCourt | criminalJusticeIT | videoTrials
  | volunteerPatrol | petitionPolice | coastGuard
  | maritimePolicing | policeAssistance | policeUniforms
  | officialConfiscation | roads | architects
  | housingSites | rentalHousingWelfare | insolventRentals
  | realtyServices | realtyBoard | movableMortgage
  | factoryMortgages | standingTimber | landUsePermits
  | landscapes | stationAreas | constructionTechnology
  | architectureServices | localCommercialAreas | tollRoads
  | urbanRailways | innovationCities | ruralRoads
  | incomeTax | valueAddedTax | inheritanceTax
  | priceStability | depositTaking | onlineBanks
  | savingsBanks | industrialBank | postalSavings
  | regionalGuarantees | housingFinance | assetManagement
  | investmentCorporation | publicAccountants | financialGroups
  | financialRestructuring | treasuryBonds | localVouchers
  | coveredBonds | taxOffenses | occupationalSafety
  | wageGuarantee | essentialWorkers | pneumoconiosis
  | dualTraining | vocationalTraining | skilledWorkers
  | farmLabor | farmersInsurance | seafarerAccidents
  | socialServices | publicRescuers | athleteWelfare
  | veteransSupport | ruralWelfare | meritoriousPersons
  | veteransCompensation | independencePatriots | warVeterans
  | workforceDevelopment | nationalHumanRights | publicReporting
  | youthActivities | marriageReports | overseasFamilyRegister
  | absenceDeclaration | filialPiety | familyRites
  | braille | koreanSign | disabledArtists
  | consularAssistance | sakhalinKoreans | koryoin
  | emigration | democratization | jejuApril
  | ferryVictims | wartimeVictims | mineVictims
  | pharmaceuticals | regionalHealth | digitalMedical
  | injuryPrevention | productRisk | cordBlood
  | humanTissue | tobaccoHarms | regionalDoctors
  | koreanMedicine | pharmaIndustry | deviceIndustry
  | crisisMedicalProducts | mealSupport | traumaCenter
  | redCross | fireHospital | dentalHospitals
  | seoulDentalHospital | healthOffenses | schoolEducation
  | nationalSports | tourismBusiness | literature
  | academicCredits | characterEducation | schoolComplexes
  | isolatedSchools | scienceEducation | overseasEducation
  | privateUniversityReform | universityAccounts | openUniversity
  | scholarshipFoundation | studentLoanRepayment | comics
  | animation | sportsClubs | esports
  | sportsFacilities | patents | autonomousVehicles
  | drones | robots | printing3D
  | strategicIndustries | midMarket | smallBusinessPromotion
  | smartManufacturing | corporateLabs | researchIndustry
  | internetBroadcasting | newspapers | localBroadcasting
  | newsAgencies | electronicTrade | tradePractices
  | distributedEnergy | energy | livelihoodIndustries
  | waterEnvironment | wasteDisposal | natureConservation
  | naturalDisasters | elevatorSafety | fineDust
  | airRegions | ozone | persistentPollutants
  | chemicalsRegistration | waterReuse | rivers
  | urbanFlooding | urbanForests | mountains
  | zoos | tidalFlats | marineDebris
  | waterRescue | accidentInvestigation
  | nationalDays | politicalFunds | assemblyLibrary
  | seoulAdministration | postalServices | publicDiplomacy
  | governmentClaims | organizationDues | peacekeeping
  | donations | interKoreanRelations | interKoreanExchange
  | ruralCommission | governmentSupplies | supplyCatalog
  | economicWaters | signatureConfirmation | nonprofitGroups
  | territorialSea | overseasRegistration | governmentAds
  | governmentEnterpriseBudget | specialEnvoys | sponsoredInstitutes
  | executiveAgencies | accountingLiability | localResearch
  | consularNotarization | defenseAccount | militaryAgencies
  | nationalSecurity | counterterrorism | militaryCrimes
  | militarySecrets | militaryPolice | electronicMonitoring
  | incendiaryBottles | securitySurveillance | sexTrade
  | medicalTreatmentForOffenders | firearms | improperSolicitation
  | internationalCrimes | prisonerTransfer | foreignBribery
  | forensicDNA | narcoticsTrafficking | corruptionAssets
  | illegalPoliticalFunds | speculativeActs | gamblingCommission
  | privatePrisons | corporateRegistration | stowaways
  | judgePay | militaryUniforms | publicAdvocates
  | prisonWork | militaryLawyers | publicMorals
  | greenBuildings | cityParks | urbanTransport
  | urbanRenewal | industrialSites | bicycles
  | reconstructionGains | housingFund | housingCorporation
  | passengerTransport | motorVehicles | landInformationCorp
  | defenseFacilities | moonlightRail | logisticsFacilities
  | industrialComplexPermits | islands | smallStreams
  | newPorts | administrativeCity | smallTowns
  | sustainableTransport | undergroundSafety | railBusiness
  | railConstruction | riverLandCompensation | portRedevelopment
  | gadeokAirport | gadeokAuthority | rapidTransit
  | customsBrokers | taxCollection | technologyGuarantee
  | taxAgents | creditGuarantee | liquorTax
  | securitiesTax | developmentBank | exportImportBank
  | financialHoldings | taxData | taxAllocation
  | ruralGuarantee | ruralSavings | securedDebentures
  | cooperationFund | independenceBonds | badChecks
  | shipMutual | revenueStamps | customsRefund
  | checks | billsOfExchange | nuclearLiability
  | oilDamage | localTaxCollection | stabilizationBonds
  | fireInsurance | financialInstitutions | publicFundsRedemption
  | smeWorkforce | microbusinessSupport | seafarers
  | shipOfficers | taxiDevelopment | retiredEducators
  | parcelDelivery | servicePay | militaryMutual
  | alternativeService | conscription | fireOfficials
  | dismissedCivilServants | seniorIndustry | policeMutual
  | scientistsMutual | correctionsMutual | veteransEmployment
  | militaryWelfareFund | fireMutual | localOfficialsMutual
  | urbanMakers | villageEnterprises | forestWelfare
  | ruralWomen | disqualifiedBenefits | usForcesWorkers
  | professionalGroups | laborEducation | teachersMutual
  | earlyEducationAccount | may18Special | march15Restoration
  | sewolTruth | may18Merit | may18Compensation
  | may18Inquiry | wartimeAbduction | irregularWarfare
  | geochangRestoration | prisonersOfWar | postArmisticeAbduction
  | emergencyRetrial | nogeunri | forcedMobilization
  | seniorAssociation | dokdoVolunteers | dongEuiVictims
  | donghakRestoration | democracyMemorial | bumaRestoration
  | socialDisasters | samcheong | westSeaIslands
  | sewolHull | excludedTeachers | yeosuSuncheon
  | unVeterans | shrinkingAreas | collaborationInquiry
  | quarantine | publicRestrooms | controlledSubstances
  | funeralServices | healthExams | medicalCluster
  | publicHealthScholarship | asbestosRelief | humidifierRelief
  | dogMeatPhaseout | agentOrange | publicVeterinarians
  | nursingAcademy | medicalGraduateSchool | originLabelling
  | tobacco | animalHealthInstitutes | publicHealthInstitutes
  | aquaticAnimalHealth | veterinarians | cadaverDonation
  | foodDrugSafety | laboratoryAnimals | naturalMedicines
  | regenerativeMedicine | livestockHygiene | globalHealth
  | healthTraining | healthIndustry | veteransCare
  | localEducationAutonomy | educationGrants | kaist
  | educationBroadcast | fineArts | privateSchoolFoundation
  | economicEducation | policeUniversity | publicDesign
  | crafts | tourismFund | incheonUniversity
  | culturalExchange | artsAcademy | sciencesAcademy
  | urbanCampus | independenceHall | historyFoundation
  | buriedHeritage | intangibleHeritage | baduk
  | inventionEducation | legalEducation | campusIndustry
  | sportsIndustry | periodicals | localCulture
  | taekwondo | unificationEducation | strategicLanguages
  | utilityModels | engineers | smeInnovation
  | smeTechnology | industrialStandards | weatherIndustry
  | foreignTrade | tradeInsurance | measurement
  | electricity | corporateRestructuring | foreignInvestment
  | franchisePromotion | managementConsultants | spatialIndustry
  | photonics | scienceTalent | researchEvaluation
  | defenseTechnology | defenseChips | greenBio
  | climateTechnology | farmInformation | brainResearch
  | tradeAgency | tradeInfrastructure | defenseProcurement
  | patentAttorneys | rootIndustry | industrialDevelopment
  | forestDisasters | waterLeisure | railwaySafety
  | nuclearSafety | environmentCorporation | coastalAccidents
  | lightPollution | odorControl | livestockWaste
  | constructionWaste | highLevelWaste | airportNoise
  | mineSafety | infrastructureSafety | weatherObservation
  | antarctic | greenPurchasing | timber
  | uninhabitedIslands | radioactiveWaste | erosionControl
  | forestResources | biodiversity | vesselTraffic
  | shipSafety | smallPublicFacilities | fireInstallation
  | fireEquipment | oilPipelines | disasterIndustry
  | ulsanExpo | sharedDictionary | cycleRacing
  | foreignSchools | ancientCapitals | higherEducationAccount
  | scienceMuseums | gist | educationZones
  | heritageFund | heritageRepair | heritageImpact
  | seoulUniversity | aviationMuseum | marineScienceCenter
  | maritimeMuseums | traditionalMusic | internationalSports
  | internationalCulture | modernHeritage | dgist
  | facultyRemedy | independentDegrees | lighthouses
  | artsPatronage | nationalTrust | culturalHeritage
  | broadcastFoundation | koreanHistory | calligraphy
  | confucianHeritage | worldHeritage | scouts
  | sillaCapital | ssireum | cultureHub
  | yeosuExpo | historicRegions | films
  | unist | unesco | elearning
  | humanities | printing | naturalHeritage
  | exhibitions | martialArts | traditionalCulture
  | temples | localUniversities | localCulturalCenters
  | localNewspapers | wellnessTourism | closedSchools
  | pungnap | schoolFacilities | schoolSites
  | classicsInstitute | spaceYouth | tourismOrganization
  | educationInformation | universityCouncil | energyUniversity
  | collegeCouncil | heritageUniversity | youthFederation
  | koreanStudies | seaScouts | museumComplex
  | confucianProperty | corporalPromotion | warRemains
  | warDecorations | airForceSchool | veteransGroups
  | nationalCemeteries | defenseReform | defenseScience
  | defenseUniversity | defenseInformation | defenseScienceAcademy
  | airbaseRelocation | militaryMedicine | militaryBases
  | militaryCourts | militarySupplies | militaryCorrections
  | militaryGoodsCrimes | militaryNoise | militaryTelecom
  | aircraftCertification | militaryAircraft | serviceCompensation
  | militaryPersonnel | militaryPension | sofaCivil
  | sofaCriminal | sofaProperty | sofaCustoms
  | veteransAssociation | civilMilitaryTechnology | defenseWaters
  | defenseIndustry | defenseTechnologyProtection | veteransFund
  | emergencyPreparedness | militaryAcademies | reserves
  | thirdArmyAcademy | repatriation | posthumousPromotion
  | warMemorial | secondYeonpyeong | usFacilities
  | conventionalWeapons | demining | requisition
  | requisitionProperty | cheonan | integratedDefense
  | specialMissionCompensation | specialMissionMerit | defenseInstitute
  | livestockTraceability | animalInfections | reclaimedFarms
  | insectIndustry | farmSupplies | ornamentalFish
  | agricultureMuseum | nationalForests | ruralReturn
  | sericulture | laver | kimchi
  | dairy | angling | cageAquaculture
  | inlandFishery | agriFoodFunds | agriFoodScience
  | farmDistribution | farmQuality | farmCheckoff
  | pesticides | farmBusinesses | farmerDebt
  | ruralLife | farmDisasters | farmInsurance
  | ruralElectricity | ruralHousing | ruralDevelopment
  | directPayments | farmMachinery | agriculturalBioresources
  | farmInfrastructure | offFarmIncome | farmCooperatives
  | farmRestructuring | ruralServices | ruralSpace
  | ruralConvergence | ruralExtension | urbanFarming
  | ruralExchange | horses | borderForests
  | wheat | seaDikes | fertilizers
  | feed | forestEducation | forestTechnology
  | forestRecreation | forestCooperatives | forestRestructuring
  | mountainLand | salt | pineWilt
  | arboreta | fisheriesResearch | seafoodDistribution
  | fishByproducts | fishFood | fisheriesPayments
  | fisheriesAct | fishCooperatives | fishRestructuring
  | fishResources | fishSeeds | smartFarming
  | plantQuarantine | plantVarieties | foodIndustry
  | riceProcessing | grain | apiculture
  | aquaculture | fishingSafety | fishingProtection
  | fishingGrounds | fishingVillages | villageSpecialization
  | coastalFishery | saltCooperative | tobaccoCooperatives
  | agrivoltaics | restaurants | distantWater
  | ginseng | forestryPromotion | forestPayments
  | tradeAdjustment | voluntaryFisheries | bullfighting
  | traditionalLiquor | seeds | regionalFarmProjects
  | localFood | specialtyCrops | tea
  | forestGuards | grassland | livestockIntegration
  | livestock | livestockCheckoff | healingFarms
  | organicFarming | beefTransition | foodTech
  | fourH | agricultureCollege | agriTrade
  | ruralCorporation | racingAuthority | jindoDogs
  | koreanFood | overseasFarming | floriculture
  | nextFarmers | judicialQuota | courtDistricts
  | prosecutorPay | prosecutorQuota | airForceInquiry
  | terrorFinancing | kimInquiry | insurrectionProcedure
  | commentInquiry | confiscatedGoods | choiInquiry
  | temporaryFines | victimFund | judgeDiscipline
  | courtDisasters | nonprofitOfficers | judicialPolice
  | commercialEnactment | maritimeCrimes | marineInquiry
  | accidentalFire | foreignCounsel | foreignSignatures
  | spaceDamages | insurrectionInquiry | investigationInquiry
  | combinedInquiry | courtStampExceptions | governmentCounsel
  | ballotInquiry | arbitrationIndustry | insolvency
  | lawInstitute | constitutionalCrimes | corrections
  | gangwon | gunwi | freeEconomicZones
  | gwangjuAirbase | regulationZones | enterpriseCities
  | industrialRevival | convergenceZones | provincialRelocation
  | dokdo | coastalDevelopment | busanMaritime
  | saemangeum | coalTransition | sejong
  | remoteIslands | ulsan | michuhol
  | seoguName | incheonDistricts | jeonnamGwangju
  | jeonbuk | borderRegions | jeju
  | pyeongtaek | centralInland | decentralization
  | regionalDevelopment | regionalIndustryCrisis | cheongju
  | peaceZones | forestCarbonAid | wildfireRelief
  | highPressureGas | publicWasteFacilities | mineRemediation
  | parkService | ecologyInstitute | geumRiver
  | steepSlopes | meteorology | climateObservation
  | nakdongRiver | climateFund | greenClusters
  | damConservation | dams | islandEcosystems
  | waterIndustry | waterCycle | shootingSafety
  | biologicalInstitutes | naturalRadiation | biocides
  | asbestosSafety | fireIndustry | landfillCorporation
  | waterResources | liquefiedGas | wildlife
  | yeongsanRiver | emissionsTrading | hotSprings
  | nuclearProtection | nuclearDisclosure | biogas
  | modifiedOrganisms | geneticResources | carbonCapture
  | recycling | disasterResources | disasterCommunications
  | businessContinuity | disasterZones | reservoirSafety
  | electronicRecycling | wasteHostRegion | seismicMonitoring
  | highRise | carbonSinks | soil
  | wasteShipments | wasteFacilities | pohang
  | hanRiver | waterCorporation | nuclearInstitute
  | environmentalTechnologyAgency | weaponsControl | environmentCosts
  | environmentalEducation | environmentalIndustry | environmentalCrimes
  | environmentalTesting | pollutionFacilities | greenIndustry
  | greenbelts | aggregates | spatialSurvey
  | publicHousing | landBank | abandonedBuildings
  | publicRegistration | mobilizedLand | escheat
  | landPlanning | vestedProperty | mechanicalSystems
  | plannedCityRenewal | urbanIndustry | urbanRegeneration
  | urbanComplexes | vacantHomes | recoveredLand
  | smartCities | yongsanPark | reliefAssets
  | landscaping | livestockRegistration | waterfronts
  | collaborationAssets | landRegulation | certainBuildings
  | hanok | overseasConstruction | exciseTax
  | publicFundManagement | publicLoans | customs
  | educationTax | transportTax | transportAccount
  | treasury | statePropertyExceptions | internationalTax
  | ruralAccount | ruralTax | registryAccount
  | futureFund | corporateTax | lottery
  | fireAccount | energyAccount | budgetExceptions
  | postalInsuranceAccount | stampTax | importSurcharge
  | tradeTariffs | governmentDeposits | taxOffenseProcedure
  | taxIncentives | realEstateTax | liquorLicenses
  | taipeiTax | securitiesTaxPayment | localTaxAct
  | localTaxIncentives | localFunds | localAdministrativeCharges
  | fiscalInformation | localFinanceMutual | kaesong
  | publicElections | intelligenceStaff | referendum
  | interKoreanFund | nationalFlag | retiredPolice
  | retiredCorrections | retiredFirefighters | formerLawmakers
  | peaceCouncil | rightLiving | specialPostOffices
  | saemaul | electionBodies | calendarEra
  | diplomats | postalManagement | postalAgencies
  | nuclearCommission | auxiliaryPolice | auxiliaryFirefighters
  | volunteerFirefighters | northernProvinces | missionRevenue
  | missionProperty | localInvestedBodies | localStaffQuota
  | localOfficers | standardTime | africaFoundation
  | koreaFoundation | koica | freedomFederation
  | localAdministrationInstitute | overseasRelief | railCrossings
  | constructionMachinery | publicWaters | airportFacilities
  | railAuthority | integratedTransport | marineBioresources
  | internationalShips | aviationCarbon | piracy
  | maritimeSecurity | transportResearch | tramways
  | daeguAirport | metroTransport | pilotage
  | urbanAirMobility | marinas | mobility
  | logistics | foreignFishing | arcticRoute
  | emergencyShipping | privateRoads | shipManagement
  | shipRegistration | ships | shipownerLimitation
  | portEntry | shipInvestment | ballastWater
  | leisureCraft | underwaterRecreation | fishingVessels
  | coastline | excursionBoats | incheonAirport
  | autonomousShips | smartNavigation | railLogistics
  | undergroundRail | cruise | airportsCorporation
  | transportAuthority | expresswayCorporation | roadAuthority
  | railCorporation | oceanInstitute | maritimeAuthority
  | maritimeTraining | oceanBusiness | shippingAssociation
  | aviationBusiness | aviationInstitute | aviationSafety
  | navigationAids | portAuthorities | portTechnology
  | ports | portSafety | portTransport
  | portLabor | portAir | maritimeTraffic
  | offshoreWind | beaches | coastGuardEquipment
  | marineSpace | marineResearch | oceanEducation
  | marineTourism | marineAccidents | marineClusters
  | marineEcosystems | marineTechnology | marineLifeResources
  | deepWater | marineImpact | marineRescue
  | hydrography | marineHealing | marineConservation
  | marineEnvironment | shipping | seabedMining
  | hebeiSpirit | trucking | greenShips
  | greenCars | prisonGuardCompensation | insuranceNotification
  | officialCompensation | officialPension | cooperationPersonnel
  | laborDay | retirementPlanning | privateSchoolPension
  | socialBenefits | assistiveDevices | accessibility
  | disabilityPurchasing | germanWorkers | safetyAgency
  | privatization | scienceInstitutes | distinguishedScientists
  | mining | powerGrid | researchInnovation
  | resourceSecurity | scienceBelt | conventions
  | polarActivities | businessRevitalization | businessDeregulation
  | nanotechnology | businessCooperation | coalCorporation
  | accelerators | urbanGas | autoComponents
  | semiconductors | plantNeighbors | radiationUse
  | broadcastAds | nondestructiveTesting | technologyParks
  | researchAssociations | industrialConvergence | industrialPropertyData
  | industrialClusters | chambers | biotechnology
  | researchBioresources | petroleum | petrochemicals
  | stoneIndustry | coalIndustry | worldTrade
  | industrialMaterials | modularReactors | transmissionNeighbors
  | hydrogen | elevatorIndustry | quantum
  | energyClusters | energyEfficiency | engineeringIndustry
  | womenScientists | researchZones | outdoorAds
  | spaceDevelopment | nuclearPromotion | nuclearOperators
  | retail | freeTradeZones | renewableEnergy
  | conformity | electricalMutual | electricalWork
  | powerTechnology | powerDevelopment | traditionalMarkets
  | smeConversion | smePurchasing | smeCooperatives
  | smartGrid | regionalSmes | districtEnergy
  | astronomy | steel | advancedTalent
  | carbonMaterials | tradeTreaties | tradeResponse
  | researchInstitutions | gasCorporation | miningAgency
  | oilCorporation | researchFoundation | powerCorporation
  | syntheticBiology | aerospaceIndustry | overseasResources
  | returningCompanies | fusion | jointResearch
  | publicFunds | capitalFlight | financialHubs
  | restructuringFunds | strategicInvestment | privateInfrastructure
  | postalGiro | postalMoneyOrders | nuclearIndemnity
  | capitalMarkets | assetRevaluation | electronicNotes
  | electronicSecurities | mint | nationalMedicalCenter
  | ruralMedicine | pathogenResources | seoulUniversityHospital
  | importedFood | foodTesting | cardiovascular
  | hygieneProducts | foreignPatients | suicidePrevention
  | disabilityHealth | medicalResidents | covidVaccination
  | foodCertification | atomicBombSurvivors | hansenVictims
  deriving Repr, DecidableEq, BEq, Inhabited

def Code.all : List Code :=
  [.constitution, .civil, .criminal, .commercial, .civilProcedure, .criminalProcedure, .administrative,
    .october27, .itaewon, .report112, .rescue119, .emergency119,
    .flightDecember29, .veterans1959, .dismissal1980, .soloEnterprise, .pyeongChang2018,
    .administrativeProcedure, .administrativeAppeals, .administrativeLitigation,
    .administrativeInvestigation, .publicOrder, .civilExecution,
    .nonContentious, .courtOrganization, .nationalTaxes,
    .localTaxes,
    .nationality, .constitutionalCourt, .nationalAssembly,
    .governmentOrganization, .localAutonomy, .nationalOfficials,
    .localOfficials, .petition, .informationDisclosure,
    .personalInformation,
    .promulgation, .genderEquality, .administrativeRegulation,
    .civilPetitions, .electronicGovernment, .publicRecords,
    .publicData, .governmentEvaluation, .statistics,
    .stateCompensation, .legalAid, .civilConciliation,
    .arbitration, .familyLitigation, .privateInternational,
    .familyRegistration, .realEstateRegistration, .commercialRegistration,
    .courtDeposit, .residentRegistration, .nationalFinance,
    .localFinance, .nationalAccounting, .localAccounting,
    .nationalContracts, .localContracts, .laborStandards,
    .employmentPolicy, .laborRelations, .minimumWage,
    .socialSecurity, .socialWelfare, .healthcare,
    .healthInsurance, .education, .healthyFamily,
    .higherEducation, .lifelongEducation, .culture,
    .koreanLanguage, .consumers, .smallEnterprises,
    .cooperatives, .scienceTechnology, .intelligentInformatization,
    .electronicDocuments, .nationalTerritory, .waterManagement,
    .internationalDevelopment, .architecture,
    .healthScreening, .supplyChains, .policeWelfare, .tourism,
    .spatialData, .veteransPolicy, .heritage, .standards,
    .safetyEducation, .leisure, .militaryMeals, .militaryWelfare,
    .militaryService, .workerWelfare, .remoteEducation, .culturalIndustry,
    .civilDefense, .communications, .charges, .forestry,
    .lifeSafety, .firefighterWelfare, .fisheries, .sports,
    .foodSafety, .violencePrevention, .film, .population,
    .humanResources, .qualifications, .volunteering, .overseasKoreans,
    .foreignResidents, .electricityIndustry, .telecommunications, .productSafety,
    .housing, .infrastructure, .intellectualProperty, .truthCommission,
    .railways, .youngAdults, .koreanWave, .maritimeSafety,
    .oceanPolicy, .museums, .disability, .olderPersons,
    .publicHealth, .youthProtection,
    .environmentalPolicy, .fireServices, .constructionIndustry, .sustainableDevelopment,
    .youth, .agriculture, .carbonNeutrality, .microEnterprises,
    .artificialIntelligence, .dataIndustry,
    .boardOfAudit, .publicAudit, .publicInstitutions, .publicFundsRecovery,
    .parliamentaryInspection, .electionCommission, .politicalParties, .localReferendum,
    .residentRecall, .antiCorruption, .subsidies, .localSubsidies,
    .procurement, .electronicProcurement, .administrativeExecution, .administrativeAgents,
    .governmentCommittees, .legalInformation, .passports, .refugees,
    .policeDuties, .policeOrganization, .minorOffenses, .martialLaw,
    .assembly, .communicationsPrivacy, .habeasCorpus, .juryTrial,
    .summaryTrials, .juveniles, .crimeVictims, .crimeReporters,
    .pardons, .extradition, .criminalAssistance, .civilAssistance,
    .stateLitigation, .electronicCivilProcedure, .electronicCriminalProcedure, .barExam,
    .housingLease, .commercialLease, .rentalFraud, .housingSupport,
    .realtors, .appraisal, .realEstatePrices, .realEstateNames,
    .specialRegistration, .realEstateDevelopment, .buildingSales, .developmentGains,
    .landCompensation, .provisionalRegistration, .movableCollateral, .guardianshipRegistry,
    .lostProperty, .roadAddresses, .sealCertificates, .charitableTrusts,
    .financialConsumers, .financialNames, .depositProtection, .electronicFinance,
    .virtualAssets, .onlineInvestment, .voicePhishing, .creditInformation,
    .personalDebtors, .lending, .insuranceFraud, .financialTransactions,
    .standardTerms, .electronicCommerce, .doorToDoorSales, .fairTrade,
    .franchiseTransactions, .agencyTransactions, .consumerCooperatives, .foreignExchange,
    .employmentInsurance, .nationalPension, .pensionLinkage, .retirementBenefits,
    .fixedTermWork, .dispatchedWorkers, .foreignWorkers, .equalEmployment,
    .ageDiscrimination, .youthEmployment, .jobSeekers, .vocationalSkills,
    .technicalQualifications, .laborAttorneys, .officialsUnions, .teachersUnions,
    .laborCouncil, .socialEnterprises, .emergencyWelfare, .longTermCare,
    .domesticViolencePrevention, .domesticViolence, .stalkingPrevention, .stalking,
    .sexualViolencePrevention, .sexualViolence, .traffickingPrevention, .disabilityDiscrimination,
    .multiculturalFamilies, .domesticAdoption, .internationalAdoption, .childCare,
    .childAbuse, .missingChildren, .youthCarers, .familyFriendly,
    .youthWelfare, .outOfSchoolYouth, .homelessness, .lonelyDeaths,
    .cancer, .dementia, .rareDiseases, .aidsPrevention,
    .oralHealth, .nutrition, .healthFoods, .childNutrition,
    .dietaryEducation, .drinkingWater, .bloodManagement, .lifeSustainingTreatment,
    .bioethics, .medicalTechnicians, .healthWorkforce, .localHospitals,
    .healthTechnology, .inVitroDiagnostics, .cosmetics, .crisisPregnancy,
    .earlyEducation, .educationOfficials, .teachersStatus, .schoolViolence,
    .schoolAccidents, .schoolMeals, .schoolLibraries, .schoolEnvironment,
    .basicEducation, .alternativeEducation, .studentSupport, .careerEducation,
    .giftedEducation, .academicResearch, .artsPromotion, .performances,
    .popularCulture, .artistWelfare, .readingCulture, .pressArbitration,
    .electronicSignature, .locationInformation, .internetAddresses, .cloudComputing,
    .informationInfrastructure, .informationSecurityIndustry, .communicationsConvergence, .virtualConvergence,
    .contentIndustry, .knowledgeInformation, .supercomputing, .strategicTechnology,
    .technologyTransfer, .industrialTechnologyProtection, .industrialInnovation, .basicResearch,
    .laboratorySafety, .startupSupport, .womenEnterprises, .disabilityEnterprises,
    .seriousAccidents, .childSafety, .childProducts, .firePrevention,
    .fireFacilities, .hazardousMaterials, .electricalSafety, .disasterRelief,
    .earthquakeDisasters, .trafficSafety, .accessibleTransport, .parking,
    .aviationSecurity, .noiseVibration, .environmentalHealth, .environmentalAssessment,
    .pollutionDamage, .circularEconomy, .wetlands, .groundwater,
    .publicEthics, .conflictOfInterest, .localInitiatives, .assemblyTestimony,
    .assemblySecretariat, .hometownDonations, .militaryDisclosure, .overseasStatus,
    .immigration, .specialInspector, .attorneys, .judicialScriveners,
    .notaries, .corruptionInvestigation, .probation, .criminalProceeds,
    .economicCrimes, .aggravatedCrimes, .violentActs, .litigationExpedition,
    .apartmentManagement, .urbanDevelopment, .unitOwnership, .privateRental,
    .stateProperty, .guarantorProtection, .fidelityGuarantee, .trusts,
    .buildingManagement, .housingBenefit, .interestLimit, .debtCollection,
    .inclusiveFinance, .productLiability, .fairAdvertising, .subcontracting,
    .largeRetail, .banking, .bankOfKorea, .creditFinance,
    .socialVouchers, .basicPension, .workersCompensation, .hiringProcedures,
    .laborInspection, .laborCommission, .socialWorkers, .domesticWorkers,
    .constructionWorkers, .industrialTransition, .childWelfare, .childAllowance,
    .childSexProtection, .childSupport, .minorGuardians, .childAbduction,
    .genderAssessment, .developmentalDisabilities, .independentLiving, .disabledChildren,
    .nursing, .infectiousDiseases, .emergencyMedicine, .integratedCare,
    .medicalDisputes, .catastrophicExpenses, .mentalHealth, .medicalAid,
    .organTransplant, .patientSafety, .educationCommission, .privateSchools,
    .privateAcademies, .specialEducation, .priorLearning, .educationDisclosure,
    .libraries, .games, .publishing, .musicIndustry,
    .informationNetworks, .software, .digitalInclusion, .dataAdministration,
    .digitalIndustry, .inventions, .unfairCompetition, .ventureBusinesses,
    .ventureInvestment, .industryDigital, .facilitySafety, .disasterInsurance,
    .natureParks, .forestProtection, .pedestrians, .trafficAccidents,
    .playgrounds, .indoorAir, .publicVenues, .animalProtection,
    .entrustedElections, .officialTraining, .publicWorkforce, .publicInterestCorporations,
    .nationalSecurityCouncil, .localAllocationTax, .assemblyBudget, .legislativeResearch,
    .centralLocalCooperation, .localEnterprises, .prosecutorDiscipline, .prosecutionService,
    .civilFilingFees, .civilCosts, .smallClaims, .securitiesClassActions,
    .enforcementOfficers, .criminalCompensation, .criminalCosts, .criminalRecords,
    .buildingAct, .publicProperty, .farmland, .housingRedevelopment,
    .developmentProjects, .propertyReports, .realEstateInvestment, .capitalRegion,
    .housingAct, .cadastralResurvey, .financialBenchmarks, .financialServicesCommission,
    .financialInnovation, .financialGovernance, .insuranceBusiness, .communityCredit,
    .creditUnions, .securitization, .externalAudit, .installmentSales,
    .insurancePremiums, .officialCouncils, .basicLivelihood, .laborParticipation,
    .laborRelationsSupport, .seniorJobs, .communityChest, .disabilityEmployment,
    .disabilityPension, .employmentServices, .marriageBrokers, .separatedFamilies,
    .interKoreanFamilies, .defectorSettlement, .northKoreanRights, .prostitutionPrevention,
    .childPoverty, .womenCareers, .childCareAct, .singleParentFamilies,
    .tuberculosis, .publicHealthCare, .publicHygiene, .universityHospitals,
    .maternalHealth, .foodDonations, .foodLabeling, .foodSanitation,
    .medicalDevices, .medicalService, .educationFacilities, .universityLibraries,
    .culturalDiversity, .artsEducation, .lawSchools, .sportsForAll,
    .artistsRights, .smallLibraries, .schoolHealth, .schoolSports,
    .designProtection, .chipLayouts, .mediaCommission, .broadcasting,
    .industrialDesign, .trademarks, .copyright, .telecomBusiness,
    .radioWaves, .communicationsWorks, .cleanAir, .publicTransport,
    .fireInvestigation, .waterSupply, .autoLiability, .disasterSafety,
    .consumerProductSafety, .sewerage, .chemicals, .environmentDisputes,
    .publicHolidays, .hearings, .intelligenceService, .presidentialTransition,
    .presidentialRecords, .presidentialSecurity, .assemblyAssistants, .assemblyArchives,
    .assemblyFuture, .economicAdvisory, .scienceAdvisory, .stateFunerals,
    .armedForces, .diplomaticAcademy, .militaryCivilService, .diplomaticMissions,
    .honors, .aerospaceAgency, .formerPresidents, .localOfficialTraining,
    .roadTraffic, .privateSecurity, .policeOfficials, .seriousCrimeOffice,
    .specialCounsel, .violentOffenses, .suspectDisclosure, .unpaidFines,
    .juvenileTreatment, .medicalTreatmentCustody, .appealsToSupremeCourt, .criminalJusticeIT,
    .videoTrials, .volunteerPatrol, .petitionPolice, .coastGuard,
    .maritimePolicing, .policeAssistance, .policeUniforms, .officialConfiscation,
    .roads, .architects, .housingSites, .rentalHousingWelfare,
    .insolventRentals, .realtyServices, .realtyBoard, .movableMortgage,
    .factoryMortgages, .standingTimber, .landUsePermits, .landscapes,
    .stationAreas, .constructionTechnology, .architectureServices, .localCommercialAreas,
    .tollRoads, .urbanRailways, .innovationCities, .ruralRoads,
    .incomeTax, .valueAddedTax, .inheritanceTax, .priceStability,
    .depositTaking, .onlineBanks, .savingsBanks, .industrialBank,
    .postalSavings, .regionalGuarantees, .housingFinance, .assetManagement,
    .investmentCorporation, .publicAccountants, .financialGroups, .financialRestructuring,
    .treasuryBonds, .localVouchers, .coveredBonds, .taxOffenses,
    .occupationalSafety, .wageGuarantee, .essentialWorkers, .pneumoconiosis,
    .dualTraining, .vocationalTraining, .skilledWorkers, .farmLabor,
    .farmersInsurance, .seafarerAccidents, .socialServices, .publicRescuers,
    .athleteWelfare, .veteransSupport, .ruralWelfare, .meritoriousPersons,
    .veteransCompensation, .independencePatriots, .warVeterans, .workforceDevelopment,
    .nationalHumanRights, .publicReporting, .youthActivities, .marriageReports,
    .overseasFamilyRegister, .absenceDeclaration, .filialPiety, .familyRites,
    .braille, .koreanSign, .disabledArtists, .consularAssistance,
    .sakhalinKoreans, .koryoin, .emigration, .democratization,
    .jejuApril, .ferryVictims, .wartimeVictims, .mineVictims,
    .pharmaceuticals, .regionalHealth, .digitalMedical, .injuryPrevention,
    .productRisk, .cordBlood, .humanTissue, .tobaccoHarms,
    .regionalDoctors, .koreanMedicine, .pharmaIndustry, .deviceIndustry,
    .crisisMedicalProducts, .mealSupport, .traumaCenter, .redCross,
    .fireHospital, .dentalHospitals, .seoulDentalHospital, .healthOffenses,
    .schoolEducation, .nationalSports, .tourismBusiness, .literature,
    .academicCredits, .characterEducation, .schoolComplexes, .isolatedSchools,
    .scienceEducation, .overseasEducation, .privateUniversityReform, .universityAccounts,
    .openUniversity, .scholarshipFoundation, .studentLoanRepayment, .comics,
    .animation, .sportsClubs, .esports, .sportsFacilities,
    .patents, .autonomousVehicles, .drones, .robots,
    .printing3D, .strategicIndustries, .midMarket, .smallBusinessPromotion,
    .smartManufacturing, .corporateLabs, .researchIndustry, .internetBroadcasting,
    .newspapers, .localBroadcasting, .newsAgencies, .electronicTrade,
    .tradePractices, .distributedEnergy, .energy, .livelihoodIndustries,
    .waterEnvironment, .wasteDisposal, .natureConservation, .naturalDisasters,
    .elevatorSafety, .fineDust, .airRegions, .ozone,
    .persistentPollutants, .chemicalsRegistration, .waterReuse, .rivers,
    .urbanFlooding, .urbanForests, .mountains, .zoos,
    .tidalFlats, .marineDebris, .waterRescue, .accidentInvestigation,
    .nationalDays, .politicalFunds, .assemblyLibrary, .seoulAdministration,
    .postalServices, .publicDiplomacy, .governmentClaims, .organizationDues,
    .peacekeeping, .donations, .interKoreanRelations, .interKoreanExchange,
    .ruralCommission, .governmentSupplies, .supplyCatalog, .economicWaters,
    .signatureConfirmation, .nonprofitGroups, .territorialSea, .overseasRegistration,
    .governmentAds, .governmentEnterpriseBudget, .specialEnvoys, .sponsoredInstitutes,
    .executiveAgencies, .accountingLiability, .localResearch, .consularNotarization,
    .defenseAccount, .militaryAgencies, .nationalSecurity, .counterterrorism,
    .militaryCrimes, .militarySecrets, .militaryPolice, .electronicMonitoring,
    .incendiaryBottles, .securitySurveillance, .sexTrade, .medicalTreatmentForOffenders,
    .firearms, .improperSolicitation, .internationalCrimes, .prisonerTransfer,
    .foreignBribery, .forensicDNA, .narcoticsTrafficking, .corruptionAssets,
    .illegalPoliticalFunds, .speculativeActs, .gamblingCommission, .privatePrisons,
    .corporateRegistration, .stowaways, .judgePay, .militaryUniforms,
    .publicAdvocates, .prisonWork, .militaryLawyers, .publicMorals,
    .greenBuildings, .cityParks, .urbanTransport, .urbanRenewal,
    .industrialSites, .bicycles, .reconstructionGains, .housingFund,
    .housingCorporation, .passengerTransport, .motorVehicles, .landInformationCorp,
    .defenseFacilities, .moonlightRail, .logisticsFacilities, .industrialComplexPermits,
    .islands, .smallStreams, .newPorts, .administrativeCity,
    .smallTowns, .sustainableTransport, .undergroundSafety, .railBusiness,
    .railConstruction, .riverLandCompensation, .portRedevelopment, .gadeokAirport,
    .gadeokAuthority, .rapidTransit, .customsBrokers, .taxCollection,
    .technologyGuarantee, .taxAgents, .creditGuarantee, .liquorTax,
    .securitiesTax, .developmentBank, .exportImportBank, .financialHoldings,
    .taxData, .taxAllocation, .ruralGuarantee, .ruralSavings,
    .securedDebentures, .cooperationFund, .independenceBonds, .badChecks,
    .shipMutual, .revenueStamps, .customsRefund, .checks,
    .billsOfExchange, .nuclearLiability, .oilDamage, .localTaxCollection,
    .stabilizationBonds, .fireInsurance, .financialInstitutions, .publicFundsRedemption,
    .smeWorkforce, .microbusinessSupport, .seafarers, .shipOfficers,
    .taxiDevelopment, .retiredEducators, .parcelDelivery, .servicePay,
    .militaryMutual, .alternativeService, .conscription, .fireOfficials,
    .dismissedCivilServants, .seniorIndustry, .policeMutual, .scientistsMutual,
    .correctionsMutual, .veteransEmployment, .militaryWelfareFund, .fireMutual,
    .localOfficialsMutual, .urbanMakers, .villageEnterprises, .forestWelfare,
    .ruralWomen, .disqualifiedBenefits, .usForcesWorkers, .professionalGroups,
    .laborEducation, .teachersMutual, .earlyEducationAccount, .may18Special,
    .march15Restoration, .sewolTruth, .may18Merit, .may18Compensation,
    .may18Inquiry, .wartimeAbduction, .irregularWarfare, .geochangRestoration,
    .prisonersOfWar, .postArmisticeAbduction, .emergencyRetrial, .nogeunri,
    .forcedMobilization, .seniorAssociation, .dokdoVolunteers, .dongEuiVictims,
    .donghakRestoration, .democracyMemorial, .bumaRestoration, .socialDisasters,
    .samcheong, .westSeaIslands, .sewolHull, .excludedTeachers,
    .yeosuSuncheon, .unVeterans, .shrinkingAreas, .collaborationInquiry,
    .quarantine, .publicRestrooms, .controlledSubstances, .funeralServices,
    .healthExams, .medicalCluster, .publicHealthScholarship, .asbestosRelief,
    .humidifierRelief, .dogMeatPhaseout, .agentOrange, .publicVeterinarians,
    .nursingAcademy, .medicalGraduateSchool, .originLabelling, .tobacco,
    .animalHealthInstitutes, .publicHealthInstitutes, .aquaticAnimalHealth, .veterinarians,
    .cadaverDonation, .foodDrugSafety, .laboratoryAnimals, .naturalMedicines,
    .regenerativeMedicine, .livestockHygiene, .globalHealth, .healthTraining,
    .healthIndustry, .veteransCare, .localEducationAutonomy, .educationGrants,
    .kaist, .educationBroadcast, .fineArts, .privateSchoolFoundation,
    .economicEducation, .policeUniversity, .publicDesign, .crafts,
    .tourismFund, .incheonUniversity, .culturalExchange, .artsAcademy,
    .sciencesAcademy, .urbanCampus, .independenceHall, .historyFoundation,
    .buriedHeritage, .intangibleHeritage, .baduk, .inventionEducation,
    .legalEducation, .campusIndustry, .sportsIndustry, .periodicals,
    .localCulture, .taekwondo, .unificationEducation, .strategicLanguages,
    .utilityModels, .engineers, .smeInnovation, .smeTechnology,
    .industrialStandards, .weatherIndustry, .foreignTrade, .tradeInsurance,
    .measurement, .electricity, .corporateRestructuring, .foreignInvestment,
    .franchisePromotion, .managementConsultants, .spatialIndustry, .photonics,
    .scienceTalent, .researchEvaluation, .defenseTechnology, .defenseChips,
    .greenBio, .climateTechnology, .farmInformation, .brainResearch,
    .tradeAgency, .tradeInfrastructure, .defenseProcurement, .patentAttorneys,
    .rootIndustry, .industrialDevelopment, .forestDisasters, .waterLeisure,
    .railwaySafety, .nuclearSafety, .environmentCorporation, .coastalAccidents,
    .lightPollution, .odorControl, .livestockWaste, .constructionWaste,
    .highLevelWaste, .airportNoise, .mineSafety, .infrastructureSafety,
    .weatherObservation, .antarctic, .greenPurchasing, .timber,
    .uninhabitedIslands, .radioactiveWaste, .erosionControl, .forestResources,
    .biodiversity, .vesselTraffic, .shipSafety, .smallPublicFacilities,
    .fireInstallation, .fireEquipment, .oilPipelines, .disasterIndustry,
    .ulsanExpo, .sharedDictionary, .cycleRacing, .foreignSchools,
    .ancientCapitals, .higherEducationAccount, .scienceMuseums, .gist,
    .educationZones, .heritageFund, .heritageRepair, .heritageImpact,
    .seoulUniversity, .aviationMuseum, .marineScienceCenter, .maritimeMuseums,
    .traditionalMusic, .internationalSports, .internationalCulture, .modernHeritage,
    .dgist, .facultyRemedy, .independentDegrees, .lighthouses,
    .artsPatronage, .nationalTrust, .culturalHeritage, .broadcastFoundation,
    .koreanHistory, .calligraphy, .confucianHeritage, .worldHeritage,
    .scouts, .sillaCapital, .ssireum, .cultureHub,
    .yeosuExpo, .historicRegions, .films, .unist,
    .unesco, .elearning, .humanities, .printing,
    .naturalHeritage, .exhibitions, .martialArts, .traditionalCulture,
    .temples, .localUniversities, .localCulturalCenters, .localNewspapers,
    .wellnessTourism, .closedSchools, .pungnap, .schoolFacilities,
    .schoolSites, .classicsInstitute, .spaceYouth, .tourismOrganization,
    .educationInformation, .universityCouncil, .energyUniversity, .collegeCouncil,
    .heritageUniversity, .youthFederation, .koreanStudies, .seaScouts,
    .museumComplex, .confucianProperty, .corporalPromotion, .warRemains,
    .warDecorations, .airForceSchool, .veteransGroups, .nationalCemeteries,
    .defenseReform, .defenseScience, .defenseUniversity, .defenseInformation,
    .defenseScienceAcademy, .airbaseRelocation, .militaryMedicine, .militaryBases,
    .militaryCourts, .militarySupplies, .militaryCorrections, .militaryGoodsCrimes,
    .militaryNoise, .militaryTelecom, .aircraftCertification, .militaryAircraft,
    .serviceCompensation, .militaryPersonnel, .militaryPension, .sofaCivil,
    .sofaCriminal, .sofaProperty, .sofaCustoms, .veteransAssociation,
    .civilMilitaryTechnology, .defenseWaters, .defenseIndustry, .defenseTechnologyProtection,
    .veteransFund, .emergencyPreparedness, .militaryAcademies, .reserves,
    .thirdArmyAcademy, .repatriation, .posthumousPromotion, .warMemorial,
    .secondYeonpyeong, .usFacilities, .conventionalWeapons, .demining,
    .requisition, .requisitionProperty, .cheonan, .integratedDefense,
    .specialMissionCompensation, .specialMissionMerit, .defenseInstitute, .livestockTraceability,
    .animalInfections, .reclaimedFarms, .insectIndustry, .farmSupplies,
    .ornamentalFish, .agricultureMuseum, .nationalForests, .ruralReturn,
    .sericulture, .laver, .kimchi, .dairy,
    .angling, .cageAquaculture, .inlandFishery, .agriFoodFunds,
    .agriFoodScience, .farmDistribution, .farmQuality, .farmCheckoff,
    .pesticides, .farmBusinesses, .farmerDebt, .ruralLife,
    .farmDisasters, .farmInsurance, .ruralElectricity, .ruralHousing,
    .ruralDevelopment, .directPayments, .farmMachinery, .agriculturalBioresources,
    .farmInfrastructure, .offFarmIncome, .farmCooperatives, .farmRestructuring,
    .ruralServices, .ruralSpace, .ruralConvergence, .ruralExtension,
    .urbanFarming, .ruralExchange, .horses, .borderForests,
    .wheat, .seaDikes, .fertilizers, .feed,
    .forestEducation, .forestTechnology, .forestRecreation, .forestCooperatives,
    .forestRestructuring, .mountainLand, .salt, .pineWilt,
    .arboreta, .fisheriesResearch, .seafoodDistribution, .fishByproducts,
    .fishFood, .fisheriesPayments, .fisheriesAct, .fishCooperatives,
    .fishRestructuring, .fishResources, .fishSeeds, .smartFarming,
    .plantQuarantine, .plantVarieties, .foodIndustry, .riceProcessing,
    .grain, .apiculture, .aquaculture, .fishingSafety,
    .fishingProtection, .fishingGrounds, .fishingVillages, .villageSpecialization,
    .coastalFishery, .saltCooperative, .tobaccoCooperatives, .agrivoltaics,
    .restaurants, .distantWater, .ginseng, .forestryPromotion,
    .forestPayments, .tradeAdjustment, .voluntaryFisheries, .bullfighting,
    .traditionalLiquor, .seeds, .regionalFarmProjects, .localFood,
    .specialtyCrops, .tea, .forestGuards, .grassland,
    .livestockIntegration, .livestock, .livestockCheckoff, .healingFarms,
    .organicFarming, .beefTransition, .foodTech, .fourH,
    .agricultureCollege, .agriTrade, .ruralCorporation, .racingAuthority,
    .jindoDogs, .koreanFood, .overseasFarming, .floriculture,
    .nextFarmers, .judicialQuota, .courtDistricts, .prosecutorPay,
    .prosecutorQuota, .airForceInquiry, .terrorFinancing, .kimInquiry,
    .insurrectionProcedure, .commentInquiry, .confiscatedGoods, .choiInquiry,
    .temporaryFines, .victimFund, .judgeDiscipline, .courtDisasters,
    .nonprofitOfficers, .judicialPolice, .commercialEnactment, .maritimeCrimes,
    .marineInquiry, .accidentalFire, .foreignCounsel, .foreignSignatures,
    .spaceDamages, .insurrectionInquiry, .investigationInquiry, .combinedInquiry,
    .courtStampExceptions, .governmentCounsel, .ballotInquiry, .arbitrationIndustry,
    .insolvency, .lawInstitute, .constitutionalCrimes, .corrections,
    .gangwon, .gunwi, .freeEconomicZones, .gwangjuAirbase,
    .regulationZones, .enterpriseCities, .industrialRevival, .convergenceZones,
    .provincialRelocation, .dokdo, .coastalDevelopment, .busanMaritime,
    .saemangeum, .coalTransition, .sejong, .remoteIslands,
    .ulsan, .michuhol, .seoguName, .incheonDistricts,
    .jeonnamGwangju, .jeonbuk, .borderRegions, .jeju,
    .pyeongtaek, .centralInland, .decentralization, .regionalDevelopment,
    .regionalIndustryCrisis, .cheongju, .peaceZones, .forestCarbonAid,
    .wildfireRelief, .highPressureGas, .publicWasteFacilities, .mineRemediation,
    .parkService, .ecologyInstitute, .geumRiver, .steepSlopes,
    .meteorology, .climateObservation, .nakdongRiver, .climateFund,
    .greenClusters, .damConservation, .dams, .islandEcosystems,
    .waterIndustry, .waterCycle, .shootingSafety, .biologicalInstitutes,
    .naturalRadiation, .biocides, .asbestosSafety, .fireIndustry,
    .landfillCorporation, .waterResources, .liquefiedGas, .wildlife,
    .yeongsanRiver, .emissionsTrading, .hotSprings, .nuclearProtection,
    .nuclearDisclosure, .biogas, .modifiedOrganisms, .geneticResources,
    .carbonCapture, .recycling, .disasterResources, .disasterCommunications,
    .businessContinuity, .disasterZones, .reservoirSafety, .electronicRecycling,
    .wasteHostRegion, .seismicMonitoring, .highRise, .carbonSinks,
    .soil, .wasteShipments, .wasteFacilities, .pohang,
    .hanRiver, .waterCorporation, .nuclearInstitute, .environmentalTechnologyAgency,
    .weaponsControl, .environmentCosts, .environmentalEducation, .environmentalIndustry,
    .environmentalCrimes, .environmentalTesting, .pollutionFacilities, .greenIndustry,
    .greenbelts, .aggregates, .spatialSurvey, .publicHousing,
    .landBank, .abandonedBuildings, .publicRegistration, .mobilizedLand,
    .escheat, .landPlanning, .vestedProperty, .mechanicalSystems,
    .plannedCityRenewal, .urbanIndustry, .urbanRegeneration, .urbanComplexes,
    .vacantHomes, .recoveredLand, .smartCities, .yongsanPark,
    .reliefAssets, .landscaping, .livestockRegistration, .waterfronts,
    .collaborationAssets, .landRegulation, .certainBuildings, .hanok,
    .overseasConstruction, .exciseTax, .publicFundManagement, .publicLoans,
    .customs, .educationTax, .transportTax, .transportAccount,
    .treasury, .statePropertyExceptions, .internationalTax, .ruralAccount,
    .ruralTax, .registryAccount, .futureFund, .corporateTax,
    .lottery, .fireAccount, .energyAccount, .budgetExceptions,
    .postalInsuranceAccount, .stampTax, .importSurcharge, .tradeTariffs,
    .governmentDeposits, .taxOffenseProcedure, .taxIncentives, .realEstateTax,
    .liquorLicenses, .taipeiTax, .securitiesTaxPayment, .localTaxAct,
    .localTaxIncentives, .localFunds, .localAdministrativeCharges, .fiscalInformation,
    .localFinanceMutual, .kaesong, .publicElections, .intelligenceStaff,
    .referendum, .interKoreanFund, .nationalFlag, .retiredPolice,
    .retiredCorrections, .retiredFirefighters, .formerLawmakers, .peaceCouncil,
    .rightLiving, .specialPostOffices, .saemaul, .electionBodies,
    .calendarEra, .diplomats, .postalManagement, .postalAgencies,
    .nuclearCommission, .auxiliaryPolice, .auxiliaryFirefighters, .volunteerFirefighters,
    .northernProvinces, .missionRevenue, .missionProperty, .localInvestedBodies,
    .localStaffQuota, .localOfficers, .standardTime, .africaFoundation,
    .koreaFoundation, .koica, .freedomFederation, .localAdministrationInstitute,
    .overseasRelief, .railCrossings, .constructionMachinery, .publicWaters,
    .airportFacilities, .railAuthority, .integratedTransport, .marineBioresources,
    .internationalShips, .aviationCarbon, .piracy, .maritimeSecurity,
    .transportResearch, .tramways, .daeguAirport, .metroTransport,
    .pilotage, .urbanAirMobility, .marinas, .mobility,
    .logistics, .foreignFishing, .arcticRoute, .emergencyShipping,
    .privateRoads, .shipManagement, .shipRegistration, .ships,
    .shipownerLimitation, .portEntry, .shipInvestment, .ballastWater,
    .leisureCraft, .underwaterRecreation, .fishingVessels, .coastline,
    .excursionBoats, .incheonAirport, .autonomousShips, .smartNavigation,
    .railLogistics, .undergroundRail, .cruise, .airportsCorporation,
    .transportAuthority, .expresswayCorporation, .roadAuthority, .railCorporation,
    .oceanInstitute, .maritimeAuthority, .maritimeTraining, .oceanBusiness,
    .shippingAssociation, .aviationBusiness, .aviationInstitute, .aviationSafety,
    .navigationAids, .portAuthorities, .portTechnology, .ports,
    .portSafety, .portTransport, .portLabor, .portAir,
    .maritimeTraffic, .offshoreWind, .beaches, .coastGuardEquipment,
    .marineSpace, .marineResearch, .oceanEducation, .marineTourism,
    .marineAccidents, .marineClusters, .marineEcosystems, .marineTechnology,
    .marineLifeResources, .deepWater, .marineImpact, .marineRescue,
    .hydrography, .marineHealing, .marineConservation, .marineEnvironment,
    .shipping, .seabedMining, .hebeiSpirit, .trucking,
    .greenShips, .greenCars, .prisonGuardCompensation, .insuranceNotification,
    .officialCompensation, .officialPension, .cooperationPersonnel, .laborDay,
    .retirementPlanning, .privateSchoolPension, .socialBenefits, .assistiveDevices,
    .accessibility, .disabilityPurchasing, .germanWorkers, .safetyAgency,
    .privatization, .scienceInstitutes, .distinguishedScientists, .mining,
    .powerGrid, .researchInnovation, .resourceSecurity, .scienceBelt,
    .conventions, .polarActivities, .businessRevitalization, .businessDeregulation,
    .nanotechnology, .businessCooperation, .coalCorporation, .accelerators,
    .urbanGas, .autoComponents, .semiconductors, .plantNeighbors,
    .radiationUse, .broadcastAds, .nondestructiveTesting, .technologyParks,
    .researchAssociations, .industrialConvergence, .industrialPropertyData, .industrialClusters,
    .chambers, .biotechnology, .researchBioresources, .petroleum,
    .petrochemicals, .stoneIndustry, .coalIndustry, .worldTrade,
    .industrialMaterials, .modularReactors, .transmissionNeighbors, .hydrogen,
    .elevatorIndustry, .quantum, .energyClusters, .energyEfficiency,
    .engineeringIndustry, .womenScientists, .researchZones, .outdoorAds,
    .spaceDevelopment, .nuclearPromotion, .nuclearOperators, .retail,
    .freeTradeZones, .renewableEnergy, .conformity, .electricalMutual,
    .electricalWork, .powerTechnology, .powerDevelopment, .traditionalMarkets,
    .smeConversion, .smePurchasing, .smeCooperatives, .smartGrid,
    .regionalSmes, .districtEnergy, .astronomy, .steel,
    .advancedTalent, .carbonMaterials, .tradeTreaties, .tradeResponse,
    .researchInstitutions, .gasCorporation, .miningAgency, .oilCorporation,
    .researchFoundation, .powerCorporation, .syntheticBiology, .aerospaceIndustry,
    .overseasResources, .returningCompanies, .fusion, .jointResearch,
    .publicFunds, .capitalFlight, .financialHubs, .restructuringFunds,
    .strategicInvestment, .privateInfrastructure, .postalGiro, .postalMoneyOrders,
    .nuclearIndemnity, .capitalMarkets, .assetRevaluation, .electronicNotes,
    .electronicSecurities, .mint, .nationalMedicalCenter, .ruralMedicine,
    .pathogenResources, .seoulUniversityHospital, .importedFood, .foodTesting,
    .cardiovascular, .hygieneProducts, .foreignPatients, .suicidePrevention,
    .disabilityHealth, .medicalResidents, .covidVaccination, .foodCertification,
    .atomicBombSurvivors, .hansenVictims]

def Code.title : Code → String
  | .constitution => "대한민국헌법"
  | .civil => "민법"
  | .criminal => "형법"
  | .commercial => "상법"
  | .civilProcedure => "민사소송법"
  | .criminalProcedure => "형사소송법"
  | .administrative => "행정기본법"
  | .october27 => "10ㆍ27법난 피해자의 명예회복 등에 관한 법률"
  | .itaewon => "10ㆍ29이태원참사 피해자 권리보장과 진상규명 및 재발방지를 위한 특별법"
  | .report112 => "112신고의 운영 및 처리에 관한 법률"
  | .rescue119 => "119구조ㆍ구급에 관한 법률"
  | .emergency119 => "119긴급신고의 관리 및 운영에 관한 법률"
  | .flightDecember29 => "12ㆍ29여객기참사 피해구제 및 지원 등을 위한 특별법"
  | .veterans1959 => "1959년 12월 31일 이전에 퇴직한 군인의 퇴직급여금지급에 관한 특별법"
  | .dismissal1980 => "1980년해직공무원의보상등에관한특별조치법"
  | .soloEnterprise => "1인 창조기업 육성에 관한 법률"
  | .pyeongChang2018 => "2018 평창 동계올림픽대회 및 동계패럴림픽대회 지원 등에 관한 특별법"
  | .administrativeProcedure => "행정절차법"
  | .administrativeAppeals => "행정심판법"
  | .administrativeLitigation => "행정소송법"
  | .administrativeInvestigation => "행정조사기본법"
  | .publicOrder => "질서위반행위규제법"
  | .civilExecution => "민사집행법"
  | .nonContentious => "비송사건절차법"
  | .courtOrganization => "법원조직법"
  | .nationalTaxes => "국세기본법"
  | .localTaxes => "지방세기본법"
  | .nationality => "국적법"
  | .constitutionalCourt => "헌법재판소법"
  | .nationalAssembly => "국회법"
  | .governmentOrganization => "정부조직법"
  | .localAutonomy => "지방자치법"
  | .nationalOfficials => "국가공무원법"
  | .localOfficials => "지방공무원법"
  | .petition => "청원법"
  | .informationDisclosure => "공공기관의 정보공개에 관한 법률"
  | .personalInformation => "개인정보 보호법"
  | .promulgation => "법령 등 공포에 관한 법률"
  | .genderEquality => "양성평등기본법"
  | .administrativeRegulation => "행정규제기본법"
  | .civilPetitions => "민원 처리에 관한 법률"
  | .electronicGovernment => "전자정부법"
  | .publicRecords => "공공기록물 관리에 관한 법률"
  | .publicData => "공공데이터의 제공 및 이용 활성화에 관한 법률"
  | .governmentEvaluation => "정부업무평가 기본법"
  | .statistics => "통계법"
  | .stateCompensation => "국가배상법"
  | .legalAid => "법률구조법"
  | .civilConciliation => "민사조정법"
  | .arbitration => "중재법"
  | .familyLitigation => "가사소송법"
  | .privateInternational => "국제사법"
  | .familyRegistration => "가족관계의 등록 등에 관한 법률"
  | .realEstateRegistration => "부동산등기법"
  | .commercialRegistration => "상업등기법"
  | .courtDeposit => "공탁법"
  | .residentRegistration => "주민등록법"
  | .nationalFinance => "국가재정법"
  | .localFinance => "지방재정법"
  | .nationalAccounting => "국가회계법"
  | .localAccounting => "지방회계법"
  | .nationalContracts => "국가를 당사자로 하는 계약에 관한 법률"
  | .localContracts => "지방자치단체를 당사자로 하는 계약에 관한 법률"
  | .laborStandards => "근로기준법"
  | .employmentPolicy => "고용정책 기본법"
  | .laborRelations => "노동조합 및 노동관계조정법"
  | .minimumWage => "최저임금법"
  | .socialSecurity => "사회보장기본법"
  | .socialWelfare => "사회복지사업법"
  | .healthcare => "보건의료기본법"
  | .healthInsurance => "국민건강보험법"
  | .education => "교육기본법"
  | .healthyFamily => "건강가정기본법"
  | .higherEducation => "고등교육법"
  | .lifelongEducation => "평생교육법"
  | .culture => "문화기본법"
  | .koreanLanguage => "국어기본법"
  | .consumers => "소비자기본법"
  | .smallEnterprises => "중소기업기본법"
  | .cooperatives => "협동조합 기본법"
  | .scienceTechnology => "과학기술기본법"
  | .intelligentInformatization => "지능정보화 기본법"
  | .electronicDocuments => "전자문서 및 전자거래 기본법"
  | .nationalTerritory => "국토기본법"
  | .waterManagement => "물관리기본법"
  | .internationalDevelopment => "국제개발협력기본법"
  | .architecture => "건축기본법"
  | .healthScreening => "건강검진기본법"
  | .supplyChains => "경제안보를 위한 공급망 안정화 지원 기본법"
  | .policeWelfare => "경찰공무원 보건안전 및 복지 기본법"
  | .tourism => "관광기본법"
  | .spatialData => "국가공간정보 기본법"
  | .veteransPolicy => "국가보훈 기본법"
  | .heritage => "국가유산기본법"
  | .standards => "국가표준기본법"
  | .safetyEducation => "국민 안전교육 진흥 기본법"
  | .leisure => "국민여가활성화기본법"
  | .militaryMeals => "군급식기본법"
  | .militaryWelfare => "군인복지기본법"
  | .militaryService => "군인의 지위 및 복무에 관한 기본법"
  | .workerWelfare => "근로복지기본법"
  | .remoteEducation => "디지털 기반의 원격교육 활성화 기본법"
  | .culturalIndustry => "문화산업진흥 기본법"
  | .civilDefense => "민방위기본법"
  | .communications => "방송통신발전 기본법"
  | .charges => "부담금관리 기본법"
  | .forestry => "산림기본법"
  | .lifeSafety => "생명안전기본법"
  | .firefighterWelfare => "소방공무원 보건안전 및 복지 기본법"
  | .fisheries => "수산업ㆍ어촌 발전 기본법"
  | .sports => "스포츠기본법"
  | .foodSafety => "식품안전기본법"
  | .violencePrevention => "여성폭력방지기본법"
  | .film => "영상진흥기본법"
  | .population => "인구전략기본법"
  | .humanResources => "인적자원개발 기본법"
  | .qualifications => "자격기본법"
  | .volunteering => "자원봉사활동 기본법"
  | .overseasKoreans => "재외동포기본법"
  | .foreignResidents => "재한외국인 처우 기본법"
  | .electricityIndustry => "전기산업발전기본법"
  | .telecommunications => "전기통신기본법"
  | .productSafety => "제품안전기본법"
  | .housing => "주거기본법"
  | .infrastructure => "지속가능한 기반시설 관리 기본법"
  | .intellectualProperty => "지식재산 기본법"
  | .truthCommission => "진실ㆍ화해를 위한 과거사정리 기본법"
  | .railways => "철도산업발전기본법"
  | .youngAdults => "청년기본법"
  | .koreanWave => "한류산업진흥 기본법"
  | .maritimeSafety => "해사안전기본법"
  | .oceanPolicy => "해양수산발전 기본법"
  | .museums => "박물관 및 미술관 진흥법"
  | .disability => "장애인복지법"
  | .olderPersons => "노인복지법"
  | .publicHealth => "국민건강증진법"
  | .youthProtection => "청소년 보호법"
  | .environmentalPolicy => "환경정책기본법"
  | .fireServices => "소방기본법"
  | .constructionIndustry => "건설산업기본법"
  | .sustainableDevelopment => "지속가능발전 기본법"
  | .youth => "청소년 기본법"
  | .agriculture => "농업ㆍ농촌 및 식품산업 기본법"
  | .carbonNeutrality => "기후위기 대응을 위한 탄소중립ㆍ녹색성장 기본법"
  | .microEnterprises => "소상공인기본법"
  | .artificialIntelligence => "인공지능 발전과 신뢰 기반 조성 등에 관한 기본법"
  | .dataIndustry => "데이터 산업진흥 및 이용촉진에 관한 기본법"
  | .boardOfAudit => "감사원법"
  | .publicAudit => "공공감사에 관한 법률"
  | .publicInstitutions => "공공기관의 운영에 관한 법률"
  | .publicFundsRecovery => "공공재정 부정청구 금지 및 부정이익 환수 등에 관한 법률"
  | .parliamentaryInspection => "국정감사 및 조사에 관한 법률"
  | .electionCommission => "선거관리위원회법"
  | .politicalParties => "정당법"
  | .localReferendum => "주민투표법"
  | .residentRecall => "주민소환에 관한 법률"
  | .antiCorruption => "부패방지 및 국민권익위원회의 설치와 운영에 관한 법률"
  | .subsidies => "보조금 관리에 관한 법률"
  | .localSubsidies => "지방자치단체 보조금 관리에 관한 법률"
  | .procurement => "조달사업에 관한 법률"
  | .electronicProcurement => "전자조달의 이용 및 촉진에 관한 법률"
  | .administrativeExecution => "행정대집행법"
  | .administrativeAgents => "행정사법"
  | .governmentCommittees => "행정기관 소속 위원회의 설치ㆍ운영에 관한 법률"
  | .legalInformation => "법령정보의 관리 및 제공에 관한 법률"
  | .passports => "여권법"
  | .refugees => "난민법"
  | .policeDuties => "경찰관 직무집행법"
  | .policeOrganization => "국가경찰과 자치경찰의 조직 및 운영에 관한 법률"
  | .minorOffenses => "경범죄 처벌법"
  | .martialLaw => "계엄법"
  | .assembly => "집회 및 시위에 관한 법률"
  | .communicationsPrivacy => "통신비밀보호법"
  | .habeasCorpus => "인신보호법"
  | .juryTrial => "국민의 형사재판 참여에 관한 법률"
  | .summaryTrials => "즉결심판에 관한 절차법"
  | .juveniles => "소년법"
  | .crimeVictims => "범죄피해자 보호법"
  | .crimeReporters => "특정범죄신고자 등 보호법"
  | .pardons => "사면법"
  | .extradition => "범죄인 인도법"
  | .criminalAssistance => "국제형사사법 공조법"
  | .civilAssistance => "국제민사사법공조법"
  | .stateLitigation => "국가를 당사자로 하는 소송에 관한 법률"
  | .electronicCivilProcedure => "민사소송 등에서의 전자문서 이용 등에 관한 법률"
  | .electronicCriminalProcedure => "형사사법절차에서의 전자문서 이용 등에 관한 법률"
  | .barExam => "변호사시험법"
  | .housingLease => "주택임대차보호법"
  | .commercialLease => "상가건물 임대차보호법"
  | .rentalFraud => "전세사기피해자 지원 및 주거안정에 관한 특별법"
  | .housingSupport => "장애인ㆍ고령자 등 주거약자 지원에 관한 법률"
  | .realtors => "공인중개사법"
  | .appraisal => "감정평가 및 감정평가사에 관한 법률"
  | .realEstatePrices => "부동산 가격공시에 관한 법률"
  | .realEstateNames => "부동산 실권리자명의 등기에 관한 법률"
  | .specialRegistration => "부동산등기 특별조치법"
  | .realEstateDevelopment => "부동산개발업의 관리 및 육성에 관한 법률"
  | .buildingSales => "건축물의 분양에 관한 법률"
  | .developmentGains => "개발이익 환수에 관한 법률"
  | .landCompensation => "공익사업을 위한 토지 등의 취득 및 보상에 관한 법률"
  | .provisionalRegistration => "가등기담보 등에 관한 법률"
  | .movableCollateral => "동산ㆍ채권 등의 담보에 관한 법률"
  | .guardianshipRegistry => "후견등기에 관한 법률"
  | .lostProperty => "유실물법"
  | .roadAddresses => "도로명주소법"
  | .sealCertificates => "인감증명법"
  | .charitableTrusts => "공익신탁법"
  | .financialConsumers => "금융소비자 보호에 관한 법률"
  | .financialNames => "금융실명거래 및 비밀보장에 관한 법률"
  | .depositProtection => "예금자보호법"
  | .electronicFinance => "전자금융거래법"
  | .virtualAssets => "가상자산 이용자 보호 등에 관한 법률"
  | .onlineInvestment => "온라인투자연계금융업 및 이용자 보호에 관한 법률"
  | .voicePhishing => "전기통신금융사기 피해 방지 및 피해자산 환급에 관한 특별법"
  | .creditInformation => "신용정보의 이용 및 보호에 관한 법률"
  | .personalDebtors => "개인금융채권의 관리 및 개인금융채무자의 보호에 관한 법률"
  | .lending => "대부업 등의 등록 및 금융이용자 보호에 관한 법률"
  | .insuranceFraud => "보험사기방지 특별법"
  | .financialTransactions => "특정 금융거래정보의 보고 및 이용 등에 관한 법률"
  | .standardTerms => "약관의 규제에 관한 법률"
  | .electronicCommerce => "전자상거래 등에서의 소비자보호에 관한 법률"
  | .doorToDoorSales => "방문판매 등에 관한 법률"
  | .fairTrade => "독점규제 및 공정거래에 관한 법률"
  | .franchiseTransactions => "가맹사업거래의 공정화에 관한 법률"
  | .agencyTransactions => "대리점거래의 공정화에 관한 법률"
  | .consumerCooperatives => "소비자생활협동조합법"
  | .foreignExchange => "외국환거래법"
  | .employmentInsurance => "고용보험법"
  | .nationalPension => "국민연금법"
  | .pensionLinkage => "국민연금과 직역연금의 연계에 관한 법률"
  | .retirementBenefits => "근로자퇴직급여 보장법"
  | .fixedTermWork => "기간제 및 단시간근로자 보호 등에 관한 법률"
  | .dispatchedWorkers => "파견근로자 보호 등에 관한 법률"
  | .foreignWorkers => "외국인근로자의 고용 등에 관한 법률"
  | .equalEmployment => "남녀고용평등과 일ㆍ가정 양립 지원에 관한 법률"
  | .ageDiscrimination => "고용상 연령차별금지 및 고령자고용촉진에 관한 법률"
  | .youthEmployment => "청년고용촉진 특별법"
  | .jobSeekers => "구직자 취업촉진 및 생활안정지원에 관한 법률"
  | .vocationalSkills => "국민 평생 직업능력 개발법"
  | .technicalQualifications => "국가기술자격법"
  | .laborAttorneys => "공인노무사법"
  | .officialsUnions => "공무원의 노동조합 설립 및 운영 등에 관한 법률"
  | .teachersUnions => "교원의 노동조합 설립 및 운영 등에 관한 법률"
  | .laborCouncil => "경제사회노동위원회법"
  | .socialEnterprises => "사회적기업 육성법"
  | .emergencyWelfare => "긴급복지지원법"
  | .longTermCare => "노인장기요양보험법"
  | .domesticViolencePrevention => "가정폭력방지 및 피해자보호 등에 관한 법률"
  | .domesticViolence => "가정폭력범죄의 처벌 등에 관한 특례법"
  | .stalkingPrevention => "스토킹방지 및 피해자보호 등에 관한 법률"
  | .stalking => "스토킹범죄의 처벌 등에 관한 법률"
  | .sexualViolencePrevention => "성폭력방지 및 피해자보호 등에 관한 법률"
  | .sexualViolence => "성폭력범죄의 처벌 등에 관한 특례법"
  | .traffickingPrevention => "인신매매등방지 및 피해자보호 등에 관한 법률"
  | .disabilityDiscrimination => "장애인차별금지 및 권리구제 등에 관한 법률"
  | .multiculturalFamilies => "다문화가족지원법"
  | .domesticAdoption => "국내입양에 관한 특별법"
  | .internationalAdoption => "국제입양에 관한 법률"
  | .childCare => "아이돌봄 지원법"
  | .childAbuse => "아동학대범죄의 처벌 등에 관한 특례법"
  | .missingChildren => "실종아동등의 보호 및 지원에 관한 법률"
  | .youthCarers => "가족돌봄 등 위기아동ㆍ청년 지원에 관한 법률"
  | .familyFriendly => "가족친화 사회환경의 조성 촉진에 관한 법률"
  | .youthWelfare => "청소년복지 지원법"
  | .outOfSchoolYouth => "학교 밖 청소년 지원에 관한 법률"
  | .homelessness => "노숙인 등의 복지 및 자립지원에 관한 법률"
  | .lonelyDeaths => "고독사 예방 및 관리에 관한 법률"
  | .cancer => "암관리법"
  | .dementia => "치매관리법"
  | .rareDiseases => "희귀질환관리법"
  | .aidsPrevention => "후천성면역결핍증 예방법"
  | .oralHealth => "구강보건법"
  | .nutrition => "국민영양관리법"
  | .healthFoods => "건강기능식품에 관한 법률"
  | .childNutrition => "어린이 식생활안전관리 특별법"
  | .dietaryEducation => "식생활교육지원법"
  | .drinkingWater => "먹는물관리법"
  | .bloodManagement => "혈액관리법"
  | .lifeSustainingTreatment => "호스피스ㆍ완화의료 및 임종과정에 있는 환자의 연명의료결정에 관한 법률"
  | .bioethics => "생명윤리 및 안전에 관한 법률"
  | .medicalTechnicians => "의료기사 등에 관한 법률"
  | .healthWorkforce => "보건의료인력지원법"
  | .localHospitals => "지방의료원의 설립 및 운영에 관한 법률"
  | .healthTechnology => "보건의료기술 진흥법"
  | .inVitroDiagnostics => "체외진단의료기기법"
  | .cosmetics => "화장품법"
  | .crisisPregnancy => "위기 임신 및 보호출산 지원과 아동 보호에 관한 특별법"
  | .earlyEducation => "유아교육법"
  | .educationOfficials => "교육공무원법"
  | .teachersStatus => "교원의 지위 향상 및 교육활동 보호를 위한 특별법"
  | .schoolViolence => "학교폭력예방 및 대책에 관한 법률"
  | .schoolAccidents => "학교안전사고 예방 및 보상에 관한 법률"
  | .schoolMeals => "학교급식법"
  | .schoolLibraries => "학교도서관진흥법"
  | .schoolEnvironment => "교육환경 보호에 관한 법률"
  | .basicEducation => "기초학력 보장법"
  | .alternativeEducation => "대안교육기관에 관한 법률"
  | .studentSupport => "학생맞춤통합지원법"
  | .careerEducation => "진로교육법"
  | .giftedEducation => "영재교육 진흥법"
  | .academicResearch => "학술진흥법"
  | .artsPromotion => "문화예술진흥법"
  | .performances => "공연법"
  | .popularCulture => "대중문화예술산업발전법"
  | .artistWelfare => "예술인 복지법"
  | .readingCulture => "독서문화진흥법"
  | .pressArbitration => "언론중재 및 피해구제 등에 관한 법률"
  | .electronicSignature => "전자서명법"
  | .locationInformation => "위치정보의 보호 및 이용 등에 관한 법률"
  | .internetAddresses => "인터넷주소자원에 관한 법률"
  | .cloudComputing => "클라우드컴퓨팅 발전 및 이용자 보호에 관한 법률"
  | .informationInfrastructure => "정보통신기반 보호법"
  | .informationSecurityIndustry => "정보보호산업의 진흥에 관한 법률"
  | .communicationsConvergence => "정보통신 진흥 및 융합 활성화 등에 관한 특별법"
  | .virtualConvergence => "가상융합산업 진흥법"
  | .contentIndustry => "콘텐츠산업 진흥법"
  | .knowledgeInformation => "국가지식정보 연계 및 활용 촉진에 관한 법률"
  | .supercomputing => "국가초고성능컴퓨터 활용 및 육성에 관한 법률"
  | .strategicTechnology => "국가전략기술 육성에 관한 특별법"
  | .technologyTransfer => "기술의 이전 및 사업화 촉진에 관한 법률"
  | .industrialTechnologyProtection => "산업기술의 유출방지 및 보호에 관한 법률"
  | .industrialInnovation => "산업기술혁신 촉진법"
  | .basicResearch => "기초연구진흥 및 기술개발지원에 관한 법률"
  | .laboratorySafety => "연구실 안전환경 조성에 관한 법률"
  | .startupSupport => "중소기업창업 지원법"
  | .womenEnterprises => "여성기업지원에 관한 법률"
  | .disabilityEnterprises => "장애인기업활동 촉진법"
  | .seriousAccidents => "중대재해 처벌 등에 관한 법률"
  | .childSafety => "어린이안전관리에 관한 법률"
  | .childProducts => "어린이제품 안전 특별법"
  | .firePrevention => "화재의 예방 및 안전관리에 관한 법률"
  | .fireFacilities => "소방시설 설치 및 관리에 관한 법률"
  | .hazardousMaterials => "위험물안전관리법"
  | .electricalSafety => "전기안전관리법"
  | .disasterRelief => "재해구호법"
  | .earthquakeDisasters => "지진ㆍ화산재해대책법"
  | .trafficSafety => "교통안전법"
  | .accessibleTransport => "교통약자의 이동편의 증진법"
  | .parking => "주차장법"
  | .aviationSecurity => "항공보안법"
  | .noiseVibration => "소음ㆍ진동관리법"
  | .environmentalHealth => "환경보건법"
  | .environmentalAssessment => "환경영향평가법"
  | .pollutionDamage => "환경오염피해 배상책임 및 구제에 관한 법률"
  | .circularEconomy => "순환경제사회 전환 촉진법"
  | .wetlands => "습지보전법"
  | .groundwater => "지하수법"
  | .publicEthics => "공직자윤리법"
  | .conflictOfInterest => "공직자의 이해충돌 방지법"
  | .localInitiatives => "주민조례발안에 관한 법률"
  | .assemblyTestimony => "국회에서의 증언ㆍ감정 등에 관한 법률"
  | .assemblySecretariat => "국회사무처법"
  | .hometownDonations => "고향사랑 기부금에 관한 법률"
  | .militaryDisclosure => "공직자 등의 병역사항 신고 및 공개에 관한 법률"
  | .overseasStatus => "재외동포의 출입국과 법적 지위에 관한 법률"
  | .immigration => "출입국관리법"
  | .specialInspector => "특별감찰관법"
  | .attorneys => "변호사법"
  | .judicialScriveners => "법무사법"
  | .notaries => "공증인법"
  | .corruptionInvestigation => "고위공직자범죄수사처 설치 및 운영에 관한 법률"
  | .probation => "보호관찰 등에 관한 법률"
  | .criminalProceeds => "범죄수익은닉의 규제 및 처벌 등에 관한 법률"
  | .economicCrimes => "특정경제범죄 가중처벌 등에 관한 법률"
  | .aggravatedCrimes => "특정범죄 가중처벌 등에 관한 법률"
  | .violentActs => "폭력행위 등 처벌에 관한 법률"
  | .litigationExpedition => "소송촉진 등에 관한 특례법"
  | .apartmentManagement => "공동주택관리법"
  | .urbanDevelopment => "도시개발법"
  | .unitOwnership => "집합건물의 소유 및 관리에 관한 법률"
  | .privateRental => "민간임대주택에 관한 특별법"
  | .stateProperty => "국유재산법"
  | .guarantorProtection => "보증인 보호를 위한 특별법"
  | .fidelityGuarantee => "신원보증법"
  | .trusts => "신탁법"
  | .buildingManagement => "건축물관리법"
  | .housingBenefit => "주거급여법"
  | .interestLimit => "이자제한법"
  | .debtCollection => "채권의 공정한 추심에 관한 법률"
  | .inclusiveFinance => "서민의 금융생활 지원에 관한 법률"
  | .productLiability => "제조물 책임법"
  | .fairAdvertising => "표시ㆍ광고의 공정화에 관한 법률"
  | .subcontracting => "하도급거래 공정화에 관한 법률"
  | .largeRetail => "대규모유통업에서의 거래 공정화에 관한 법률"
  | .banking => "은행법"
  | .bankOfKorea => "한국은행법"
  | .creditFinance => "여신전문금융업법"
  | .socialVouchers => "사회서비스 이용 및 이용권 관리에 관한 법률"
  | .basicPension => "기초연금법"
  | .workersCompensation => "산업재해보상보험법"
  | .hiringProcedures => "채용절차의 공정화에 관한 법률"
  | .laborInspection => "노동감독관 직무집행법"
  | .laborCommission => "노동위원회법"
  | .socialWorkers => "사회복지사 등의 처우 및 지위 향상을 위한 법률"
  | .domesticWorkers => "가사근로자의 고용개선 등에 관한 법률"
  | .constructionWorkers => "건설근로자의 고용개선 등에 관한 법률"
  | .industrialTransition => "산업전환에 따른 고용안정 지원 등에 관한 법률"
  | .childWelfare => "아동복지법"
  | .childAllowance => "아동수당법"
  | .childSexProtection => "아동ㆍ청소년의 성보호에 관한 법률"
  | .childSupport => "양육비 이행확보 및 지원에 관한 법률"
  | .minorGuardians => "보호시설에 있는 미성년자의 후견 직무에 관한 법률"
  | .childAbduction => "헤이그 국제아동탈취협약 이행에 관한 법률"
  | .genderAssessment => "성별영향평가법"
  | .developmentalDisabilities => "발달장애인 권리보장 및 지원에 관한 법률"
  | .independentLiving => "장애인활동 지원에 관한 법률"
  | .disabledChildren => "장애아동 복지지원법"
  | .nursing => "간호법"
  | .infectiousDiseases => "감염병의 예방 및 관리에 관한 법률"
  | .emergencyMedicine => "응급의료에 관한 법률"
  | .integratedCare => "의료ㆍ요양 등 지역 돌봄의 통합지원에 관한 법률"
  | .medicalDisputes => "의료사고 피해구제 및 의료분쟁 조정 등에 관한 법률"
  | .catastrophicExpenses => "재난적의료비 지원에 관한 법률"
  | .mentalHealth => "정신건강증진 및 정신질환자 복지서비스 지원에 관한 법률"
  | .medicalAid => "의료급여법"
  | .organTransplant => "장기등 이식에 관한 법률"
  | .patientSafety => "환자안전법"
  | .educationCommission => "국가교육위원회 설치 및 운영에 관한 법률"
  | .privateSchools => "사립학교법"
  | .privateAcademies => "학원의 설립ㆍ운영 및 과외교습에 관한 법률"
  | .specialEducation => "장애인 등에 대한 특수교육법"
  | .priorLearning => "공교육 정상화 촉진 및 선행교육 규제에 관한 특별법"
  | .educationDisclosure => "교육관련기관의 정보공개에 관한 특례법"
  | .libraries => "도서관법"
  | .games => "게임산업진흥에 관한 법률"
  | .publishing => "출판문화산업 진흥법"
  | .musicIndustry => "음악산업진흥에 관한 법률"
  | .informationNetworks => "정보통신망 이용촉진 및 정보보호 등에 관한 법률"
  | .software => "소프트웨어 진흥법"
  | .digitalInclusion => "디지털포용법"
  | .dataAdministration => "인공지능 및 데이터 기반 행정 활성화에 관한 법률"
  | .digitalIndustry => "정보통신산업 진흥법"
  | .inventions => "발명진흥법"
  | .unfairCompetition => "부정경쟁방지 및 영업비밀보호에 관한 법률"
  | .ventureBusinesses => "벤처기업육성에 관한 특별법"
  | .ventureInvestment => "벤처투자 촉진에 관한 법률"
  | .industryDigital => "산업 디지털 전환 및 인공지능 활용 촉진법"
  | .facilitySafety => "시설물의 안전 및 유지관리에 관한 특별법"
  | .disasterInsurance => "풍수해ㆍ지진재해보험법"
  | .natureParks => "자연공원법"
  | .forestProtection => "산림보호법"
  | .pedestrians => "보행안전 및 편의증진에 관한 법률"
  | .trafficAccidents => "교통사고처리 특례법"
  | .playgrounds => "어린이놀이시설 안전관리법"
  | .indoorAir => "실내공기질 관리법"
  | .publicVenues => "다중이용업소의 안전관리에 관한 특별법"
  | .animalProtection => "동물보호법"
  | .entrustedElections => "공공단체등 위탁선거에 관한 법률"
  | .officialTraining => "공무원 인재개발법"
  | .publicWorkforce => "공무직위원회 설치 및 운영에 관한 법률"
  | .publicInterestCorporations => "공익법인의 설립ㆍ운영에 관한 법률"
  | .nationalSecurityCouncil => "국가안전보장회의법"
  | .localAllocationTax => "지방교부세법"
  | .assemblyBudget => "국회예산정책처법"
  | .legislativeResearch => "국회입법조사처법"
  | .centralLocalCooperation => "중앙지방협력회의의 구성 및 운영에 관한 법률"
  | .localEnterprises => "지방공기업법"
  | .prosecutorDiscipline => "검사징계법"
  | .prosecutionService => "공소청법"
  | .civilFilingFees => "민사소송 등 인지법"
  | .civilCosts => "민사소송비용법"
  | .smallClaims => "소액사건심판법"
  | .securitiesClassActions => "증권관련 집단소송법"
  | .enforcementOfficers => "집행관법"
  | .criminalCompensation => "형사보상 및 명예회복에 관한 법률"
  | .criminalCosts => "형사소송비용 등에 관한 법률"
  | .criminalRecords => "형의 실효 등에 관한 법률"
  | .buildingAct => "건축법"
  | .publicProperty => "공유재산 및 물품 관리법"
  | .farmland => "농지법"
  | .housingRedevelopment => "도시 및 주거환경정비법"
  | .developmentProjects => "부동산개발사업 관리 등에 관한 법률"
  | .propertyReports => "부동산 거래신고 등에 관한 법률"
  | .realEstateInvestment => "부동산투자회사법"
  | .capitalRegion => "수도권정비계획법"
  | .housingAct => "주택법"
  | .cadastralResurvey => "지적재조사에 관한 특별법"
  | .financialBenchmarks => "금융거래지표의 관리에 관한 법률"
  | .financialServicesCommission => "금융위원회의 설치 등에 관한 법률"
  | .financialInnovation => "금융혁신지원 특별법"
  | .financialGovernance => "금융회사의 지배구조에 관한 법률"
  | .insuranceBusiness => "보험업법"
  | .communityCredit => "새마을금고법"
  | .creditUnions => "신용협동조합법"
  | .securitization => "자산유동화에 관한 법률"
  | .externalAudit => "주식회사 등의 외부감사에 관한 법률"
  | .installmentSales => "할부거래에 관한 법률"
  | .insurancePremiums => "고용보험 및 산업재해보상보험의 보험료징수 등에 관한 법률"
  | .officialCouncils => "공무원직장협의회의 설립ㆍ운영에 관한 법률"
  | .basicLivelihood => "국민기초생활 보장법"
  | .laborParticipation => "근로자참여 및 협력증진에 관한 법률"
  | .laborRelationsSupport => "노사관계 발전 지원에 관한 법률"
  | .seniorJobs => "노인 일자리 및 사회활동 지원에 관한 법률"
  | .communityChest => "사회복지공동모금회법"
  | .disabilityEmployment => "장애인고용촉진 및 직업재활법"
  | .disabilityPension => "장애인연금법"
  | .employmentServices => "직업안정법"
  | .marriageBrokers => "결혼중개업의 관리에 관한 법률"
  | .separatedFamilies => "남북 이산가족 생사확인 및 교류 촉진에 관한 법률"
  | .interKoreanFamilies => "남북 주민 사이의 가족관계와 상속 등에 관한 특례법"
  | .defectorSettlement => "북한이탈주민의 보호 및 정착지원에 관한 법률"
  | .northKoreanRights => "북한인권법"
  | .prostitutionPrevention => "성매매방지 및 피해자보호 등에 관한 법률"
  | .childPoverty => "아동의 빈곤예방 및 지원 등에 관한 법률"
  | .womenCareers => "여성의 경제활동 촉진과 경력단절 예방법"
  | .childCareAct => "영유아보육법"
  | .singleParentFamilies => "한부모가족지원법"
  | .tuberculosis => "결핵예방법"
  | .publicHealthCare => "공공보건의료에 관한 법률"
  | .publicHygiene => "공중위생관리법"
  | .universityHospitals => "국립대학병원 설치법"
  | .maternalHealth => "모자보건법"
  | .foodDonations => "식품등 기부 활성화에 관한 법률"
  | .foodLabeling => "식품 등의 표시ㆍ광고에 관한 법률"
  | .foodSanitation => "식품위생법"
  | .medicalDevices => "의료기기법"
  | .medicalService => "의료법"
  | .educationFacilities => "교육시설 등의 안전 및 유지관리 등에 관한 법률"
  | .universityLibraries => "대학도서관진흥법"
  | .culturalDiversity => "문화다양성의 보호와 증진에 관한 법률"
  | .artsEducation => "문화예술교육 지원법"
  | .lawSchools => "법학전문대학원 설치ㆍ운영에 관한 법률"
  | .sportsForAll => "생활체육진흥법"
  | .artistsRights => "예술인의 지위와 권리의 보장에 관한 법률"
  | .smallLibraries => "작은도서관 진흥법"
  | .schoolHealth => "학교보건법"
  | .schoolSports => "학교체육 진흥법"
  | .designProtection => "디자인보호법"
  | .chipLayouts => "반도체집적회로의 배치설계에 관한 법률"
  | .mediaCommission => "방송미디어통신위원회의 설치 및 운영에 관한 법률"
  | .broadcasting => "방송법"
  | .industrialDesign => "산업디자인진흥법"
  | .trademarks => "상표법"
  | .copyright => "저작권법"
  | .telecomBusiness => "전기통신사업법"
  | .radioWaves => "전파법"
  | .communicationsWorks => "정보통신공사업법"
  | .cleanAir => "대기환경보전법"
  | .publicTransport => "대중교통의 육성 및 이용촉진에 관한 법률"
  | .fireInvestigation => "소방의 화재조사에 관한 법률"
  | .waterSupply => "수도법"
  | .autoLiability => "자동차손해배상 보장법"
  | .disasterSafety => "재난 및 안전관리 기본법"
  | .consumerProductSafety => "전기용품 및 생활용품 안전관리법"
  | .sewerage => "하수도법"
  | .chemicals => "화학물질관리법"
  | .environmentDisputes => "환경분쟁 조정 및 환경피해 구제 등에 관한 법률"
  | .publicHolidays => "공휴일에 관한 법률"
  | .hearings => "인사청문회법"
  | .intelligenceService => "국가정보원법"
  | .presidentialTransition => "대통령직 인수에 관한 법률"
  | .presidentialRecords => "대통령기록물 관리에 관한 법률"
  | .presidentialSecurity => "대통령 등의 경호에 관한 법률"
  | .assemblyAssistants => "국회의원의 보좌직원과 수당 등에 관한 법률"
  | .assemblyArchives => "국회기록원법"
  | .assemblyFuture => "국회미래연구원법"
  | .economicAdvisory => "국민경제자문회의법"
  | .scienceAdvisory => "국가과학기술자문회의법"
  | .stateFunerals => "국가장법"
  | .armedForces => "국군조직법"
  | .diplomaticAcademy => "국립외교원법"
  | .militaryCivilService => "군무원인사법"
  | .diplomaticMissions => "대한민국 재외공관 설치법"
  | .honors => "상훈법"
  | .aerospaceAgency => "우주항공청의 설치 및 운영에 관한 특별법"
  | .formerPresidents => "전직대통령 예우에 관한 법률"
  | .localOfficialTraining => "지방공무원 교육훈련법"
  | .roadTraffic => "도로교통법"
  | .privateSecurity => "경비업법"
  | .policeOfficials => "경찰공무원법"
  | .seriousCrimeOffice => "중대범죄수사청 조직 및 운영에 관한 법률"
  | .specialCounsel => "특별검사의 임명 등에 관한 법률"
  | .violentOffenses => "특정강력범죄의 처벌에 관한 특례법"
  | .suspectDisclosure => "특정중대범죄 피의자 등 신상정보 공개에 관한 법률"
  | .unpaidFines => "벌금 미납자의 사회봉사 집행에 관한 특례법"
  | .juvenileTreatment => "보호소년 등의 처우에 관한 법률"
  | .medicalTreatmentCustody => "치료감호 등에 관한 법률"
  | .appealsToSupremeCourt => "상고심절차에 관한 특례법"
  | .criminalJusticeIT => "형사사법절차 전자화 촉진법"
  | .videoTrials => "원격영상재판에 관한 특례법"
  | .volunteerPatrol => "자율방범대 설치 및 운영에 관한 법률"
  | .petitionPolice => "청원경찰법"
  | .coastGuard => "해양경찰법"
  | .maritimePolicing => "해양경비법"
  | .policeAssistance => "경찰직무 응원법"
  | .policeUniforms => "경찰제복 및 경찰장비의 규제에 관한 법률"
  | .officialConfiscation => "공무원범죄에 관한 몰수 특례법"
  | .roads => "도로법"
  | .architects => "건축사법"
  | .housingSites => "택지개발촉진법"
  | .rentalHousingWelfare => "장기공공임대주택 입주자 삶의 질 향상 지원법"
  | .insolventRentals => "부도공공건설임대주택 임차인 보호를 위한 특별법"
  | .realtyServices => "부동산서비스산업 진흥법"
  | .realtyBoard => "한국부동산원법"
  | .movableMortgage => "자동차 등 특정동산 저당법"
  | .factoryMortgages => "공장 및 광업재단 저당법"
  | .standingTimber => "입목에 관한 법률"
  | .landUsePermits => "토지이용 인ㆍ허가 절차 간소화를 위한 특별법"
  | .landscapes => "경관법"
  | .stationAreas => "역세권의 개발 및 이용에 관한 법률"
  | .constructionTechnology => "건설기술 진흥법"
  | .architectureServices => "건축서비스산업 진흥법"
  | .localCommercialAreas => "지역상권 상생 및 활성화에 관한 법률"
  | .tollRoads => "유료도로법"
  | .urbanRailways => "도시철도법"
  | .innovationCities => "혁신도시 조성 및 발전에 관한 특별법"
  | .ruralRoads => "농어촌도로 정비법"
  | .incomeTax => "소득세법"
  | .valueAddedTax => "부가가치세법"
  | .inheritanceTax => "상속세 및 증여세법"
  | .priceStability => "물가안정에 관한 법률"
  | .depositTaking => "유사수신행위의 규제에 관한 법률"
  | .onlineBanks => "인터넷전문은행 설립 및 운영에 관한 특례법"
  | .savingsBanks => "상호저축은행법"
  | .industrialBank => "중소기업은행법"
  | .postalSavings => "우체국예금ㆍ보험에 관한 법률"
  | .regionalGuarantees => "지역신용보증재단법"
  | .housingFinance => "한국주택금융공사법"
  | .assetManagement => "한국자산관리공사 설립 등에 관한 법률"
  | .investmentCorporation => "한국투자공사법"
  | .publicAccountants => "공인회계사법"
  | .financialGroups => "금융복합기업집단의 감독에 관한 법률"
  | .financialRestructuring => "금융산업의 구조개선에 관한 법률"
  | .treasuryBonds => "국채법"
  | .localVouchers => "지역사랑상품권 이용 활성화에 관한 법률"
  | .coveredBonds => "이중상환청구권부 채권 발행에 관한 법률"
  | .taxOffenses => "조세범 처벌법"
  | .occupationalSafety => "산업안전보건법"
  | .wageGuarantee => "임금채권보장법"
  | .essentialWorkers => "필수업무 지정 및 종사자 보호ㆍ지원에 관한 법률"
  | .pneumoconiosis => "진폐의 예방과 진폐근로자의 보호 등에 관한 법률"
  | .dualTraining => "산업현장 일학습병행 지원에 관한 법률"
  | .vocationalTraining => "직업교육훈련 촉진법"
  | .skilledWorkers => "숙련기술장려법"
  | .farmLabor => "농어업고용인력 지원 특별법"
  | .farmersInsurance => "농어업인의 안전보험 및 안전재해예방에 관한 법률"
  | .seafarerAccidents => "어선원 및 어선 재해보상보험법"
  | .socialServices => "사회서비스 지원 및 사회서비스원 설립ㆍ운영에 관한 법률"
  | .publicRescuers => "의사상자 등 예우 및 지원에 관한 법률"
  | .athleteWelfare => "체육인 복지법"
  | .veteransSupport => "제대군인지원에 관한 법률"
  | .ruralWelfare => "농어촌주민의 보건복지 증진을 위한 특별법"
  | .meritoriousPersons => "국가유공자 등 예우 및 지원에 관한 법률"
  | .veteransCompensation => "보훈보상대상자 지원에 관한 법률"
  | .independencePatriots => "독립유공자예우에 관한 법률"
  | .warVeterans => "참전유공자 예우 및 단체설립에 관한 법률"
  | .workforceDevelopment => "한국산업인력공단법"
  | .nationalHumanRights => "국가인권위원회법"
  | .publicReporting => "공익신고자 보호법"
  | .youthActivities => "청소년활동 진흥법"
  | .marriageReports => "혼인신고특례법"
  | .overseasFamilyRegister => "재외국민의 가족관계등록 창설, 가족관계등록부 정정 및 가족관계등록부 정리에 관한 특례법"
  | .absenceDeclaration => "부재선고에 관한 특별조치법"
  | .filialPiety => "효행 장려 및 지원에 관한 법률"
  | .familyRites => "건전가정의례의 정착 및 지원에 관한 법률"
  | .braille => "점자법"
  | .koreanSign => "한국수화언어법"
  | .disabledArtists => "장애예술인 문화예술 활동 지원에 관한 법률"
  | .consularAssistance => "재외국민보호를 위한 영사조력법"
  | .sakhalinKoreans => "사할린동포 지원에 관한 특별법"
  | .koryoin => "고려인동포 합법적 체류자격 취득 및 정착 지원을 위한 특별법"
  | .emigration => "해외이주법"
  | .democratization => "민주화운동 관련자 명예회복 및 보상 등에 관한 법률"
  | .jejuApril => "제주4ㆍ3사건 진상규명 및 희생자 명예회복에 관한 특별법"
  | .ferryVictims => "4ㆍ16세월호참사 피해구제 및 지원 등을 위한 특별법"
  | .wartimeVictims => "일제하 일본군위안부 피해자에 대한 보호ㆍ지원 및 기념사업 등에 관한 법률"
  | .mineVictims => "지뢰피해자 지원에 관한 특별법"
  | .pharmaceuticals => "약사법"
  | .regionalHealth => "지역보건법"
  | .digitalMedical => "디지털의료제품법"
  | .injuryPrevention => "손상 예방 및 관리에 관한 법률"
  | .productRisk => "인체적용제품의 위해성평가에 관한 법률"
  | .cordBlood => "제대혈 관리 및 연구에 관한 법률"
  | .humanTissue => "인체조직안전 및 관리 등에 관한 법률"
  | .tobaccoHarms => "담배의 유해성 관리에 관한 법률"
  | .regionalDoctors => "지역의사의 양성 및 지원 등에 관한 법률"
  | .koreanMedicine => "한의약 육성법"
  | .pharmaIndustry => "제약산업 육성 및 지원에 관한 특별법"
  | .deviceIndustry => "의료기기산업 육성 및 혁신의료기기 지원법"
  | .crisisMedicalProducts => "공중보건 위기대응 의료제품의 개발 촉진 및 긴급 공급을 위한 특별법"
  | .mealSupport => "노인ㆍ장애인 등 사회복지시설의 급식안전 지원에 관한 법률"
  | .traumaCenter => "국립국가폭력트라우마치유센터의 설립 및 운영에 관한 법률"
  | .redCross => "대한적십자사 조직법"
  | .fireHospital => "국립소방병원의 설립 및 운영에 관한 법률"
  | .dentalHospitals => "국립대학치과병원 설치법"
  | .seoulDentalHospital => "서울대학교치과병원 설치법"
  | .healthOffenses => "보건범죄 단속에 관한 특별조치법"
  | .schoolEducation => "초ㆍ중등교육법"
  | .nationalSports => "국민체육진흥법"
  | .tourismBusiness => "관광진흥법"
  | .literature => "문학진흥법"
  | .academicCredits => "학점인정 등에 관한 법률"
  | .characterEducation => "인성교육진흥법"
  | .schoolComplexes => "학교복합시설 설치 및 운영ㆍ관리에 관한 법률"
  | .isolatedSchools => "도서ㆍ벽지 교육진흥법"
  | .scienceEducation => "과학ㆍ수학ㆍ정보 교육 진흥법"
  | .overseasEducation => "재외국민의 교육지원 등에 관한 법률"
  | .privateUniversityReform => "사립대학의 구조개선 지원에 관한 법률"
  | .universityAccounts => "국립대학의 회계 설치 및 재정 운영에 관한 법률"
  | .openUniversity => "한국방송통신대학교 설립 및 운영에 관한 법률"
  | .scholarshipFoundation => "한국장학재단 설립 등에 관한 법률"
  | .studentLoanRepayment => "취업 후 학자금 상환 특별법"
  | .comics => "만화진흥에 관한 법률"
  | .animation => "애니메이션산업 진흥에 관한 법률"
  | .sportsClubs => "스포츠클럽법"
  | .esports => "이스포츠(전자스포츠) 진흥에 관한 법률"
  | .sportsFacilities => "체육시설의 설치ㆍ이용에 관한 법률"
  | .patents => "특허법"
  | .autonomousVehicles => "자율주행자동차 상용화 촉진 및 지원에 관한 법률"
  | .drones => "드론 활용의 촉진 및 기반조성에 관한 법률"
  | .robots => "지능형 로봇 개발 및 보급 촉진법"
  | .printing3D => "삼차원프린팅산업 진흥법"
  | .strategicIndustries => "국가첨단전략산업 경쟁력 강화 및 보호에 관한 특별조치법"
  | .midMarket => "중견기업 성장촉진 및 경쟁력 강화에 관한 특별법"
  | .smallBusinessPromotion => "중소기업진흥에 관한 법률"
  | .smartManufacturing => "중소기업 스마트제조혁신 촉진에 관한 법률"
  | .corporateLabs => "기업부설연구소등의 연구개발 지원에 관한 법률"
  | .researchIndustry => "연구산업진흥법"
  | .internetBroadcasting => "인터넷 멀티미디어 방송사업법"
  | .newspapers => "신문 등의 진흥에 관한 법률"
  | .localBroadcasting => "지역방송발전지원 특별법"
  | .newsAgencies => "뉴스통신 진흥에 관한 법률"
  | .electronicTrade => "전자무역 촉진에 관한 법률"
  | .tradePractices => "불공정무역행위 조사 및 산업피해구제에 관한 법률"
  | .distributedEnergy => "분산에너지 활성화 특별법"
  | .energy => "에너지법"
  | .livelihoodIndustries => "소상공인 생계형 적합업종 지정에 관한 특별법"
  | .waterEnvironment => "물환경보전법"
  | .wasteDisposal => "폐기물관리법"
  | .natureConservation => "자연환경보전법"
  | .naturalDisasters => "자연재해대책법"
  | .elevatorSafety => "승강기 안전관리법"
  | .fineDust => "미세먼지 저감 및 관리에 관한 특별법"
  | .airRegions => "대기관리권역의 대기환경개선에 관한 특별법"
  | .ozone => "오존층 보호 등을 위한 특정물질의 관리에 관한 법률"
  | .persistentPollutants => "잔류성오염물질 관리법"
  | .chemicalsRegistration => "화학물질의 등록 및 평가 등에 관한 법률"
  | .waterReuse => "물의 재이용 촉진 및 지원에 관한 법률"
  | .rivers => "하천법"
  | .urbanFlooding => "도시하천유역 침수피해방지대책법"
  | .urbanForests => "도시숲 등의 조성 및 관리에 관한 법률"
  | .mountains => "백두대간 보호에 관한 법률"
  | .zoos => "동물원 및 수족관의 관리에 관한 법률"
  | .tidalFlats => "갯벌 및 그 주변지역의 지속가능한 관리와 복원에 관한 법률"
  | .marineDebris => "해양폐기물 및 해양오염퇴적물 관리법"
  | .waterRescue => "수상에서의 수색ㆍ구조 등에 관한 법률"
  | .accidentInvestigation => "항공ㆍ철도 사고조사에 관한 법률"
  | .nationalDays => "국경일에 관한 법률"
  | .politicalFunds => "정치자금법"
  | .assemblyLibrary => "국회도서관법"
  | .seoulAdministration => "서울특별시 행정특례에 관한 법률"
  | .postalServices => "우편법"
  | .publicDiplomacy => "공공외교법"
  | .governmentClaims => "국가채권 관리법"
  | .organizationDues => "국제기구 분담금 관리에 관한 법률"
  | .peacekeeping => "국제연합 평화유지활동 참여에 관한 법률"
  | .donations => "기부금품의 모집ㆍ사용 및 기부문화 활성화에 관한 법률"
  | .interKoreanRelations => "남북관계 발전에 관한 법률"
  | .interKoreanExchange => "남북교류협력에 관한 법률"
  | .ruralCommission => "농어업ㆍ농어촌특별위원회 설치 및 운영에 관한 법률"
  | .governmentSupplies => "물품관리법"
  | .supplyCatalog => "물품목록정보의 관리 및 이용에 관한 법률"
  | .economicWaters => "배타적 경제수역 및 대륙붕에 관한 법률"
  | .signatureConfirmation => "본인서명사실 확인 등에 관한 법률"
  | .nonprofitGroups => "비영리민간단체 지원법"
  | .territorialSea => "영해 및 접속수역법"
  | .overseasRegistration => "재외국민등록법"
  | .governmentAds => "정부기관 및 공공법인 등의 광고시행에 관한 법률"
  | .governmentEnterpriseBudget => "정부기업예산법"
  | .specialEnvoys => "정부대표 및 특별사절의 임명과 권한에 관한 법률"
  | .sponsoredInstitutes => "정부출연연구기관 등의 설립ㆍ운영 및 육성에 관한 법률"
  | .executiveAgencies => "책임운영기관의 설치ㆍ운영에 관한 법률"
  | .accountingLiability => "회계관계직원 등의 책임에 관한 법률"
  | .localResearch => "지방자치단체출연 연구원의 설립 및 운영에 관한 법률"
  | .consularNotarization => "재외공관 공증법"
  | .defenseAccount => "국방ㆍ군사시설이전 특별회계법"
  | .militaryAgencies => "군 책임운영기관의 지정ㆍ운영에 관한 법률"
  | .nationalSecurity => "국가보안법"
  | .counterterrorism => "국민보호와 공공안전을 위한 테러방지법"
  | .militaryCrimes => "군형법"
  | .militarySecrets => "군사기밀 보호법"
  | .militaryPolice => "군사경찰의 직무수행에 관한 법률"
  | .electronicMonitoring => "전자장치 부착 등에 관한 법률"
  | .incendiaryBottles => "화염병 사용 등의 처벌에 관한 법률"
  | .securitySurveillance => "보안관찰법"
  | .sexTrade => "성매매알선 등 행위의 처벌에 관한 법률"
  | .medicalTreatmentForOffenders => "성폭력범죄자의 성충동 약물치료에 관한 법률"
  | .firearms => "총포ㆍ도검ㆍ화약류 등의 안전관리에 관한 법률"
  | .improperSolicitation => "부정청탁 및 금품등 수수의 금지에 관한 법률"
  | .internationalCrimes => "국제형사재판소 관할 범죄의 처벌 등에 관한 법률"
  | .prisonerTransfer => "국제수형자이송법"
  | .foreignBribery => "국제상거래에 있어서 외국공무원에 대한 뇌물방지법"
  | .forensicDNA => "디엔에이신원확인정보의 이용 및 보호에 관한 법률"
  | .narcoticsTrafficking => "마약류 불법거래 방지에 관한 특례법"
  | .corruptionAssets => "부패재산의 몰수 및 회복에 관한 특례법"
  | .illegalPoliticalFunds => "불법정치자금 등의 몰수에 관한 특례법"
  | .speculativeActs => "사행행위 등 규제 및 처벌 특례법"
  | .gamblingCommission => "사행산업통합감독위원회법"
  | .privatePrisons => "민영교도소 등의 설치ㆍ운영에 관한 법률"
  | .corporateRegistration => "법인의 등기사항 등에 관한 특례법"
  | .stowaways => "밀항단속법"
  | .judgePay => "법관의 보수에 관한 법률"
  | .militaryUniforms => "군복 및 군용장구의 단속에 관한 법률"
  | .publicAdvocates => "공익법무관에 관한 법률"
  | .prisonWork => "교도작업의 운영 및 특별회계에 관한 법률"
  | .militaryLawyers => "군법무관 임용 등에 관한 법률"
  | .publicMorals => "풍속영업의 규제에 관한 법률"
  | .greenBuildings => "녹색건축물 조성 지원법"
  | .cityParks => "도시공원 및 녹지 등에 관한 법률"
  | .urbanTransport => "도시교통정비 촉진법"
  | .urbanRenewal => "도시재정비 촉진을 위한 특별법"
  | .industrialSites => "산업입지 및 개발에 관한 법률"
  | .bicycles => "자전거 이용 활성화에 관한 법률"
  | .reconstructionGains => "재건축초과이익 환수에 관한 법률"
  | .housingFund => "주택도시기금법"
  | .housingCorporation => "한국토지주택공사법"
  | .passengerTransport => "여객자동차 운수사업법"
  | .motorVehicles => "자동차관리법"
  | .landInformationCorp => "한국국토정보공사법"
  | .defenseFacilities => "국방ㆍ군사시설 사업에 관한 법률"
  | .moonlightRail => "달빛철도 건설을 위한 특별법"
  | .logisticsFacilities => "물류시설의 개발 및 운영에 관한 법률"
  | .industrialComplexPermits => "산업단지 인ㆍ허가 절차 간소화를 위한 특례법"
  | .islands => "섬 발전 촉진법"
  | .smallStreams => "소하천정비법"
  | .newPorts => "신항만건설 촉진법"
  | .administrativeCity => "신행정수도 후속대책을 위한 연기ㆍ공주지역 행정중심복합도시 건설을 위한 특별법"
  | .smallTowns => "지방소도읍 육성 지원법"
  | .sustainableTransport => "지속가능 교통물류 발전법"
  | .undergroundSafety => "지하안전관리에 관한 특별법"
  | .railBusiness => "철도사업법"
  | .railConstruction => "철도의 건설 및 철도시설 유지관리에 관한 법률"
  | .riverLandCompensation => "하천편입토지 보상 등에 관한 특별조치법"
  | .portRedevelopment => "항만 재개발 및 주변지역 발전에 관한 법률"
  | .gadeokAirport => "가덕도신공항 건설을 위한 특별법"
  | .gadeokAuthority => "가덕도신공항건설공단법"
  | .rapidTransit => "간선급행버스체계의 건설 및 운영에 관한 특별법"
  | .customsBrokers => "관세사법"
  | .taxCollection => "국세징수법"
  | .technologyGuarantee => "기술보증기금법"
  | .taxAgents => "세무사법"
  | .creditGuarantee => "신용보증기금법"
  | .liquorTax => "주세법"
  | .securitiesTax => "증권거래세법"
  | .developmentBank => "한국산업은행법"
  | .exportImportBank => "한국수출입은행법"
  | .financialHoldings => "금융지주회사법"
  | .taxData => "과세자료의 제출 및 관리에 관한 법률"
  | .taxAllocation => "국세와 지방세의 조정 등에 관한 법률"
  | .ruralGuarantee => "농림수산업자 신용보증법"
  | .ruralSavings => "농어가목돈마련저축에 관한 법률"
  | .securedDebentures => "담보부사채신탁법"
  | .cooperationFund => "대외경제협력기금법"
  | .independenceBonds => "독립공채상환에 관한 특별조치법"
  | .badChecks => "부정수표 단속법"
  | .shipMutual => "선주상호보험조합법"
  | .revenueStamps => "수입인지에 관한 법률"
  | .customsRefund => "수출용 원재료에 대한 관세 등 환급에 관한 특례법"
  | .checks => "수표법"
  | .billsOfExchange => "어음법"
  | .nuclearLiability => "원자력 손해배상법"
  | .oilDamage => "유류오염손해배상 보장법"
  | .localTaxCollection => "지방세징수법"
  | .stabilizationBonds => "한국은행 통화안정증권법"
  | .fireInsurance => "화재로 인한 재해보상과 보험가입에 관한 법률"
  | .financialInstitutions => "국제금융기구에의 가입조치에 관한 법률"
  | .publicFundsRedemption => "공적자금상환기금법"
  | .smeWorkforce => "중소기업 인력지원 특별법"
  | .microbusinessSupport => "소상공인 보호 및 지원에 관한 법률"
  | .seafarers => "선원법"
  | .shipOfficers => "선박직원법"
  | .taxiDevelopment => "택시운송사업의 발전에 관한 법률"
  | .retiredEducators => "퇴직교원 평생교육활동 지원법"
  | .parcelDelivery => "생활물류서비스산업발전법"
  | .servicePay => "군인보수법"
  | .militaryMutual => "군인공제회법"
  | .alternativeService => "대체역의 편입 및 복무 등에 관한 법률"
  | .conscription => "병역법"
  | .fireOfficials => "소방공무원법"
  | .dismissedCivilServants => "공무원 노동조합 관련 해직공무원등의 복직 등에 관한 특별법"
  | .seniorIndustry => "고령친화산업 진흥법"
  | .policeMutual => "경찰공제회법"
  | .scientistsMutual => "과학기술인공제회법"
  | .correctionsMutual => "교정공제회법"
  | .veteransEmployment => "국방전직교육원법"
  | .militaryWelfareFund => "군인복지기금법"
  | .fireMutual => "대한소방공제회법"
  | .localOfficialsMutual => "대한지방행정공제회법"
  | .urbanMakers => "도시형소공인 지원에 관한 특별법"
  | .villageEnterprises => "마을기업 육성 및 지원에 관한 법률"
  | .forestWelfare => "산림복지 진흥에 관한 법률"
  | .ruralWomen => "여성농어업인 육성법"
  | .disqualifiedBenefits => "임용결격공무원 등에 대한 퇴직보상금지급 등에 관한 특례법"
  | .usForcesWorkers => "주한미군 소속 한국인 근로자의 지원을 위한 특별법"
  | .professionalGroups => "직능인 경제활동 지원에 관한 법률"
  | .laborEducation => "한국고용노동교육원법"
  | .teachersMutual => "한국교직원공제회법"
  | .earlyEducationAccount => "영유아특별회계법"
  | .may18Special => "5ㆍ18민주화운동 등에 관한 특별법"
  | .march15Restoration => "3ㆍ15의거 참여자의 명예회복 등에 관한 법률"
  | .sewolTruth => "4ㆍ16세월호참사 진상규명 및 안전사회 건설 등을 위한 특별법"
  | .may18Merit => "5ㆍ18민주유공자예우 및 단체설립에 관한 법률"
  | .may18Compensation => "5ㆍ18민주화운동 관련자 보상 등에 관한 법률"
  | .may18Inquiry => "5ㆍ18민주화운동 진상규명을 위한 특별법"
  | .wartimeAbduction => "6ㆍ25전쟁 납북피해 진상규명 및 납북피해자 명예회복에 관한 법률"
  | .irregularWarfare => "6ㆍ25전쟁 전후 적 지역에서 활동한 비정규군 공로자 보상에 관한 법률"
  | .geochangRestoration => "거창사건등 관련자의 명예회복에 관한 특별조치법"
  | .prisonersOfWar => "국군포로의 송환 및 대우 등에 관한 법률"
  | .postArmisticeAbduction => "군사정전에 관한 협정 체결 이후 납북피해자의 보상 및 지원에 관한 법률"
  | .emergencyRetrial => "긴급조치 피해자 민사재심 등에 관한 특별법"
  | .nogeunri => "노근리사건 희생자심사 및 명예회복에 관한 특별법"
  | .forcedMobilization => "대일항쟁기 강제동원 피해조사 및 국외강제동원 희생자 등 지원에 관한 특별법"
  | .seniorAssociation => "대한노인회 지원에 관한 법률"
  | .dokdoVolunteers => "독도의용수비대 지원법"
  | .dongEuiVictims => "동의대 사건 희생자의 명예회복 및 보상에 관한 법률"
  | .donghakRestoration => "동학농민혁명 참여자 등의 명예회복에 관한 특별법"
  | .democracyMemorial => "민주화운동기념사업회법"
  | .bumaRestoration => "부마민주항쟁 관련자의 명예회복 및 보상 등에 관한 법률"
  | .socialDisasters => "사회적 참사의 진상규명 및 안전사회 건설 등을 위한 특별법"
  | .samcheong => "삼청교육피해자의 명예회복 및 보상에 관한 법률"
  | .westSeaIslands => "서해 5도 지원 특별법"
  | .sewolHull => "세월호 선체조사위원회의 설치 및 운영에 관한 특별법"
  | .excludedTeachers => "시국사건관련 임용제외 교원의 피해회복을 위한 조치에 관한 특별법"
  | .yeosuSuncheon => "여수ㆍ순천 10ㆍ19사건 진상규명 및 희생자 명예회복에 관한 특별법"
  | .unVeterans => "유엔참전용사의 명예선양 등에 관한 법률"
  | .shrinkingAreas => "인구감소지역 지원 특별법"
  | .collaborationInquiry => "일제강점하 반민족행위 진상규명에 관한 특별법"
  | .quarantine => "검역법"
  | .publicRestrooms => "공중화장실 등에 관한 법률"
  | .controlledSubstances => "마약류 관리에 관한 법률"
  | .funeralServices => "장사 등에 관한 법률"
  | .healthExams => "한국보건의료인국가시험원법"
  | .medicalCluster => "첨단의료복합단지 육성에 관한 특별법"
  | .publicHealthScholarship => "공중보건장학을 위한 특례법"
  | .asbestosRelief => "석면피해구제법"
  | .humidifierRelief => "가습기살균제 피해구제 및 지원을 위한 특별법"
  | .dogMeatPhaseout => "개의 식용 목적의 사육ㆍ도살 및 유통 등 종식에 관한 특별법"
  | .agentOrange => "고엽제후유의증 등 환자지원 및 단체설립에 관한 법률"
  | .publicVeterinarians => "공중방역수의사에 관한 법률"
  | .nursingAcademy => "국군간호사관학교 설치법"
  | .medicalGraduateSchool => "국립의학전문대학원 설립 및 운영에 관한 법률"
  | .originLabelling => "농수산물의 원산지 표시 등에 관한 법률"
  | .tobacco => "담배사업법"
  | .animalHealthInstitutes => "동물위생시험소법"
  | .publicHealthInstitutes => "보건환경연구원법"
  | .aquaticAnimalHealth => "수산생물질병 관리법"
  | .veterinarians => "수의사법"
  | .cadaverDonation => "시체 해부 및 보존 등에 관한 법률"
  | .foodDrugSafety => "식품ㆍ의약품 등의 안전 및 제품화 지원에 관한 규제과학혁신법"
  | .laboratoryAnimals => "실험동물에 관한 법률"
  | .naturalMedicines => "천연물신약 연구개발 촉진법"
  | .regenerativeMedicine => "첨단재생의료 및 첨단바이오의약품 안전 및 지원에 관한 법률"
  | .livestockHygiene => "축산물 위생관리법"
  | .globalHealth => "한국국제보건의료재단법"
  | .healthTraining => "한국보건복지인재원법"
  | .healthIndustry => "한국보건산업진흥원법"
  | .veteransCare => "한국보훈복지의료공단법"
  | .localEducationAutonomy => "지방교육자치에 관한 법률"
  | .educationGrants => "지방교육재정교부금법"
  | .kaist => "한국과학기술원법"
  | .educationBroadcast => "한국교육방송공사법"
  | .fineArts => "미술진흥법"
  | .privateSchoolFoundation => "한국사학진흥재단법"
  | .economicEducation => "경제교육지원법"
  | .policeUniversity => "경찰대학 설치법"
  | .publicDesign => "공공디자인의 진흥에 관한 법률"
  | .crafts => "공예문화산업 진흥법"
  | .tourismFund => "관광진흥개발기금법"
  | .incheonUniversity => "국립대학법인 인천대학교 설립ㆍ운영에 관한 법률"
  | .culturalExchange => "국제문화교류 진흥법"
  | .artsAcademy => "대한민국예술원법"
  | .sciencesAcademy => "대한민국학술원법"
  | .urbanCampus => "도시형캠퍼스 설립ㆍ운영에 관한 특별법"
  | .independenceHall => "독립기념관법"
  | .historyFoundation => "동북아역사재단 설립ㆍ운영에 관한 법률"
  | .buriedHeritage => "매장유산 보호 및 조사에 관한 법률"
  | .intangibleHeritage => "무형유산의 보전 및 진흥에 관한 법률"
  | .baduk => "바둑 진흥법"
  | .inventionEducation => "발명교육의 활성화 및 지원에 관한 법률"
  | .legalEducation => "법교육지원법"
  | .campusIndustry => "산업교육진흥 및 산학연협력촉진에 관한 법률"
  | .sportsIndustry => "스포츠산업 진흥법"
  | .periodicals => "잡지 등 정기간행물의 진흥에 관한 법률"
  | .localCulture => "지역문화진흥법"
  | .taekwondo => "태권도 진흥 및 태권도공원 조성 등에 관한 법률"
  | .unificationEducation => "통일교육 지원법"
  | .strategicLanguages => "특수외국어 교육 진흥에 관한 법률"
  | .utilityModels => "실용신안법"
  | .engineers => "기술사법"
  | .smeInnovation => "중소기업 기술혁신 촉진법"
  | .smeTechnology => "중소기업기술 보호 지원에 관한 법률"
  | .industrialStandards => "산업표준화법"
  | .weatherIndustry => "기상산업진흥법"
  | .foreignTrade => "대외무역법"
  | .tradeInsurance => "무역보험법"
  | .measurement => "계량에 관한 법률"
  | .electricity => "전기사업법"
  | .corporateRestructuring => "기업구조조정 촉진법"
  | .foreignInvestment => "외국인투자 촉진법"
  | .franchisePromotion => "가맹사업 진흥에 관한 법률"
  | .managementConsultants => "경영지도사 및 기술지도사에 관한 법률"
  | .spatialIndustry => "공간정보산업 진흥법"
  | .photonics => "광융합기술 개발 및 기반조성 지원에 관한 법률"
  | .scienceTalent => "국가과학기술 경쟁력 강화를 위한 이공계지원 특별법"
  | .researchEvaluation => "국가연구개발사업 등의 성과평가 및 성과관리에 관한 법률"
  | .defenseTechnology => "국방과학기술혁신 촉진법"
  | .defenseChips => "국방반도체 육성 및 지원에 관한 법률"
  | .greenBio => "그린바이오산업 육성에 관한 법률"
  | .climateTechnology => "기후변화대응 기술개발 촉진법"
  | .farmInformation => "농업과학기술정보서비스의 제공 및 이용 활성화에 관한 법률"
  | .brainResearch => "뇌연구 촉진법"
  | .tradeAgency => "대한무역투자진흥공사법"
  | .tradeInfrastructure => "무역거래기반 조성에 관한 법률"
  | .defenseProcurement => "방위사업법"
  | .patentAttorneys => "변리사법"
  | .rootIndustry => "뿌리산업 진흥과 첨단화에 관한 법률"
  | .industrialDevelopment => "산업발전법"
  | .forestDisasters => "산림재난방지법"
  | .waterLeisure => "수상레저안전법"
  | .railwaySafety => "철도안전법"
  | .nuclearSafety => "원자력안전법"
  | .environmentCorporation => "한국환경공단법"
  | .coastalAccidents => "연안사고 예방에 관한 법률"
  | .lightPollution => "인공조명에 의한 빛공해 방지법"
  | .odorControl => "악취방지법"
  | .livestockWaste => "가축분뇨의 관리 및 이용에 관한 법률"
  | .constructionWaste => "건설폐기물의 재활용촉진에 관한 법률"
  | .highLevelWaste => "고준위 방사성폐기물 관리에 관한 특별법"
  | .airportNoise => "공항소음 방지 및 소음대책지역 지원에 관한 법률"
  | .mineSafety => "광산안전법"
  | .infrastructureSafety => "국토안전관리원법"
  | .weatherObservation => "기상관측표준화법"
  | .antarctic => "남극활동 및 환경보호에 관한 법률"
  | .greenPurchasing => "녹색제품 구매촉진에 관한 법률"
  | .timber => "목재의 지속가능한 이용에 관한 법률"
  | .uninhabitedIslands => "무인도서의 보전 및 관리에 관한 법률"
  | .radioactiveWaste => "방사성폐기물 관리법"
  | .erosionControl => "사방사업법"
  | .forestResources => "산림자원의 조성 및 관리에 관한 법률"
  | .biodiversity => "생물다양성 보전 및 이용에 관한 법률"
  | .vesselTraffic => "선박교통관제에 관한 법률"
  | .shipSafety => "선박안전법"
  | .smallPublicFacilities => "소규모 공공시설 안전관리 등에 관한 법률"
  | .fireInstallation => "소방시설공사업법"
  | .fireEquipment => "소방장비관리법"
  | .oilPipelines => "송유관 안전관리법"
  | .disasterIndustry => "재난안전산업 진흥법"
  | .ulsanExpo => "2028 울산국제정원박람회 지원 및 사후활용에 관한 특별법"
  | .sharedDictionary => "겨레말큰사전남북공동편찬사업회법"
  | .cycleRacing => "경륜ㆍ경정법"
  | .foreignSchools => "경제자유구역 및 제주국제자유도시의 외국교육기관 설립ㆍ운영에 관한 특별법"
  | .ancientCapitals => "고도 보존 및 육성에 관한 특별법"
  | .higherEducationAccount => "고등ㆍ평생교육지원특별회계법"
  | .scienceMuseums => "과학관의 설립ㆍ운영 및 육성에 관한 법률"
  | .gist => "광주과학기술원법"
  | .educationZones => "교육국제화특구의 지정ㆍ운영 및 육성에 관한 특별법"
  | .heritageFund => "국가유산보호기금법"
  | .heritageRepair => "국가유산수리 등에 관한 법률"
  | .heritageImpact => "국가유산영향진단법"
  | .seoulUniversity => "국립대학법인 서울대학교 설립ㆍ운영에 관한 법률"
  | .aviationMuseum => "국립항공박물관법"
  | .marineScienceCenter => "국립해양과학관의 설립 및 운영에 관한 법률"
  | .maritimeMuseums => "국립해양박물관 등의 설립 및 운영에 관한 법률"
  | .traditionalMusic => "국악진흥법"
  | .internationalSports => "국제경기대회 지원법"
  | .internationalCulture => "국제문화행사 지원에 관한 법률"
  | .modernHeritage => "근현대문화유산의 보존 및 활용에 관한 법률"
  | .dgist => "대구경북과학기술원법"
  | .facultyRemedy => "대학교원 기간임용제 탈락자 구제를 위한 특별법"
  | .independentDegrees => "독학에 의한 학위취득에 관한 법률"
  | .lighthouses => "등대유산 보존 및 활용에 관한 법률"
  | .artsPatronage => "문화예술후원 활성화에 관한 법률"
  | .nationalTrust => "문화유산과 자연환경자산에 관한 국민신탁법"
  | .culturalHeritage => "문화유산의 보존 및 활용에 관한 법률"
  | .broadcastFoundation => "방송문화진흥회법"
  | .koreanHistory => "사료의 수집ㆍ편찬 및 한국사의 보급 등에 관한 법률"
  | .calligraphy => "서예진흥에 관한 법률"
  | .confucianHeritage => "성균관ㆍ향교ㆍ서원전통문화의 계승ㆍ발전 및 지원에 관한 법률"
  | .worldHeritage => "세계유산의 보존ㆍ관리 및 활용에 관한 특별법"
  | .scouts => "스카우트활동 육성에 관한 법률"
  | .sillaCapital => "신라왕경 핵심유적 복원ㆍ정비에 관한 특별법"
  | .ssireum => "씨름 진흥법"
  | .cultureHub => "아시아문화중심도시 조성에 관한 특별법"
  | .yeosuExpo => "여수세계박람회 기념 및 사후활용에 관한 특별법"
  | .historicRegions => "역사문화권 정비 등에 관한 특별법"
  | .films => "영화 및 비디오물의 진흥에 관한 법률"
  | .unist => "울산과학기술원법"
  | .unesco => "유네스코 활동에 관한 법률"
  | .elearning => "이러닝(전자학습)산업 발전 및 이러닝 활용 촉진에 관한 법률"
  | .humanities => "인문학 및 인문정신문화의 진흥에 관한 법률"
  | .printing => "인쇄문화산업 진흥법"
  | .naturalHeritage => "자연유산의 보존 및 활용에 관한 법률"
  | .exhibitions => "전시산업발전법"
  | .martialArts => "전통무예진흥법"
  | .traditionalCulture => "전통문화산업 진흥법"
  | .temples => "전통사찰의 보존 및 지원에 관한 법률"
  | .localUniversities => "지방대학 및 지역균형인재 육성에 관한 법률"
  | .localCulturalCenters => "지방문화원진흥법"
  | .localNewspapers => "지역신문발전지원 특별법"
  | .wellnessTourism => "치유관광산업 육성에 관한 법률"
  | .closedSchools => "폐교재산의 활용촉진을 위한 특별법"
  | .pungnap => "풍납토성 보존 및 관리에 관한 특별법"
  | .schoolFacilities => "학교시설사업 촉진법"
  | .schoolSites => "학교용지 확보 등에 관한 특례법"
  | .classicsInstitute => "한국고전번역원법"
  | .spaceYouth => "한국과학우주청소년단 육성에 관한 법률"
  | .tourismOrganization => "한국관광공사법"
  | .educationInformation => "한국교육학술정보원법"
  | .universityCouncil => "한국대학교육협의회법"
  | .energyUniversity => "한국에너지공과대학교법"
  | .collegeCouncil => "한국전문대학교육협의회법"
  | .heritageUniversity => "한국전통문화대학교 설치법"
  | .youthFederation => "한국청소년연맹 육성에 관한 법률"
  | .koreanStudies => "한국학중앙연구원 육성법"
  | .seaScouts => "한국해양소년단연맹 육성에 관한 법률"
  | .museumComplex => "행정중심복합도시 국립박물관단지 운영 및 지원에 관한 법률"
  | .confucianProperty => "향교재산법"
  | .corporalPromotion => "30개월 이상 복무한 상등병 만기전역자의 특별진급을 위한 특별법"
  | .warRemains => "6ㆍ25 전사자유해의 발굴 등에 관한 법률"
  | .warDecorations => "6ㆍ25전쟁 무공훈장 수여 등에 관한 법률"
  | .airForceSchool => "공군항공과학고등학교 설치법"
  | .veteransGroups => "국가유공자 등 단체 설립에 관한 법률"
  | .nationalCemeteries => "국립묘지의 설치 및 운영에 관한 법률"
  | .defenseReform => "국방개혁에 관한 법률"
  | .defenseScience => "국방과학연구소법"
  | .defenseUniversity => "국방대학교 설치법"
  | .defenseInformation => "국방정보화 기반조성 및 국방정보자원관리에 관한 법률"
  | .defenseScienceAcademy => "국방첨단과학기술사관학교 설치법"
  | .airbaseRelocation => "군 공항 이전 및 지원에 관한 특별법"
  | .militaryMedicine => "군보건의료에 관한 법률"
  | .militaryBases => "군사기지 및 군사시설 보호법"
  | .militaryCourts => "군사법원법"
  | .militarySupplies => "군수품관리법"
  | .militaryCorrections => "군에서의 형의 집행 및 군수용자의 처우에 관한 법률"
  | .militaryGoodsCrimes => "군용물 등 범죄에 관한 특별조치법"
  | .militaryNoise => "군용비행장ㆍ군사격장 소음 방지 및 피해 보상에 관한 법률"
  | .militaryTelecom => "군용전기통신법"
  | .aircraftCertification => "군용항공기 비행안전성 인증에 관한 법률"
  | .militaryAircraft => "군용항공기 운용 등에 관한 법률"
  | .serviceCompensation => "군인 재해보상법"
  | .militaryPersonnel => "군인사법"
  | .militaryPension => "군인연금법"
  | .sofaCivil => "대한민국과 아메리카합중국 간의 상호방위조약 제4조에 의한 시설과 구역 및 대한민국에서의 합중국 군대의 지위에 관한 협정의 시행에 관한 민사특별법"
  | .sofaCriminal => "대한민국과 아메리카합중국 간의 상호방위조약 제4조에 의한 시설과 구역 및 대한민국에서의 합중국 군대의 지위에 관한 협정의 시행에 관한 형사특별법"
  | .sofaProperty => "대한민국과 아메리카합중국 간의 상호방위조약 제4조에 의한 시설과 구역 및 대한민국에서의 합중국 군대의 지위에 관한 협정의 시행에 따른 국가 및 지방자치단체의 재산의 관리와 처분에 관한 법률"
  | .sofaCustoms => "대한민국과 아메리카합중국 간의 상호방위조약 제4조에 의한 시설과 구역 및 대한민국에서의 합중국군대의 지위에 관한 협정의 실시에 따른 관세법 등의 임시특례에 관한 법률"
  | .veteransAssociation => "대한민국재향군인회법"
  | .civilMilitaryTechnology => "민ㆍ군기술협력사업 촉진법"
  | .defenseWaters => "방어해면법"
  | .defenseIndustry => "방위산업 발전 및 지원에 관한 법률"
  | .defenseTechnologyProtection => "방위산업기술 보호법"
  | .veteransFund => "보훈기금법"
  | .emergencyPreparedness => "비상대비에 관한 법률"
  | .militaryAcademies => "사관학교 설치법"
  | .reserves => "예비군법"
  | .thirdArmyAcademy => "육군3사관학교 설치법"
  | .repatriation => "재일교포 북송저지 특수임무수행자 보상에 관한 법률"
  | .posthumousPromotion => "전사ㆍ순직한 진급예정자의 진급에 관한 특별법"
  | .warMemorial => "전쟁기념사업회법"
  | .secondYeonpyeong => "제2연평해전 전사자 보상에 관한 특별법"
  | .usFacilities => "주한미군 공여구역주변지역 등 지원 특별법"
  | .conventionalWeapons => "지뢰 등 특정 재래식무기 사용 및 이전의 규제에 관한 법률"
  | .demining => "지뢰의 제거 등 지뢰대응활동에 관한 법률"
  | .requisition => "징발법"
  | .requisitionProperty => "징발재산 정리에 관한 특별조치법"
  | .cheonan => "천안함 피격사건 피해구제 및 지원 등을 위한 특별법"
  | .integratedDefense => "통합방위법"
  | .specialMissionCompensation => "특수임무수행자 보상에 관한 법률"
  | .specialMissionMerit => "특수임무유공자 예우 및 단체설립에 관한 법률"
  | .defenseInstitute => "한국국방연구원법"
  | .livestockTraceability => "가축 및 축산물 이력관리에 관한 법률"
  | .animalInfections => "가축전염병 예방법"
  | .reclaimedFarms => "간척지의 농어업적 이용 및 관리에 관한 법률"
  | .insectIndustry => "곤충산업의 육성 및 지원에 관한 법률"
  | .farmSupplies => "공급망 위험 대응을 위한 필수농자재등 지원에 관한 법률"
  | .ornamentalFish => "관상어산업의 육성 및 지원에 관한 법률"
  | .agricultureMuseum => "국립농업박물관법"
  | .nationalForests => "국유림의 경영 및 관리에 관한 법률"
  | .ruralReturn => "귀농어ㆍ귀촌 활성화 및 지원에 관한 법률"
  | .sericulture => "기능성 양잠산업 육성 및 지원에 관한 법률"
  | .laver => "김산업의 육성 및 지원에 관한 법률"
  | .kimchi => "김치산업 진흥법"
  | .dairy => "낙농진흥법"
  | .angling => "낚시 관리 및 육성법"
  | .cageAquaculture => "내수면 가두리양식어업 면허기간 연장불허에 따른 손실보상에 관한 특별법"
  | .inlandFishery => "내수면어업법"
  | .agriFoodFunds => "농림수산식품투자조합 결성 및 운용에 관한 법률"
  | .agriFoodScience => "농림식품과학기술 육성법"
  | .farmDistribution => "농수산물 유통 및 가격안정에 관한 법률"
  | .farmQuality => "농수산물 품질관리법"
  | .farmCheckoff => "농수산자조금의 조성 및 운용에 관한 법률"
  | .pesticides => "농약관리법"
  | .farmBusinesses => "농어업경영체 육성 및 지원에 관한 법률"
  | .farmerDebt => "농어업인 부채경감에 관한 특별조치법"
  | .ruralLife => "농어업인 삶의 질 향상 및 농어촌지역 개발촉진에 관한 특별법"
  | .farmDisasters => "농어업재해대책법"
  | .farmInsurance => "농어업재해보험법"
  | .ruralElectricity => "농어촌 전기공급사업 촉진법"
  | .ruralHousing => "농어촌마을 주거환경 개선 및 리모델링 촉진을 위한 특별법"
  | .ruralDevelopment => "농어촌정비법"
  | .directPayments => "농업ㆍ농촌 공익기능 증진 직접지불제도 운영에 관한 법률"
  | .farmMachinery => "농업기계화 촉진법"
  | .agriculturalBioresources => "농업생명자원의 보존ㆍ관리 및 이용에 관한 법률"
  | .farmInfrastructure => "농업생산기반시설 및 주변지역 활용에 관한 특별법"
  | .offFarmIncome => "농업인등의 농외소득 활동 지원에 관한 법률"
  | .farmCooperatives => "농업협동조합법"
  | .farmRestructuring => "농업협동조합의 구조개선에 관한 법률"
  | .ruralServices => "농촌 지역 공동체 기반 경제ㆍ사회 서비스 활성화에 관한 법률"
  | .ruralSpace => "농촌공간 재구조화 및 재생지원에 관한 법률"
  | .ruralConvergence => "농촌융복합산업 육성 및 지원에 관한 법률"
  | .ruralExtension => "농촌진흥법"
  | .urbanFarming => "도시농업의 육성 및 지원에 관한 법률"
  | .ruralExchange => "도시와 농어촌 간의 교류촉진에 관한 법률"
  | .horses => "말산업 육성법"
  | .borderForests => "민간인 통제선 이북지역의 산지관리에 관한 특별법"
  | .wheat => "밀산업 육성법"
  | .seaDikes => "방조제 관리법"
  | .fertilizers => "비료관리법"
  | .feed => "사료관리법"
  | .forestEducation => "산림교육의 활성화에 관한 법률"
  | .forestTechnology => "산림기술 진흥 및 관리에 관한 법률"
  | .forestRecreation => "산림문화ㆍ휴양에 관한 법률"
  | .forestCooperatives => "산림조합법"
  | .forestRestructuring => "산림조합의 구조개선에 관한 법률"
  | .mountainLand => "산지관리법"
  | .salt => "소금산업 진흥법"
  | .pineWilt => "소나무재선충병 방제특별법"
  | .arboreta => "수목원ㆍ정원의 조성 및 진흥에 관한 법률"
  | .fisheriesResearch => "수산과학기술진흥을 위한 시험연구 등에 관한 법률"
  | .seafoodDistribution => "수산물 유통의 관리 및 지원에 관한 법률"
  | .fishByproducts => "수산부산물 재활용 촉진에 관한 법률"
  | .fishFood => "수산식품산업의 육성 및 지원에 관한 법률"
  | .fisheriesPayments => "수산업ㆍ어촌 공익기능 증진을 위한 직접지불제도 운영에 관한 법률"
  | .fisheriesAct => "수산업법"
  | .fishCooperatives => "수산업협동조합법"
  | .fishRestructuring => "수산업협동조합의 부실예방 및 구조개선에 관한 법률"
  | .fishResources => "수산자원관리법"
  | .fishSeeds => "수산종자산업육성법"
  | .smartFarming => "스마트농업 육성 및 지원에 관한 법률"
  | .plantQuarantine => "식물방역법"
  | .plantVarieties => "식물신품종 보호법"
  | .foodIndustry => "식품산업진흥법"
  | .riceProcessing => "쌀가공산업 육성 및 쌀 이용 촉진에 관한 법률"
  | .grain => "양곡관리법"
  | .apiculture => "양봉산업의 육성 및 지원에 관한 법률"
  | .aquaculture => "양식산업발전법"
  | .fishingSafety => "어선안전조업 및 어선원의 안전ㆍ보건 증진 등에 관한 법률"
  | .fishingProtection => "어업자원보호법"
  | .fishingGrounds => "어장관리법"
  | .fishingVillages => "어촌ㆍ어항법"
  | .villageSpecialization => "어촌특화발전 지원 특별법"
  | .coastalFishery => "연근해어업의 구조개선 및 지원에 관한 법률"
  | .saltCooperative => "염업조합법"
  | .tobaccoCooperatives => "엽연초생산협동조합법"
  | .agrivoltaics => "영농형 태양광 발전사업의 활성화 및 지원에 관한 법률"
  | .restaurants => "외식산업 진흥법"
  | .distantWater => "원양산업발전법"
  | .ginseng => "인삼산업법"
  | .forestryPromotion => "임업 및 산촌 진흥촉진에 관한 법률"
  | .forestPayments => "임업ㆍ산림 공익기능 증진을 위한 직접지불제도 운영에 관한 법률"
  | .tradeAdjustment => "자유무역협정 체결에 따른 농어업인 등의 지원에 관한 특별법"
  | .voluntaryFisheries => "자율관리어업 육성 및 지원에 관한 법률"
  | .bullfighting => "전통 소싸움경기에 관한 법률"
  | .traditionalLiquor => "전통주 등의 산업진흥에 관한 법률"
  | .seeds => "종자산업법"
  | .regionalFarmProjects => "지역농림어업 발전사업 협력 촉진에 관한 법률"
  | .localFood => "지역농산물 이용촉진 등 농산물 직거래 활성화에 관한 법률"
  | .specialtyCrops => "지역특화작목 연구개발 및 육성에 관한 법률"
  | .tea => "차산업 발전 및 차문화 진흥에 관한 법률"
  | .forestGuards => "청원산림보호직원 배치에 관한 법률"
  | .grassland => "초지법"
  | .livestockIntegration => "축산계열화사업에 관한 법률"
  | .livestock => "축산법"
  | .livestockCheckoff => "축산자조금의 조성 및 운용에 관한 법률"
  | .healingFarms => "치유농업 연구개발 및 육성에 관한 법률"
  | .organicFarming => "친환경농어업 육성 및 유기식품 등의 관리ㆍ지원에 관한 법률"
  | .beefTransition => "탄소중립에 따른 한우산업 전환 및 지원에 관한 법률"
  | .foodTech => "푸드테크산업 육성에 관한 법률"
  | .fourH => "한국4에이치활동 지원법"
  | .agricultureCollege => "한국농수산대학교 설치법"
  | .agriTrade => "한국농수산식품유통공사법"
  | .ruralCorporation => "한국농어촌공사 및 농지관리기금법"
  | .racingAuthority => "한국마사회법"
  | .jindoDogs => "한국진도개 보호ㆍ육성법"
  | .koreanFood => "한식진흥법"
  | .overseasFarming => "해외농업ㆍ산림자원 개발협력법"
  | .floriculture => "화훼산업 발전 및 화훼문화 진흥에 관한 법률"
  | .nextFarmers => "후계농어업인 및 청년농어업인 육성ㆍ지원에 관한 법률"
  | .judicialQuota => "각급 법원 판사 정원법"
  | .courtDistricts => "각급 법원의 설치와 관할구역에 관한 법률"
  | .prosecutorPay => "검사의 보수에 관한 법률"
  | .prosecutorQuota => "검사정원법"
  | .airForceInquiry => "공군 20전투비행단 이예람 중사 사망 사건 관련 군 내 성폭력 및 2차 피해 등의 진상규명을 위한 특별검사 임명 등에 관한 법률"
  | .terrorFinancing => "공중 등 협박목적 및 대량살상무기확산을 위한 자금조달행위의 금지에 관한 법률"
  | .kimInquiry => "김건희와 명태균ㆍ건진법사 관련 국정농단 및 불법 선거 개입 사건 등 진상규명을 위한 특별검사 임명 등에 관한 법률"
  | .insurrectionProcedure => "내란ㆍ외환ㆍ반란 범죄 등의 형사절차에 관한 특례법"
  | .commentInquiry => "드루킹의 인터넷상 불법 댓글 조작 사건과 관련된 진상규명을 위한 특별검사의 임명 등에 관한 법률"
  | .confiscatedGoods => "몰수금품 등 처리에 관한 임시특례법"
  | .choiInquiry => "박근혜 정부의 최순실 등 민간인에 의한 국정농단 의혹 사건 규명을 위한 특별검사의 임명 등에 관한 법률"
  | .temporaryFines => "벌금 등 임시조치법"
  | .victimFund => "범죄피해자보호기금법"
  | .judgeDiscipline => "법관징계법"
  | .courtDisasters => "법원재난에 기인한 민형사사건 임시조치법"
  | .nonprofitOfficers => "비영리법인의 임원 처벌에 관한 법률"
  | .judicialPolice => "사법경찰관리의 직무를 수행할 자와 그 직무범위에 관한 법률"
  | .commercialEnactment => "상법시행법"
  | .maritimeCrimes => "선박 및 해상구조물에 대한 위해행위의 처벌 등에 관한 법률"
  | .marineInquiry => "순직 해병 수사 방해 및 사건 은폐 등의 진상규명을 위한 특별검사의 임명 등에 관한 법률"
  | .accidentalFire => "실화책임에 관한 법률"
  | .foreignCounsel => "외국법자문사법"
  | .foreignSignatures => "외국인의 서명날인에 관한 법률"
  | .spaceDamages => "우주손해배상법"
  | .insurrectionInquiry => "윤석열 전 대통령 등에 의한 내란ㆍ외환 행위의 진상규명을 위한 특별검사 임명 등에 관한 법률"
  | .investigationInquiry => "윤석열 정권 검찰청, 국가정보원, 감사원 등 국가기관의 조작수사ㆍ조작기소 등 의혹의 진상규명을 위한 특별검사 임명 등에 관한 법률"
  | .combinedInquiry => "윤석열ㆍ김건희에 의한 내란ㆍ외환 및 국정농단 행위의 진상규명을 위한 특별검사 임명 등에 관한 법률"
  | .courtStampExceptions => "인지 첩부·첨부 및 공탁 제공에 관한 특례법"
  | .governmentCounsel => "정부법무공단법"
  | .ballotInquiry => "제9회 전국동시지방선거 투표용지 부족 사태 등 국민참정권 침해 의혹 진상규명을 위한 특별검사의 임명 등에 관한 법률"
  | .arbitrationIndustry => "중재산업 진흥에 관한 법률"
  | .insolvency => "채무자 회생 및 파산에 관한 법률"
  | .lawInstitute => "한국법학원 육성법"
  | .constitutionalCrimes => "헌정질서 파괴범죄의 공소시효 등에 관한 특례법"
  | .corrections => "형의 집행 및 수용자의 처우에 관한 법률"
  | .gangwon => "강원특별자치도 설치 및 미래산업글로벌도시 조성을 위한 특별법"
  | .gunwi => "경상북도와 대구광역시 간 관할구역 변경에 관한 법률"
  | .freeEconomicZones => "경제자유구역의 지정 및 운영에 관한 특별법"
  | .gwangjuAirbase => "광주 군 공항 이전 및 종전부지 개발 등에 관한 특별법"
  | .regulationZones => "규제자유특구 및 지역특화발전특구에 관한 규제특례법"
  | .enterpriseCities => "기업도시개발 특별법"
  | .industrialRevival => "노후거점산업단지의 활력증진 및 경쟁력강화를 위한 특별법"
  | .convergenceZones => "도심융합특구 조성 및 육성에 관한 특별법"
  | .provincialRelocation => "도청이전을 위한 도시건설 및 지원에 관한 특별법"
  | .dokdo => "독도의 지속가능한 이용에 관한 법률"
  | .coastalDevelopment => "동ㆍ서ㆍ남해안 및 내륙권 발전 특별법"
  | .busanMaritime => "부산 해양수도 이전기관 지원에 관한 특별법"
  | .saemangeum => "새만금사업 추진 및 지원에 관한 특별법"
  | .coalTransition => "석탄산업전환지역 개발 지원에 관한 특별법"
  | .sejong => "세종특별자치시 설치 등에 관한 특별법"
  | .remoteIslands => "울릉도ㆍ흑산도 등 국토외곽 먼섬 지원 특별법"
  | .ulsan => "울산광역시설치등에관한법률"
  | .michuhol => "인천광역시 남구 명칭 변경에 관한 법률"
  | .seoguName => "인천광역시 서구 명칭 변경에 관한 법률"
  | .incheonDistricts => "인천광역시 제물포구ㆍ영종구 및 검단구 설치 등에 관한 법률"
  | .jeonnamGwangju => "전남광주통합특별시 설치를 위한 특별법"
  | .jeonbuk => "전북특별자치도 설치 및 글로벌생명경제도시 조성을 위한 특별법"
  | .borderRegions => "접경지역 지원 특별법"
  | .jeju => "제주특별자치도 설치 및 국제자유도시 조성을 위한 특별법"
  | .pyeongtaek => "주한미군기지 이전에 따른 평택시 등의 지원 등에 관한 특별법"
  | .centralInland => "중부내륙연계발전지역 지원에 관한 특별법"
  | .decentralization => "지방자치분권 및 균형성장에 관한 특별법"
  | .regionalDevelopment => "지역 개발 및 지원에 관한 법률"
  | .regionalIndustryCrisis => "지역 산업위기 대응 및 지역경제 회복을 위한 특별법"
  | .cheongju => "충청북도 청주시 설치 및 지원특례에 관한 법률"
  | .peaceZones => "평화경제특별구역의 지정 및 운영에 관한 법률"
  | .forestCarbonAid => "개발도상국 산림을 통한 온실가스 배출 감축 및 탄소 축적 증진 지원에 관한 법률"
  | .wildfireRelief => "경북ㆍ경남ㆍ울산 초대형산불 피해구제 및 지원 등을 위한 특별법"
  | .highPressureGas => "고압가스 안전관리법"
  | .publicWasteFacilities => "공공폐자원관리시설의 설치ㆍ운영 및 주민지원 등에 관한 특별법"
  | .mineRemediation => "광산피해의 방지 및 복구에 관한 법률"
  | .parkService => "국립공원공단법"
  | .ecologyInstitute => "국립생태원의 설립 및 운영에 관한 법률"
  | .geumRiver => "금강수계 물관리 및 주민지원 등에 관한 법률"
  | .steepSlopes => "급경사지 재해예방에 관한 법률"
  | .meteorology => "기상법"
  | .climateObservation => "기후ㆍ기후변화 감시 및 예측 등에 관한 법률"
  | .nakdongRiver => "낙동강수계 물관리 및 주민지원 등에 관한 법률"
  | .climateFund => "녹색기후기금의 운영지원에 관한 법률"
  | .greenClusters => "녹색융합클러스터의 조성 및 육성에 관한 법률"
  | .damConservation => "댐 주변지역 친환경 보전 및 활용에 관한 특별법"
  | .dams => "댐건설ㆍ관리 및 주변지역지원 등에 관한 법률"
  | .islandEcosystems => "독도 등 도서지역의 생태계 보전에 관한 특별법"
  | .waterIndustry => "물관리기술 발전 및 물산업 진흥에 관한 법률"
  | .waterCycle => "물순환 촉진 및 지원에 관한 법률"
  | .shootingSafety => "사격 및 사격장 안전관리에 관한 법률"
  | .biologicalInstitutes => "생물자원관의 설립 및 운영에 관한 법률"
  | .naturalRadiation => "생활주변방사선 안전관리법"
  | .biocides => "생활화학제품 및 살생물제의 안전관리에 관한 법률"
  | .asbestosSafety => "석면안전관리법"
  | .fireIndustry => "소방산업의 진흥에 관한 법률"
  | .landfillCorporation => "수도권매립지관리공사의 설립 및 운영 등에 관한 법률"
  | .waterResources => "수자원의 조사ㆍ계획 및 관리에 관한 법률"
  | .liquefiedGas => "액화석유가스의 안전관리 및 사업법"
  | .wildlife => "야생생물 보호 및 관리에 관한 법률"
  | .yeongsanRiver => "영산강ㆍ섬진강수계 물관리 및 주민지원 등에 관한 법률"
  | .emissionsTrading => "온실가스 배출권의 할당 및 거래에 관한 법률"
  | .hotSprings => "온천법"
  | .nuclearProtection => "원자력시설 등의 방호 및 방사능 방재 대책법"
  | .nuclearDisclosure => "원자력안전 정보공개 및 소통에 관한 법률"
  | .biogas => "유기성 폐자원을 활용한 바이오가스의 생산 및 이용 촉진법"
  | .modifiedOrganisms => "유전자변형생물체의 국가간 이동 등에 관한 법률"
  | .geneticResources => "유전자원의 접근ㆍ이용 및 이익 공유에 관한 법률"
  | .carbonCapture => "이산화탄소 포집ㆍ수송ㆍ저장 및 활용에 관한 법률"
  | .recycling => "자원의 절약과 재활용촉진에 관한 법률"
  | .disasterResources => "재난관리자원의 관리 등에 관한 법률"
  | .disasterCommunications => "재난안전통신망법"
  | .businessContinuity => "재해경감을 위한 기업의 자율활동 지원에 관한 법률"
  | .disasterZones => "재해위험 개선사업 및 이주대책에 관한 특별법"
  | .reservoirSafety => "저수지ㆍ댐의 안전관리 및 재해예방에 관한 법률"
  | .electronicRecycling => "전기ㆍ전자제품 및 자동차의 자원순환에 관한 법률"
  | .wasteHostRegion => "중ㆍ저준위 방사성폐기물 처분시설의 유치지역지원에 관한 특별법"
  | .seismicMonitoring => "지진ㆍ지진해일ㆍ화산의 관측 및 경보에 관한 법률"
  | .highRise => "초고층 및 지하연계 복합건축물 재난관리에 관한 특별법"
  | .carbonSinks => "탄소흡수원 유지 및 증진에 관한 법률"
  | .soil => "토양환경보전법"
  | .wasteShipments => "폐기물의 국가 간 이동 및 그 처리에 관한 법률"
  | .wasteFacilities => "폐기물처리시설 설치촉진 및 주변지역지원 등에 관한 법률"
  | .pohang => "포항지진의 진상조사 및 피해구제 등을 위한 특별법"
  | .hanRiver => "한강수계 상수원수질개선 및 주민지원 등에 관한 법률"
  | .waterCorporation => "한국수자원공사법"
  | .nuclearInstitute => "한국원자력안전기술원법"
  | .environmentalTechnologyAgency => "한국환경산업기술원법"
  | .weaponsControl => "화학무기ㆍ생물무기의 금지와 특정화학물질ㆍ생물작용제 등의 제조ㆍ수출입 규제 등에 관한 법률"
  | .environmentCosts => "환경개선비용 부담법"
  | .environmentalEducation => "환경교육의 활성화 및 지원에 관한 법률"
  | .environmentalIndustry => "환경기술 및 환경산업 지원법"
  | .environmentalCrimes => "환경범죄 등의 단속 및 가중처벌에 관한 법률"
  | .environmentalTesting => "환경분야 시험ㆍ검사 등에 관한 법률"
  | .pollutionFacilities => "환경오염시설의 통합관리에 관한 법률"
  | .greenIndustry => "환경친화적 산업구조로의 전환촉진에 관한 법률"
  | .greenbelts => "개발제한구역의 지정 및 관리에 관한 특별조치법"
  | .aggregates => "골재채취법"
  | .spatialSurvey => "공간정보의 구축 및 관리 등에 관한 법률"
  | .publicHousing => "공공주택 특별법"
  | .landBank => "공공토지의 비축에 관한 법률"
  | .abandonedBuildings => "공사중단 장기방치 건축물의 정비 등에 관한 특별조치법"
  | .publicRegistration => "국ㆍ공유 부동산의 등기 촉탁에 관한 법률"
  | .mobilizedLand => "국가보위에 관한 특별조치법 제5조제4항에 의한 동원대상지역 내의 토지의 수용ㆍ사용에 관한 특별조치령에 의하여 수용ㆍ사용된 토지의 정리에 관한 특별조치법"
  | .escheat => "국가에 귀속하는 상속재산 이전에 관한 법률"
  | .landPlanning => "국토의 계획 및 이용에 관한 법률"
  | .vestedProperty => "귀속재산처리법"
  | .mechanicalSystems => "기계설비법"
  | .plannedCityRenewal => "노후계획도시 정비 및 지원에 관한 특별법"
  | .urbanIndustry => "도시 공업지역의 관리 및 활성화에 관한 특별법"
  | .urbanRegeneration => "도시재생 활성화 및 지원에 관한 특별법"
  | .urbanComplexes => "도심 복합개발 지원에 관한 법률"
  | .vacantHomes => "빈집 및 소규모주택 정비에 관한 특례법"
  | .recoveredLand => "수복지역내소유자미복구토지의복구등록과보존등기등에관한특별조치법"
  | .smartCities => "스마트도시 조성 및 산업진흥 등에 관한 법률"
  | .yongsanPark => "용산공원 조성 특별법"
  | .reliefAssets => "원호재산특별처리법"
  | .landscaping => "조경진흥법"
  | .livestockRegistration => "축사의 부동산등기에 관한 특례법"
  | .waterfronts => "친수구역 활용에 관한 특별법"
  | .collaborationAssets => "친일반민족행위자 재산의 국가귀속 등에 관한 특별법"
  | .landRegulation => "토지이용규제 기본법"
  | .certainBuildings => "특정건축물 정리에 관한 특별조치법"
  | .hanok => "한옥 등 건축자산의 진흥에 관한 법률"
  | .overseasConstruction => "해외건설 촉진법"
  | .exciseTax => "개별소비세법"
  | .publicFundManagement => "공공자금관리기금법"
  | .publicLoans => "공공차관의 도입 및 관리에 관한 법률"
  | .customs => "관세법"
  | .educationTax => "교육세법"
  | .transportTax => "교통ㆍ에너지ㆍ환경세법"
  | .transportAccount => "교통시설특별회계법"
  | .treasury => "국고금 관리법"
  | .statePropertyExceptions => "국유재산특례제한법"
  | .internationalTax => "국제조세조정에 관한 법률"
  | .ruralAccount => "농어촌구조개선 특별회계법"
  | .ruralTax => "농어촌특별세법"
  | .registryAccount => "등기특별회계법"
  | .futureFund => "미래대응기금 설치 및 운용에 관한 법률"
  | .corporateTax => "법인세법"
  | .lottery => "복권 및 복권기금법"
  | .fireAccount => "소방재정지원 및 시ㆍ도 소방특별회계 설치법"
  | .energyAccount => "에너지 및 자원사업 특별회계법"
  | .budgetExceptions => "예산회계에관한특례법"
  | .postalInsuranceAccount => "우체국보험특별회계법"
  | .stampTax => "인지세법"
  | .importSurcharge => "임시수입부가세법"
  | .tradeTariffs => "자유무역협정의 이행을 위한 관세법의 특례에 관한 법률"
  | .governmentDeposits => "정부보관금에 관한 법률"
  | .taxOffenseProcedure => "조세범 처벌절차법"
  | .taxIncentives => "조세특례제한법"
  | .realEstateTax => "종합부동산세법"
  | .liquorLicenses => "주류 면허 등에 관한 법률"
  | .taipeiTax => "주타이베이 대한민국 대표부와 주한국 타이베이 대표부 간의 소득에 관한 조세의 이중과세 방지와 탈세 예방을 위한 약정의 이행에 관한 법률"
  | .securitiesTaxPayment => "증권에 의한 세입납부에 관한 법률"
  | .localTaxAct => "지방세법"
  | .localTaxIncentives => "지방세특례제한법"
  | .localFunds => "지방자치단체 기금관리기본법"
  | .localAdministrativeCharges => "지방행정제재ㆍ부과금의 징수 등에 관한 법률"
  | .fiscalInformation => "한국재정정보원법"
  | .localFinanceMutual => "한국지방재정공제회법"
  | .kaesong => "개성공업지구 지원에 관한 법률"
  | .publicElections => "공직선거법"
  | .intelligenceStaff => "국가정보원직원법"
  | .referendum => "국민투표법"
  | .interKoreanFund => "남북협력기금법"
  | .nationalFlag => "대한민국국기법"
  | .retiredPolice => "대한민국재향경찰회법"
  | .retiredCorrections => "대한민국재향교정동우회법"
  | .retiredFirefighters => "대한민국재향소방동우회법"
  | .formerLawmakers => "대한민국헌정회 육성법"
  | .peaceCouncil => "민주평화통일자문회의법"
  | .rightLiving => "바르게살기운동조직 육성법"
  | .specialPostOffices => "별정우체국법"
  | .saemaul => "새마을운동조직 육성법"
  | .electionBodies => "세계선거기관협의회 지원에 관한 법률"
  | .calendarEra => "연호에 관한 법률"
  | .diplomats => "외무공무원법"
  | .postalManagement => "우정사업 운영에 관한 특례법"
  | .postalAgencies => "우체국창구업무의 위탁에 관한 법률"
  | .nuclearCommission => "원자력안전위원회의 설치 및 운영에 관한 법률"
  | .auxiliaryPolice => "의무경찰대 설치 및 운영에 관한 법률"
  | .auxiliaryFirefighters => "의무소방대설치법"
  | .volunteerFirefighters => "의용소방대 설치 및 운영에 관한 법률"
  | .northernProvinces => "이북5도 등에 관한 특별조치법"
  | .missionRevenue => "재외공관 수입금 등 직접사용에 관한 법률"
  | .missionProperty => "재외공관용 재산의 취득ㆍ관리 등에 관한 특례법"
  | .localInvestedBodies => "지방자치단체 출자ㆍ출연 기관의 운영에 관한 법률"
  | .localStaffQuota => "지방자치단체에 두는 국가공무원의 정원에 관한 법률"
  | .localOfficers => "지방행정동우회법"
  | .standardTime => "표준시에 관한 법률"
  | .africaFoundation => "한ㆍ아프리카재단법"
  | .koreaFoundation => "한국국제교류재단법"
  | .koica => "한국국제협력단법"
  | .freedomFederation => "한국자유총연맹 육성에 관한 법률"
  | .localAdministrationInstitute => "한국지방행정연구원 육성법"
  | .overseasRelief => "해외긴급구호에 관한 법률"
  | .railCrossings => "건널목 개량촉진법"
  | .constructionMachinery => "건설기계관리법"
  | .publicWaters => "공유수면 관리 및 매립에 관한 법률"
  | .airportFacilities => "공항시설법"
  | .railAuthority => "국가철도공단법"
  | .integratedTransport => "국가통합교통체계효율화법"
  | .marineBioresources => "국립해양생물자원관의 설립 및 운영에 관한 법률"
  | .internationalShips => "국제선박등록법"
  | .aviationCarbon => "국제항공 탄소 배출량 관리에 관한 법률"
  | .piracy => "국제항해선박 등에 대한 해적행위 피해예방에 관한 법률"
  | .maritimeSecurity => "국제항해선박 및 항만시설의 보안에 관한 법률"
  | .transportResearch => "국토교통과학기술 육성법"
  | .tramways => "궤도운송법"
  | .daeguAirport => "대구경북통합신공항 건설을 위한 특별법"
  | .metroTransport => "대도시권 광역교통 관리에 관한 특별법"
  | .pilotage => "도선법"
  | .urbanAirMobility => "도심항공교통 활용 촉진 및 지원에 관한 법률"
  | .marinas => "마리나항만의 조성 및 관리 등에 관한 법률"
  | .mobility => "모빌리티 혁신 및 활성화 지원에 관한 법률"
  | .logistics => "물류정책기본법"
  | .foreignFishing => "배타적 경제수역에서의 외국인어업 등에 대한 주권적 권리의 행사에 관한 법률"
  | .arcticRoute => "북극항로 활용 촉진 및 연관산업 육성에 관한 특별법"
  | .emergencyShipping => "비상사태등에 대비하기 위한 해운 및 항만 기능 유지에 관한 법률"
  | .privateRoads => "사도법"
  | .shipManagement => "선박관리산업발전법"
  | .shipRegistration => "선박등기법"
  | .ships => "선박법"
  | .shipownerLimitation => "선박소유자 등의 책임제한절차에 관한 법률"
  | .portEntry => "선박의 입항 및 출항 등에 관한 법률"
  | .shipInvestment => "선박투자회사법"
  | .ballastWater => "선박평형수(船舶平衡水) 관리법"
  | .leisureCraft => "수상레저기구의 등록 및 검사에 관한 법률"
  | .underwaterRecreation => "수중레저활동의 안전 및 활성화 등에 관한 법률"
  | .fishingVessels => "어선법"
  | .coastline => "연안관리법"
  | .excursionBoats => "유선 및 도선 사업법"
  | .incheonAirport => "인천국제공항공사법"
  | .autonomousShips => "자율운항선박 개발 및 상용화 촉진에 관한 법률"
  | .smartNavigation => "지능형 해상교통정보서비스의 제공 및 이용 활성화에 관한 법률"
  | .railLogistics => "철도물류산업의 육성 및 지원에 관한 법률"
  | .undergroundRail => "철도지하화 및 철도부지 통합개발에 관한 특별법"
  | .cruise => "크루즈산업의 육성 및 지원에 관한 법률"
  | .airportsCorporation => "한국공항공사법"
  | .transportAuthority => "한국교통안전공단법"
  | .expresswayCorporation => "한국도로공사법"
  | .roadAuthority => "한국도로교통공단법"
  | .railCorporation => "한국철도공사법"
  | .oceanInstitute => "한국해양과학기술원법"
  | .maritimeAuthority => "한국해양교통안전공단법"
  | .maritimeTraining => "한국해양수산연수원법"
  | .oceanBusiness => "한국해양진흥공사법"
  | .shippingAssociation => "한국해운조합법"
  | .aviationBusiness => "항공사업법"
  | .aviationInstitute => "항공안전기술원법"
  | .aviationSafety => "항공안전법"
  | .navigationAids => "항로표지법"
  | .portAuthorities => "항만공사법"
  | .portTechnology => "항만기술산업의 육성 및 지원에 관한 법률"
  | .ports => "항만법"
  | .portSafety => "항만안전특별법"
  | .portTransport => "항만운송사업법"
  | .portLabor => "항만인력공급체제의 개편을 위한 지원특별법"
  | .portAir => "항만지역등 대기질 개선에 관한 특별법"
  | .maritimeTraffic => "해상교통안전법"
  | .offshoreWind => "해상풍력 보급 촉진 및 산업 육성에 관한 특별법"
  | .beaches => "해수욕장의 이용 및 관리에 관한 법률"
  | .coastGuardEquipment => "해양경찰장비 도입 및 관리에 관한 법률"
  | .marineSpace => "해양공간계획 및 관리에 관한 법률"
  | .marineResearch => "해양과학조사법"
  | .oceanEducation => "해양교육 및 해양문화의 활성화에 관한 법률"
  | .marineTourism => "해양레저관광진흥법"
  | .marineAccidents => "해양사고의 조사 및 심판에 관한 법률"
  | .marineClusters => "해양산업클러스터의 지정 및 육성 등에 관한 특별법"
  | .marineEcosystems => "해양생태계의 보전 및 관리에 관한 법률"
  | .marineTechnology => "해양수산과학기술 육성법"
  | .marineLifeResources => "해양수산생명자원의 확보ㆍ관리 및 이용 등에 관한 법률"
  | .deepWater => "해양심층수의 개발 및 관리에 관한 법률"
  | .marineImpact => "해양이용영향평가법"
  | .marineRescue => "해양재난구조대의 설치 및 운영에 관한 법률"
  | .hydrography => "해양조사와 해양정보 활용에 관한 법률"
  | .marineHealing => "해양치유자원의 관리 및 활용에 관한 법률"
  | .marineConservation => "해양환경 보전 및 활용에 관한 법률"
  | .marineEnvironment => "해양환경관리법"
  | .shipping => "해운법"
  | .seabedMining => "해저광물자원 개발법"
  | .hebeiSpirit => "허베이 스피리트호 유류오염사고 피해주민의 지원 및 해양환경의 복원 등에 관한 특별법"
  | .trucking => "화물자동차 운수사업법"
  | .greenShips => "환경친화적 선박의 개발 및 보급 촉진에 관한 법률"
  | .greenCars => "환경친화적 자동차의 개발 및 보급 촉진에 관한 법률"
  | .prisonGuardCompensation => "경비교도대 폐지에 따른 보상 등에 관한 법률"
  | .insuranceNotification => "고용보험ㆍ산업재해보상보험의 보험관계 성립신고 등의 촉진을 위한 특별조치법"
  | .officialCompensation => "공무원 재해보상법"
  | .officialPension => "공무원연금법"
  | .cooperationPersonnel => "국제협력요원 제도 폐지에 따른 순직 심사 등에 관한 법률"
  | .laborDay => "노동절 제정에 관한 법률"
  | .retirementPlanning => "노후준비 지원법"
  | .privateSchoolPension => "사립학교교직원 연금법"
  | .socialBenefits => "사회보장급여의 이용ㆍ제공 및 수급권자 발굴에 관한 법률"
  | .assistiveDevices => "장애인ㆍ노인 등을 위한 보조기기 지원 및 활용촉진에 관한 법률"
  | .accessibility => "장애인ㆍ노인ㆍ임산부 등의 편의증진 보장에 관한 법률"
  | .disabilityPurchasing => "중증장애인생산품 우선구매 특별법"
  | .germanWorkers => "파독 광부ㆍ간호사ㆍ간호조무사에 대한 지원 및 기념사업에 관한 법률"
  | .safetyAgency => "한국산업안전보건공단법"
  | .privatization => "공기업의 경영구조개선 및 민영화에 관한 법률"
  | .scienceInstitutes => "과학기술분야 정부출연연구기관 등의 설립ㆍ운영 및 육성에 관한 법률"
  | .distinguishedScientists => "과학기술유공자 예우 및 지원에 관한 법률"
  | .mining => "광업법"
  | .powerGrid => "국가기간 전력망 확충 특별법"
  | .researchInnovation => "국가연구개발혁신법"
  | .resourceSecurity => "국가자원안보 특별법"
  | .scienceBelt => "국제과학비즈니스벨트 조성 및 지원에 관한 특별법"
  | .conventions => "국제회의산업 육성에 관한 법률"
  | .polarActivities => "극지활동 진흥법"
  | .businessRevitalization => "기업 활력 제고를 위한 특별법"
  | .businessDeregulation => "기업활동 규제완화에 관한 특별조치법"
  | .nanotechnology => "나노기술개발 촉진법"
  | .businessCooperation => "대ㆍ중소기업 상생협력 촉진에 관한 법률"
  | .coalCorporation => "대한석탄공사법"
  | .accelerators => "대형가속기 구축 및 지원에 관한 법률"
  | .urbanGas => "도시가스사업법"
  | .autoComponents => "미래자동차 부품산업의 전환촉진 및 생태계 육성에 관한 특별법"
  | .semiconductors => "반도체산업 경쟁력 강화 및 지원에 관한 특별법"
  | .plantNeighbors => "발전소주변지역 지원에 관한 법률"
  | .radiationUse => "방사선 및 방사성동위원소 이용진흥법"
  | .broadcastAds => "방송광고판매대행 등에 관한 법률"
  | .nondestructiveTesting => "비파괴검사기술의 진흥 및 관리에 관한 법률"
  | .technologyParks => "산업기술단지 지원에 관한 특례법"
  | .researchAssociations => "산업기술연구조합 육성법"
  | .industrialConvergence => "산업융합 촉진법"
  | .industrialPropertyData => "산업재산 정보의 관리 및 활용 촉진에 관한 법률"
  | .industrialClusters => "산업집적활성화 및 공장설립에 관한 법률"
  | .chambers => "상공회의소법"
  | .biotechnology => "생명공학육성법"
  | .researchBioresources => "생명연구자원의 확보ㆍ관리 및 활용에 관한 법률"
  | .petroleum => "석유 및 석유대체연료 사업법"
  | .petrochemicals => "석유화학산업의 경쟁력 강화 및 지원에 관한 특별법"
  | .stoneIndustry => "석재산업 진흥에 관한 법률"
  | .coalIndustry => "석탄산업법"
  | .worldTrade => "세계무역기구협정의 이행에 관한 특별법"
  | .industrialMaterials => "소재ㆍ부품ㆍ장비산업 경쟁력 강화 및 공급망 안정화를 위한 특별조치법"
  | .modularReactors => "소형모듈원자로 개발 촉진 및 지원에 관한 특별법"
  | .transmissionNeighbors => "송ㆍ변전설비 주변지역의 보상 및 지원에 관한 법률"
  | .hydrogen => "수소경제 육성 및 수소 안전관리에 관한 법률"
  | .elevatorIndustry => "승강기산업 진흥법"
  | .quantum => "양자과학기술 및 양자산업 육성에 관한 법률"
  | .energyClusters => "에너지산업융복합단지의 지정 및 육성에 관한 특별법"
  | .energyEfficiency => "에너지이용 합리화법"
  | .engineeringIndustry => "엔지니어링산업 진흥법"
  | .womenScientists => "여성과학기술인 육성 및 지원에 관한 법률"
  | .researchZones => "연구개발특구의 육성에 관한 특별법"
  | .outdoorAds => "옥외광고물 등의 관리와 옥외광고산업 진흥에 관한 법률"
  | .spaceDevelopment => "우주개발 진흥법"
  | .nuclearPromotion => "원자력 진흥법"
  | .nuclearOperators => "원전비리 방지를 위한 원자력발전사업자등의 관리ㆍ감독에 관한 법률"
  | .retail => "유통산업발전법"
  | .freeTradeZones => "자유무역지역의 지정 및 운영에 관한 법률"
  | .renewableEnergy => "재생에너지 개발ㆍ이용ㆍ보급 촉진법"
  | .conformity => "적합성평가 관리 등에 관한 법률"
  | .electricalMutual => "전기공사공제조합법"
  | .electricalWork => "전기공사업법"
  | .powerTechnology => "전력기술관리법"
  | .powerDevelopment => "전원개발촉진법"
  | .traditionalMarkets => "전통시장 및 상점가 육성을 위한 특별법"
  | .smeConversion => "중소기업 사업전환 촉진에 관한 특별법"
  | .smePurchasing => "중소기업제품 구매촉진 및 판로지원에 관한 법률"
  | .smeCooperatives => "중소기업협동조합법"
  | .smartGrid => "지능형전력망의 구축 및 이용촉진에 관한 법률"
  | .regionalSmes => "지역중소기업 육성 및 혁신촉진 등에 관한 법률"
  | .districtEnergy => "집단에너지사업법"
  | .astronomy => "천문법"
  | .steel => "철강산업 경쟁력 강화 및 탄소중립 전환을 위한 특별법"
  | .advancedTalent => "첨단산업 인재혁신 특별법"
  | .carbonMaterials => "탄소소재 융복합기술 개발 및 기반 조성 지원에 관한 법률"
  | .tradeTreaties => "통상조약의 체결절차 및 이행에 관한 법률"
  | .tradeResponse => "통상환경변화 대응 및 지원 등에 관한 법률"
  | .researchInstitutions => "특정연구기관 육성법"
  | .gasCorporation => "한국가스공사법"
  | .miningAgency => "한국광해광업공단법"
  | .oilCorporation => "한국석유공사법"
  | .researchFoundation => "한국연구재단법"
  | .powerCorporation => "한국전력공사법"
  | .syntheticBiology => "합성생물학 육성법"
  | .aerospaceIndustry => "항공우주산업개발 촉진법"
  | .overseasResources => "해외자원개발 사업법"
  | .returningCompanies => "해외진출기업의 국내복귀 지원에 관한 법률"
  | .fusion => "핵융합에너지 개발진흥법"
  | .jointResearch => "협동연구개발촉진법"
  | .publicFunds => "공적자금관리 특별법"
  | .capitalFlight => "국내재산 도피 방지법"
  | .financialHubs => "금융중심지의 조성과 발전에 관한 법률"
  | .restructuringFunds => "기업구조조정투자회사법"
  | .strategicInvestment => "대한민국과 미합중국 간 전략적투자의 운영 및 관리를 위한 특별법"
  | .privateInfrastructure => "사회기반시설에 대한 민간투자법"
  | .postalGiro => "우편대체법"
  | .postalMoneyOrders => "우편환법"
  | .nuclearIndemnity => "원자력손해배상 보상계약에 관한 법률"
  | .capitalMarkets => "자본시장과 금융투자업에 관한 법률"
  | .assetRevaluation => "자산재평가법"
  | .electronicNotes => "전자어음의 발행 및 유통에 관한 법률"
  | .electronicSecurities => "주식ㆍ사채 등의 전자등록에 관한 법률"
  | .mint => "한국조폐공사법"
  | .nationalMedicalCenter => "국립중앙의료원의 설립 및 운영에 관한 법률"
  | .ruralMedicine => "농어촌 등 보건의료를 위한 특별조치법"
  | .pathogenResources => "병원체자원의 수집ㆍ관리 및 활용 촉진에 관한 법률"
  | .seoulUniversityHospital => "서울대학교병원 설치법"
  | .importedFood => "수입식품안전관리 특별법"
  | .foodTesting => "식품ㆍ의약품분야 시험ㆍ검사 등에 관한 법률"
  | .cardiovascular => "심뇌혈관질환의 예방 및 관리에 관한 법률"
  | .hygieneProducts => "위생용품 관리법"
  | .foreignPatients => "의료 해외진출 및 외국인환자 유치 지원에 관한 법률"
  | .suicidePrevention => "자살예방 및 생명존중문화 조성을 위한 법률"
  | .disabilityHealth => "장애인 건강권 및 의료접근성 보장에 관한 법률"
  | .medicalResidents => "전공의의 수련환경 개선 및 지위 향상을 위한 법률"
  | .covidVaccination => "코로나바이러스감염증-19 예방접종 피해보상 등에 관한 특별법"
  | .foodCertification => "한국식품안전관리인증원의 설립 및 운영에 관한 법률"
  | .atomicBombSurvivors => "한국인 원자폭탄 피해자 지원을 위한 특별법"
  | .hansenVictims => "한센인피해사건의 진상규명 및 피해자 지원 등에 관한 법률"

/-- 같은 본조 아래의 가지번호를 구분한다. 제275조의2는 ⟨275, 2⟩이다. -/
structure Number where
  main : Nat
  sub : Nat := 0
  deriving Repr, DecidableEq, BEq, Inhabited

def Number.label (n : Number) : String :=
  if n == ⟨0, 0⟩ then "본문"  -- 조 번호가 없는 단일 본문을 가리키는 내부 식별자
  else if n.sub == 0 then s!"제{n.main}조" else s!"제{n.main}조의{n.sub}"

def Number.lt (a b : Number) : Bool :=
  a.main < b.main || (a.main == b.main && a.sub < b.sub)

/-- 정족수 계산에 넣는 재적 수, 출석 수, 찬성 수. 상법에서는 산입 제외분을 먼저 뺀다. -/
structure Vote where
  total : Nat
  present : Nat
  yes : Nat
  deriving Repr

abbrev Vote.valid (v : Vote) : Prop :=
  0 < v.total ∧ v.yes ≤ v.present ∧ v.present ≤ v.total

/-- 과반수는 정확히 절반인 경우를 포함하지 않는다. -/
abbrev majority (votes base : Nat) : Prop := base < 2 * votes

/-- '3분의 2 이상'은 등호를 포함한다. 나눗셈의 내림을 피한다. -/
abbrev twoThirds (votes base : Nat) : Prop := 2 * base ≤ 3 * votes

/-- 일 단위 기간의 초일 산입과 말일 연장. 달력 및 공휴일 데이터는 호출자가 제공한다. -/
structure DayRule where
  includeFirst : Bool
  extendClosed : Bool
  deriving DecidableEq, Repr

/-- 시작일을 0으로 센 만료일. 양의 기간에 대해 원래 말일부터 연속된 휴일 수를 입력한다. -/
def DayRule.lastOffset (rule : DayRule) (days consecutiveClosed : Nat) : Nat :=
  (if rule.includeFirst then days - 1 else days) +
    (if rule.extendClosed then consecutiveClosed else 0)

/-- 행위 후에 생긴 법령 변경의 효과를 이전 법과 비교한 결과. -/
inductive Change where
  | unchanged | heavier | lighter | abolished
  deriving Repr, DecidableEq

inductive ApplicableLaw where
  | atAct | later | special
  deriving Repr, DecidableEq

end KoreanLaw
