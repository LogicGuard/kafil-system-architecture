package KAFIL_System_Context {
    public import KAFIL_Functional_Architecture::*;
    public import KAFIL_System_Decomposition::*;

    part def KAFILContextActor;
    part def AnalystRole :> KAFILContextActor;
    part def SeniorAnalystRole :> KAFILContextActor;
    part def OperationsOfficerRole :> KAFILContextActor;
    part def DecisionAuthorityRole :> KAFILContextActor;
    part def ObserverAuditorRole :> KAFILContextActor;
    part def PlatformAdministratorRole :> KAFILContextActor;
    part def DefensiveSecurityTesterRole :> KAFILContextActor;

    part def ApprovedDataProvider :> KAFILContextActor;
    part def EnterpriseSystem :> KAFILContextActor;
    part def IdentityProvider :> KAFILContextActor;
    part def AuditAndAssuranceAuthority :> KAFILContextActor;
    part def OnPremInfrastructureBoundary :> KAFILContextActor;

    connection def PlatformContextInteraction {
        end part platform : KAFIL_Platform_Decomposition;
        end part externalActor : KAFILContextActor;
    }

    part def KAFILSystemContext {
        part platform : KAFIL_Platform_Decomposition;

        part analyst : AnalystRole;
        part seniorAnalyst : SeniorAnalystRole;
        part operationsOfficer : OperationsOfficerRole;
        part decisionAuthority : DecisionAuthorityRole;
        part observerAuditor : ObserverAuditorRole;
        part platformAdministrator : PlatformAdministratorRole;
        part defensiveSecurityTester : DefensiveSecurityTesterRole;

        part approvedDataProviders : ApprovedDataProvider;
        part enterpriseSystems : EnterpriseSystem;
        part identityProvider : IdentityProvider;
        part auditAuthority : AuditAndAssuranceAuthority;
        part onPremInfrastructure : OnPremInfrastructureBoundary;

        connection analystAccess : PlatformContextInteraction {
            connect platform to analyst;
        }
        connection seniorAnalystAccess : PlatformContextInteraction {
            connect platform to seniorAnalyst;
        }
        connection operationsAccess : PlatformContextInteraction {
            connect platform to operationsOfficer;
        }
        connection decisionAuthorityAccess : PlatformContextInteraction {
            connect platform to decisionAuthority;
        }
        connection auditAccess : PlatformContextInteraction {
            connect platform to observerAuditor;
        }
        connection administrationAccess : PlatformContextInteraction {
            connect platform to platformAdministrator;
        }
        connection authorizedTestingAccess : PlatformContextInteraction {
            connect platform to defensiveSecurityTester;
        }
        connection approvedIngestion : PlatformContextInteraction {
            connect platform to approvedDataProviders;
        }
        connection enterpriseIntegration : PlatformContextInteraction {
            connect platform to enterpriseSystems;
        }
        connection identityFederation : PlatformContextInteraction {
            connect platform to identityProvider;
        }
        connection assuranceEvidence : PlatformContextInteraction {
            connect platform to auditAuthority;
        }
        connection infrastructureServices : PlatformContextInteraction {
            connect platform to onPremInfrastructure;
        }
    }

    part kafilContext : KAFILSystemContext;
}
