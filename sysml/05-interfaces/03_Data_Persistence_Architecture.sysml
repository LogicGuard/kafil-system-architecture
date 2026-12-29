package KAFIL_Data_Persistence_Architecture {
    private import ScalarValues::String;
    public import KAFIL_Data_Contracts::*;
    public import KAFIL_Domain_Model::*;

    // Logical storage abstractions. Candidate product names are alternatives, not selected products.
    part def KAFIL_TransactionalWriteStore {
        attribute ownerContextId : String;
        attribute candidateTechnology : String;
        attribute schemaVersionPolicy : String;
        attribute backupRecoveryPolicy : String;
    }

    part def KAFIL_ObjectArtifactStore {
        attribute ownerContextId : String;
        attribute candidateTechnology : String;
        attribute integrityPolicy : String;
        attribute retentionPolicy : String;
    }

    part def KAFIL_GraphProjectionStore {
        attribute ownerContextId : String;
        attribute candidateTechnology : String;
        attribute sourceVersionPolicy : String;
        attribute projectionRebuildPolicy : String;
    }

    part def KAFIL_TemporalProjectionStore {
        attribute ownerContextId : String;
        attribute candidateTechnology : String;
        attribute validTimePolicy : String;
        attribute transactionTimePolicy : String;
    }

    part def KAFIL_VectorSearchProjection {
        attribute ownerContextId : String;
        attribute candidateTechnology : String;
        attribute embeddingModelVersion : String;
        attribute authorizationFilterPolicy : String;
        attribute deletionPropagationPolicy : String;
    }

    part def KAFIL_EventBackbone {
        attribute candidateTechnology : String;
        attribute deliverySemantics : String;
        attribute retentionPolicy : String;
        attribute replayAuthorizationPolicy : String;
    }

    part def KAFIL_EvidenceIntegrityStore {
        attribute candidateTechnology : String;
        attribute appendOnlyPolicy : String;
        attribute integrityAlgorithmPolicy : String;
        attribute retentionPolicy : String;
    }

    part def KAFIL_DataCatalogAndLineage {
        attribute schemaRegistryReference : String;
        attribute lineagePolicy : String;
        attribute ownershipMetadataPolicy : String;
    }

    part def KAFIL_DataPersistenceTopology {
        // Authoritative domain write stores.
        part collectionWriteStore : KAFIL_TransactionalWriteStore;
        part fusionWriteStore : KAFIL_TransactionalWriteStore;
        part knowledgeWriteStore : KAFIL_TransactionalWriteStore;
        part decisionWriteStore : KAFIL_TransactionalWriteStore;
        part planningWriteStore : KAFIL_TransactionalWriteStore;
        part simulationWriteStore : KAFIL_TransactionalWriteStore;
        part operationsWriteStore : KAFIL_TransactionalWriteStore;

        // Derived projections and large-object stores.
        part sourceArtifactStore : KAFIL_ObjectArtifactStore;
        part evidenceArtifactStore : KAFIL_ObjectArtifactStore;
        part modelArtifactStore : KAFIL_ObjectArtifactStore;
        part graphProjection : KAFIL_GraphProjectionStore;
        part temporalProjection : KAFIL_TemporalProjectionStore;
        part vectorProjection : KAFIL_VectorSearchProjection;

        // Horizontal F0 capabilities.
        part eventBackbone : KAFIL_EventBackbone;
        part evidenceIntegrity : KAFIL_EvidenceIntegrityStore;
        part catalogAndLineage : KAFIL_DataCatalogAndLineage;
    }

    part dataPersistence : KAFIL_DataPersistenceTopology;
}
