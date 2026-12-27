package KAFIL_Application_Architecture {
    public import KAFIL_Functional_Architecture::*;

    // Candidate deployment units only; each requires domain-owner approval.
    // KAFIL-SVC-COL-01 | BC-COL | source modules: M1, M1-A, M1-B, M1-C, M1-I, M1-J, M1-K
    part def KAFIL_SVC_COL_01;

    // KAFIL-SVC-COL-02 | BC-COL | source modules: M1-D, M1-E, M1-F, M1-G, M1-H
    part def KAFIL_SVC_COL_02;

    // KAFIL-SVC-FUS-01 | BC-FUS | source modules: M2-D
    part def KAFIL_SVC_FUS_01;

    // KAFIL-SVC-FUS-02 | BC-FUS | source modules: M2, M2-A, M2-C, M2-E, M2-F
    part def KAFIL_SVC_FUS_02;

    // KAFIL-SVC-FUS-03 | BC-FUS | source modules: M2-B
    part def KAFIL_SVC_FUS_03;

    // KAFIL-SVC-FUS-04 | BC-FUS | source modules: M4, M2-G
    part def KAFIL_SVC_FUS_04;

    // KAFIL-SVC-FUS-05 | BC-FUS | source modules: M2-H
    part def KAFIL_SVC_FUS_05;

    // KAFIL-SVC-KNW-01 | BC-KNW | source modules: M3-A, M3-B, M3-J
    part def KAFIL_SVC_KNW_01;

    // KAFIL-SVC-KNW-02 | BC-KNW | source modules: M3-C, M3-D, M3-I
    part def KAFIL_SVC_KNW_02;

    // KAFIL-SVC-KNW-03 | BC-KNW | source modules: M3-E, M3-F, M3-G, M3-H
    part def KAFIL_SVC_KNW_03;

    // KAFIL-SVC-DEC-01 | BC-DEC | source modules: M7, M4-G
    part def KAFIL_SVC_DEC_01;

    // KAFIL-SVC-DEC-02 | BC-DEC | source modules: M5, M4-A, M4-B, M4-C, M4-E
    part def KAFIL_SVC_DEC_02;

    // KAFIL-SVC-DEC-03 | BC-DEC | source modules: M4-D
    part def KAFIL_SVC_DEC_03;

    // KAFIL-SVC-DEC-04 | BC-DEC | source modules: M4-F
    part def KAFIL_SVC_DEC_04;

    // KAFIL-SVC-PLN-01 | BC-PLN | source modules: M3, M5-A, M5-B, M5-C, M5-D, M5-E
    part def KAFIL_SVC_PLN_01;

    // KAFIL-SVC-PLN-02 | BC-PLN | source modules: M5-F, M5-G
    part def KAFIL_SVC_PLN_02;

    // KAFIL-SVC-SIM-01 | BC-SIM | source modules: M6-A, M6-J
    part def KAFIL_SVC_SIM_01;

    // KAFIL-SVC-SIM-02 | BC-SIM | source modules: M6-B, M6-C
    part def KAFIL_SVC_SIM_02;

    // KAFIL-SVC-SIM-03 | BC-SIM | source modules: M6-D, M6-F, M6-G
    part def KAFIL_SVC_SIM_03;

    // KAFIL-SVC-SIM-04 | BC-SIM | source modules: M6-H, M6-I
    part def KAFIL_SVC_SIM_04;

    // KAFIL-SVC-SIM-05 | BC-SIM | source modules: M6-E
    part def KAFIL_SVC_SIM_05;

    // KAFIL-SVC-OPS-01 | BC-OPS | source modules: M9, M7-A, M7-C, M7-F
    part def KAFIL_SVC_OPS_01;

    // KAFIL-SVC-OPS-02 | BC-OPS | source modules: M7-B
    part def KAFIL_SVC_OPS_02;

    // KAFIL-SVC-OPS-03 | BC-OPS | source modules: M7-E
    part def KAFIL_SVC_OPS_03;

    // KAFIL-SVC-OPS-04 | BC-OPS | source modules: M7-G, M7-I
    part def KAFIL_SVC_OPS_04;

    // KAFIL-SVC-OPS-05 | BC-OPS | source modules: M7-H
    part def KAFIL_SVC_OPS_05;

    // F0 cross-cutting candidates; not part of the 69-module functional count.
    // KAFIL-F0-SVC-01 | Event Backbone
    part def KAFIL_F0_SVC_01;

    // KAFIL-F0-SVC-02 | Schema Registry
    part def KAFIL_F0_SVC_02;

    // KAFIL-F0-SVC-03 | Data Catalog & Lineage
    part def KAFIL_F0_SVC_03;

    // KAFIL-F0-SVC-04 | ESV Data Product
    part def KAFIL_F0_SVC_04;

    // KAFIL-F0-SVC-05 | Evidence Integrity Ledger
    part def KAFIL_F0_SVC_05;

    // KAFIL-F0-SVC-06 | API & Integration Gateway
    part def KAFIL_F0_SVC_06;

    // KAFIL-F0-SVC-07 | Identity & Policy Integration
    part def KAFIL_F0_SVC_07;

    // KAFIL-F0-SVC-08 | Observability & Audit Pipeline
    part def KAFIL_F0_SVC_08;

    part def KAFIL_Application_Platform {
        part col_01 : KAFIL_SVC_COL_01;
        part col_02 : KAFIL_SVC_COL_02;
        part fus_01 : KAFIL_SVC_FUS_01;
        part fus_02 : KAFIL_SVC_FUS_02;
        part fus_03 : KAFIL_SVC_FUS_03;
        part fus_04 : KAFIL_SVC_FUS_04;
        part fus_05 : KAFIL_SVC_FUS_05;
        part knw_01 : KAFIL_SVC_KNW_01;
        part knw_02 : KAFIL_SVC_KNW_02;
        part knw_03 : KAFIL_SVC_KNW_03;
        part dec_01 : KAFIL_SVC_DEC_01;
        part dec_02 : KAFIL_SVC_DEC_02;
        part dec_03 : KAFIL_SVC_DEC_03;
        part dec_04 : KAFIL_SVC_DEC_04;
        part pln_01 : KAFIL_SVC_PLN_01;
        part pln_02 : KAFIL_SVC_PLN_02;
        part sim_01 : KAFIL_SVC_SIM_01;
        part sim_02 : KAFIL_SVC_SIM_02;
        part sim_03 : KAFIL_SVC_SIM_03;
        part sim_04 : KAFIL_SVC_SIM_04;
        part sim_05 : KAFIL_SVC_SIM_05;
        part ops_01 : KAFIL_SVC_OPS_01;
        part ops_02 : KAFIL_SVC_OPS_02;
        part ops_03 : KAFIL_SVC_OPS_03;
        part ops_04 : KAFIL_SVC_OPS_04;
        part ops_05 : KAFIL_SVC_OPS_05;
        part f0_svc_01 : KAFIL_F0_SVC_01;
        part f0_svc_02 : KAFIL_F0_SVC_02;
        part f0_svc_03 : KAFIL_F0_SVC_03;
        part f0_svc_04 : KAFIL_F0_SVC_04;
        part f0_svc_05 : KAFIL_F0_SVC_05;
        part f0_svc_06 : KAFIL_F0_SVC_06;
        part f0_svc_07 : KAFIL_F0_SVC_07;
        part f0_svc_08 : KAFIL_F0_SVC_08;
    }

    part applicationPlatform : KAFIL_Application_Platform;
}
