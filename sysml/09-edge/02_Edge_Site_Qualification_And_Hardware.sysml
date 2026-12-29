package KAFIL_Edge_Site_Qualification {
    private import ScalarValues::String;
    public import KAFIL_Edge_Intelligence_Architecture::*;
    public import KAFIL_Edge_Requirements::*;

    enum def KAFIL_EdgeHardwareProfile {
        enum Gateway;
        enum CpuCompute;
        enum AcceleratorCompute;
        enum HighAvailability;
        enum Disconnected;
    }

    enum def KAFIL_EdgeSiteAcceptanceState {
        enum Proposed;
        enum QualificationPending;
        enum Approved;
        enum Active;
        enum Suspended;
        enum Retired;
    }

    part def KAFIL_EdgeRootOfTrust {
        attribute hardwareRootType : String;
        attribute secureBootStatus : String;
        attribute measuredBootCapability : String;
        attribute deviceKeyProtection : String;
        attribute attestationProfileReference : String;
    }

    part def KAFIL_EdgeComputePlatform {
        attribute cpuArchitecture : String;
        attribute cpuCapacityProfile : String;
        attribute memoryCapacityProfile : String;
        attribute acceleratorProfile : String;
        attribute runtimeCompatibilityProfile : String;
        attribute thermalPowerProfile : String;
    }

    part def KAFIL_EdgeStoragePlatform {
        attribute storageType : String;
        attribute capacityProfile : String;
        attribute enduranceProfile : String;
        attribute encryptionProfile : String;
        attribute redundancyAndRecoveryProfile : String;
    }

    part def KAFIL_EdgeNetworkPlatform {
        attribute sourceZoneReference : String;
        attribute workloadZoneReference : String;
        attribute managementZoneReference : String;
        attribute syncEgressReference : String;
        attribute networkFailureProfile : String;
        attribute trustedTimeReference : String;
    }

    part def KAFIL_EdgeSiteProfile {
        attribute siteId : String;
        attribute siteOwnerReference : String;
        attribute deploymentProfile : KAFIL_EdgeHardwareProfile;
        attribute approvedSourceScope : String;
        attribute approvedDataClasses : String;
        attribute approvedPurposeReferences : String;
        attribute allowedModelReferences : String;
        attribute offlineLeaseProfile : String;
        attribute localRetentionProfile : String;
        attribute recoveryProfile : String;
        attribute supportOwnerReference : String;
        attribute securityReviewReference : String;
        attribute privacyReviewReference : String;
        attribute acceptanceState : KAFIL_EdgeSiteAcceptanceState;
    }

    part def KAFIL_EdgeSiteAcceptanceRecord {
        attribute acceptanceId : String;
        attribute siteId : String;
        attribute hardwareBaselineReference : String;
        attribute softwareBaselineReference : String;
        attribute policyBundleReference : String;
        attribute modelReleaseSetReference : String;
        attribute verificationReportReference : String;
        attribute residualRiskReference : String;
        attribute systemOwnerApprovalReference : String;
        attribute effectiveDate : String;
        attribute reviewDate : String;
    }

    part def KAFIL_QualifiedEdgeSite {
        part siteProfile : KAFIL_EdgeSiteProfile;
        part rootOfTrust : KAFIL_EdgeRootOfTrust;
        part computePlatform : KAFIL_EdgeComputePlatform;
        part storagePlatform : KAFIL_EdgeStoragePlatform;
        part networkPlatform : KAFIL_EdgeNetworkPlatform;
        part edgeNodes[1..*] : KAFIL_EdgeNode;
        part acceptanceRecord : KAFIL_EdgeSiteAcceptanceRecord;
    }

    part def KAFIL_EdgeSiteQualificationSystem {
        part qualifiedSites[0..*] : KAFIL_QualifiedEdgeSite;
    }

    part edgeSiteQualification : KAFIL_EdgeSiteQualificationSystem;
}
