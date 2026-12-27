package KAFIL_Core {
    doc /* Initial structural vocabulary for the KAFIL platform.
       Draft only: validate against the selected SysML v2 textual
       notation implementation before treating this model as normative. */

    item def KAFILDataEnvelope;
    item def KAFILEvidenceEnvelope;
    item def KAFILEventEnvelope;
    item def KAFILCommandEnvelope;

    part def KAFILFunctionalLayer {
        doc /* Abstract functional layer; concrete layers specialize this definition. */
    }

    part def L1_Collection :> KAFILFunctionalLayer;
    part def L2_Fusion :> KAFILFunctionalLayer;
    part def L3_Knowledge :> KAFILFunctionalLayer;
    part def L4_Decision :> KAFILFunctionalLayer;
    part def L5_Planning :> KAFILFunctionalLayer;
    part def L6_Simulation :> KAFILFunctionalLayer;
    part def L7_CommandControl :> KAFILFunctionalLayer;

    part def F0_CommonDataFabric {
        doc /* Horizontal shared data capability; not a sequential layer. */
    }

    part def KAFILSecurityTrust;
    part def KAFILPlatformOperations;
    part def KAFILAIEngineering;
    part def KAFILGovernance;
    part def KAFILIntegration;
    part def KAFILUserExperience;

    part def KAFILPlatform {
        part l1 : L1_Collection;
        part l2 : L2_Fusion;
        part l3 : L3_Knowledge;
        part l4 : L4_Decision;
        part l5 : L5_Planning;
        part l6 : L6_Simulation;
        part l7 : L7_CommandControl;

        part f0 : F0_CommonDataFabric;

        part security : KAFILSecurityTrust;
        part operations : KAFILPlatformOperations;
        part aiEngineering : KAFILAIEngineering;
        part governance : KAFILGovernance;
        part integration : KAFILIntegration;
        part userExperience : KAFILUserExperience;
    }

    part kafil : KAFILPlatform;
}
