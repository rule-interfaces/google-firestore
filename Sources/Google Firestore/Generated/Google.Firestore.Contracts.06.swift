public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4648
public import Form_Macros
public import Google_Firestore_Types
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
public import IETF_RFC_4648
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_4648
public import JSON_Macros

extension GoogleFirestoreContracts.API.Projects.Databases {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Documents: Documents.Interface, Sendable {
        public protocol Interface {
            func listCollectionIds(
                projectId: String,
                databaseId: String,
                collectionId: String,
                documentPath: String,
                _ request: GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.ListCollectionIdsProjectIdDatabaseIdCollectionId
            ) async throws(Google.Firestore.Failure) -> Google.Firestore.ListCollectionIdsResponse
            func partitionQuery(
                projectId: String,
                databaseId: String,
                collectionId: String,
                documentPath: String,
                _ request: GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.PartitionQueryProjectIdDatabaseIdCollectionId
            ) async throws(Google.Firestore.Failure) -> Google.Firestore.PartitionQueryResponse
            func runAggregationQuery(
                projectId: String,
                databaseId: String,
                collectionId: String,
                documentPath: String,
                _ request: GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.RunAggregationQueryProjectIdDatabaseIdCollectionId
            ) async throws(Google.Firestore.Failure) -> [Google.Firestore.RunAggregationQueryResponse]
            func runQuery(
                projectId: String,
                databaseId: String,
                collectionId: String,
                documentPath: String,
                _ request: GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.RunQueryProjectIdDatabaseIdCollectionId
            ) async throws(Google.Firestore.Failure) -> [Google.Firestore.RunQueryResponse]
            func batchGet(
                projectId: String,
                databaseId: String,
                _ query: GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.BatchGetQuery,
                _ request: GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.BatchGet
            ) async throws(Google.Firestore.Failure) -> [Google.Firestore.BatchGetDocumentsResponse]
            func batchWrite(
                projectId: String,
                databaseId: String,
                _ query: GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.BatchWriteQuery,
                _ request: GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.BatchWrite
            ) async throws(Google.Firestore.Failure) -> Google.Firestore.BatchWriteResponse
            func beginTransaction(
                projectId: String,
                databaseId: String,
                _ query: GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.BeginTransactionQuery,
                _ request: GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.BeginTransaction
            ) async throws(Google.Firestore.Failure) -> Google.Firestore.BeginTransactionResponse
            func commit(
                projectId: String,
                databaseId: String,
                _ query: GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.CommitQuery,
                _ request: GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.Commit
            ) async throws(Google.Firestore.Failure) -> Google.Firestore.CommitResponse
            func executePipeline(
                projectId: String,
                databaseId: String,
                _ query: GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.ExecutePipelineQuery,
                _ request: GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.ExecutePipeline
            ) async throws(Google.Firestore.Failure) -> [Google.Firestore.ExecutePipelineResponse]
            func list(
                projectId: String,
                databaseId: String,
                collectionId: String,
                _ query: GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.ListProjectIdDatabaseIdCollectionIdQuery
            ) async throws(Google.Firestore.Failure) -> Google.Firestore.ListDocumentsResponse
            func create(
                projectId: String,
                databaseId: String,
                collectionId: String,
                _ query: GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.CreateQuery,
                _ request: GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.Create
            ) async throws(Google.Firestore.Failure) -> Google.Firestore.Document
            func listen(
                projectId: String,
                databaseId: String,
                _ query: GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.ListenQuery,
                _ request: GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.Listen
            ) async throws(Google.Firestore.Failure) -> Google.Firestore.ListenResponse
            func rollback(projectId: String, databaseId: String, _ request: GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.Rollback) async throws(Google.Firestore.Failure)
            func write(
                projectId: String,
                databaseId: String,
                _ query: GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.WriteQuery,
                _ request: GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.Write
            ) async throws(Google.Firestore.Failure) -> Google.Firestore.WriteResponse
            func get(
                projectId: String,
                databaseId: String,
                collectionId: String,
                documentPath: String,
                _ query: GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.GetQuery
            ) async throws(Google.Firestore.Failure) -> Google.Firestore.Document
            func update(
                projectId: String,
                databaseId: String,
                collectionId: String,
                documentPath: String,
                _ query: GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.UpdateProjectIdDatabaseIdCollectionIdDocumentPathQuery2,
                _ request: GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.UpdateProjectIdDatabaseIdCollectionIdDocumentPathQuery
            ) async throws(Google.Firestore.Failure) -> Google.Firestore.Document
            func delete(
                projectId: String,
                databaseId: String,
                collectionId: String,
                documentPath: String,
                _ query: GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.DeleteQuery
            ) async throws(Google.Firestore.Failure)
            func list(
                projectId: String,
                databaseId: String,
                collectionId: String,
                documentPath: String,
                subcollectionId: String,
                _ query: GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.ListProjectIdDatabaseIdCollectionIdDocumentPathQuery
            ) async throws(Google.Firestore.Failure) -> Google.Firestore.ListDocumentsResponse
            func update(
                projectId: String,
                databaseId: String,
                collectionId: String,
                documentPath: String,
                subcollectionId: String,
                _ query: GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.UpdateProjectIdDatabaseIdCollectionIdDocumentPathSubcollectionIdQuery,
                _ request: GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.UpdateProjectIdDatabaseIdCollectionIdDocumentPathSubcollectionId
            ) async throws(Google.Firestore.Failure) -> Google.Firestore.Document
            func listCollectionIds(
                projectId: String,
                databaseId: String,
                _ request: GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.ListCollectionIdsProjectIdDatabaseIdRequest
            ) async throws(Google.Firestore.Failure) -> Google.Firestore.ListCollectionIdsResponse
            func partitionQuery(
                projectId: String,
                databaseId: String,
                _ request: GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.PartitionQueryProjectIdDatabaseIdRequest
            ) async throws(Google.Firestore.Failure) -> Google.Firestore.PartitionQueryResponse
            func runAggregationQuery(
                projectId: String,
                databaseId: String,
                _ request: GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.RunAggregationQueryProjectIdDatabaseIdRequest
            ) async throws(Google.Firestore.Failure) -> [Google.Firestore.RunAggregationQueryResponse]
            func runQuery(
                projectId: String,
                databaseId: String,
                _ request: GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.RunQueryProjectIdDatabaseIdRequest
            ) async throws(Google.Firestore.Failure) -> [Google.Firestore.RunQueryResponse]
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Documents: HTTP.Interface {}

extension GoogleFirestoreContracts.API.Projects.Databases.Documents.BatchGet: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "databases"
        \.databaseId
        "documents:batchGet"
        HTTP.Query.form(GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.BatchGetQuery.self)
        HTTP.Body.json(GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.BatchGet.self)
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Documents.BatchWrite: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "databases"
        \.databaseId
        "documents:batchWrite"
        HTTP.Query.form(GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.BatchWriteQuery.self)
        HTTP.Body.json(GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.BatchWrite.self)
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Documents.BeginTransaction: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "databases"
        \.databaseId
        "documents:beginTransaction"
        HTTP.Query.form(GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.BeginTransactionQuery.self)
        HTTP.Body.json(GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.BeginTransaction.self)
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Documents.Commit: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "databases"
        \.databaseId
        "documents:commit"
        HTTP.Query.form(GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.CommitQuery.self)
        HTTP.Body.json(GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.Commit.self)
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Documents.ExecutePipeline: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "databases"
        \.databaseId
        "documents:executePipeline"
        HTTP.Query.form(GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.ExecutePipelineQuery.self)
        HTTP.Body.json(GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.ExecutePipeline.self)
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Documents.ListProjectIdDatabaseIdCollectionIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "databases"
        \.databaseId
        "documents"
        \.collectionId
        HTTP.Query.form(GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.ListProjectIdDatabaseIdCollectionIdQuery.self)
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Documents.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "databases"
        \.databaseId
        "documents"
        \.collectionId
        HTTP.Query.form(GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.CreateQuery.self)
        HTTP.Body.json(GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.Create.self)
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Documents.Listen: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "databases"
        \.databaseId
        "documents:listen"
        HTTP.Query.form(GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.ListenQuery.self)
        HTTP.Body.json(GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.Listen.self)
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Documents.Rollback: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "databases"
        \.databaseId
        "documents:rollback"
        HTTP.Body.json(GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.Rollback.self)
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Documents.Write: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "databases"
        \.databaseId
        "documents:write"
        HTTP.Query.form(GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.WriteQuery.self)
        HTTP.Body.json(GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.Write.self)
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Documents.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "databases"
        \.databaseId
        "documents"
        \.collectionId
        HTTP.Segments.Reserved<String>()
        HTTP.Query.form(GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.GetQuery.self)
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Documents.UpdateProjectIdDatabaseIdCollectionIdDocumentPathQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/projects"
        \.projectId
        "databases"
        \.databaseId
        "documents"
        \.collectionId
        HTTP.Segments.Reserved<String>()
        HTTP.Query.form(GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.UpdateProjectIdDatabaseIdCollectionIdDocumentPathQuery2.self)
        HTTP.Body.json(GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.UpdateProjectIdDatabaseIdCollectionIdDocumentPathQuery.self)
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Documents.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "databases"
        \.databaseId
        "documents"
        \.collectionId
        HTTP.Segments.Reserved<String>()
        HTTP.Query.form(GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.DeleteQuery.self).minimum(1, "requestOptions.requestTags") { $0.requestOptionsRequestTags?.count }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Documents.ListProjectIdDatabaseIdCollectionIdDocumentPath: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "databases"
        \.databaseId
        "documents"
        \.collectionId
        HTTP.Segments.Reserved<String>(following: 1)
        \.subcollectionId
        HTTP.Query.form(GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.ListProjectIdDatabaseIdCollectionIdDocumentPathQuery.self)
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Documents.UpdateProjectIdDatabaseIdCollectionIdDocumentPathSubcollectionId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "databases"
        \.databaseId
        "documents"
        \.collectionId
        HTTP.Segments.Reserved<String>(following: 1)
        \.subcollectionId
        HTTP.Query.form(GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.UpdateProjectIdDatabaseIdCollectionIdDocumentPathSubcollectionIdQuery.self)
        HTTP.Body.json(GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.UpdateProjectIdDatabaseIdCollectionIdDocumentPathSubcollectionId.self)
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Documents.ListCollectionIdsProjectIdDatabaseIdRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "databases"
        \.databaseId
        "documents:listCollectionIds"
        HTTP.Body.json(GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.ListCollectionIdsProjectIdDatabaseIdRequest.self)
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Documents.ListCollectionIdsProjectIdDatabaseIdCollectionId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "databases"
        \.databaseId
        "documents"
        \.collectionId
        HTTP.Segments.Reserved<String>(ending: ":listCollectionIds")
        HTTP.Body.json(GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.ListCollectionIdsProjectIdDatabaseIdCollectionId.self)
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Documents.PartitionQueryProjectIdDatabaseIdRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "databases"
        \.databaseId
        "documents:partitionQuery"
        HTTP.Body.json(GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.PartitionQueryProjectIdDatabaseIdRequest.self)
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Documents.PartitionQueryProjectIdDatabaseIdCollectionId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "databases"
        \.databaseId
        "documents"
        \.collectionId
        HTTP.Segments.Reserved<String>(ending: ":partitionQuery")
        HTTP.Body.json(GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.PartitionQueryProjectIdDatabaseIdCollectionId.self)
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Documents.RunAggregationQueryProjectIdDatabaseIdRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "databases"
        \.databaseId
        "documents:runAggregationQuery"
        HTTP.Body.json(GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.RunAggregationQueryProjectIdDatabaseIdRequest.self)
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Documents.RunAggregationQueryProjectIdDatabaseIdCollectionId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "databases"
        \.databaseId
        "documents"
        \.collectionId
        HTTP.Segments.Reserved<String>(ending: ":runAggregationQuery")
        HTTP.Body.json(GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.RunAggregationQueryProjectIdDatabaseIdCollectionId.self)
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Documents.RunQueryProjectIdDatabaseIdRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "databases"
        \.databaseId
        "documents:runQuery"
        HTTP.Body.json(GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.RunQueryProjectIdDatabaseIdRequest.self)
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Documents.RunQueryProjectIdDatabaseIdCollectionId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "databases"
        \.databaseId
        "documents"
        \.collectionId
        HTTP.Segments.Reserved<String>(ending: ":runQuery")
        HTTP.Body.json(GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.RunQueryProjectIdDatabaseIdCollectionId.self)
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Documents {
    public enum Request {}
}

extension GoogleFirestoreContracts.API.Projects.Databases.Documents.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct BatchGetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Documents.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchGet: Hashable, Sendable, JSON.Coded {
        public var documents: [String]?
        public var mask: Google.Firestore.DocumentMask?
        @Named("newTransaction")
        public var newTransaction: Google.Firestore.TransactionOptions?
        @Named("readTime")
        public var readTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("requestOptions")
        public var requestOptions: Google.Firestore.RequestOptions?
        public var transaction: IETF.RFC.`4648`.Base64.Bytes?

        public init(
            documents: [String]? = nil,
            mask: Google.Firestore.DocumentMask? = nil,
            newTransaction: Google.Firestore.TransactionOptions? = nil,
            readTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            requestOptions: Google.Firestore.RequestOptions? = nil,
            transaction: IETF.RFC.`4648`.Base64.Bytes? = nil
        ) {
            self.documents = documents
            self.mask = mask
            self.newTransaction = newTransaction
            self.readTime = readTime
            self.requestOptions = requestOptions
            self.transaction = transaction
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Documents.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct BatchWriteQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Documents.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchWrite: Hashable, Sendable, JSON.Coded {
        public var labels: [String: String]?
        @Named("requestOptions")
        public var requestOptions: Google.Firestore.RequestOptions?
        public var writes: [Google.Firestore.Write]?

        public init(labels: [String: String]? = nil, requestOptions: Google.Firestore.RequestOptions? = nil, writes: [Google.Firestore.Write]? = nil) {
            self.labels = labels
            self.requestOptions = requestOptions
            self.writes = writes
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Documents.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct BeginTransactionQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Documents.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BeginTransaction: Hashable, Sendable, JSON.Coded {
        public var options: Google.Firestore.TransactionOptions?
        @Named("requestOptions")
        public var requestOptions: Google.Firestore.RequestOptions?

        public init(options: Google.Firestore.TransactionOptions? = nil, requestOptions: Google.Firestore.RequestOptions? = nil) {
            self.options = options
            self.requestOptions = requestOptions
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Documents.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CommitQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Documents.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Commit: Hashable, Sendable, JSON.Coded {
        @Named("requestOptions")
        public var requestOptions: Google.Firestore.RequestOptions?
        public var transaction: IETF.RFC.`4648`.Base64.Bytes?
        public var writes: [Google.Firestore.Write]?

        public init(requestOptions: Google.Firestore.RequestOptions? = nil, transaction: IETF.RFC.`4648`.Base64.Bytes? = nil, writes: [Google.Firestore.Write]? = nil) {
            self.requestOptions = requestOptions
            self.transaction = transaction
            self.writes = writes
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Documents.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ExecutePipelineQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Documents.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExecutePipeline: Hashable, Sendable, JSON.Coded {
        @Named("autoCommitTransaction")
        public var autoCommitTransaction: Bool?
        @Named("newTransaction")
        public var newTransaction: Google.Firestore.TransactionOptions?
        @Named("readTime")
        public var readTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("requestOptions")
        public var requestOptions: Google.Firestore.RequestOptions?
        @Named("structuredPipeline")
        public var structuredPipeline: Google.Firestore.StructuredPipeline?
        public var transaction: IETF.RFC.`4648`.Base64.Bytes?

        public init(
            autoCommitTransaction: Bool? = nil,
            newTransaction: Google.Firestore.TransactionOptions? = nil,
            readTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            requestOptions: Google.Firestore.RequestOptions? = nil,
            structuredPipeline: Google.Firestore.StructuredPipeline? = nil,
            transaction: IETF.RFC.`4648`.Base64.Bytes? = nil
        ) {
            self.autoCommitTransaction = autoCommitTransaction
            self.newTransaction = newTransaction
            self.readTime = readTime
            self.requestOptions = requestOptions
            self.structuredPipeline = structuredPipeline
            self.transaction = transaction
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Documents.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListProjectIdDatabaseIdCollectionIdQuery: Hashable, Sendable, Form.Coded {
        @Named("mask.fieldPaths")
        public var maskFieldPaths: [String]?
        @Named("orderBy")
        public var orderBy: String?
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        @Named("readTime")
        public var readTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var recursive: Bool?
        @Named("requestOptions.requestTags")
        public var requestOptionsRequestTags: [String]?
        @Named("showMissing")
        public var showMissing: Bool?
        public var transaction: IETF.RFC.`4648`.Base64.Bytes?

        public init(
            maskFieldPaths: [String]? = nil,
            orderBy: String? = nil,
            pageSize: Int32? = nil,
            pageToken: String? = nil,
            readTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            recursive: Bool? = nil,
            requestOptionsRequestTags: [String]? = nil,
            showMissing: Bool? = nil,
            transaction: IETF.RFC.`4648`.Base64.Bytes? = nil
        ) {
            self.maskFieldPaths = maskFieldPaths
            self.orderBy = orderBy
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.readTime = readTime
            self.recursive = recursive
            self.requestOptionsRequestTags = requestOptionsRequestTags
            self.showMissing = showMissing
            self.transaction = transaction
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Documents.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("documentId")
        public var documentId: String?
        @Named("mask.fieldPaths")
        public var maskFieldPaths: [String]?
        @Named("requestOptions.requestTags")
        public var requestOptionsRequestTags: [String]?

        public init(documentId: String? = nil, maskFieldPaths: [String]? = nil, requestOptionsRequestTags: [String]? = nil) {
            self.documentId = documentId
            self.maskFieldPaths = maskFieldPaths
            self.requestOptionsRequestTags = requestOptionsRequestTags
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Documents.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var fields: [String: Google.Firestore.Value]?
        public var name: String?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            fields: [String: Google.Firestore.Value]? = nil,
            name: String? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.createTime = createTime
            self.fields = fields
            self.name = name
            self.updateTime = updateTime
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Documents.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListenQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Documents.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Listen: Hashable, Sendable, JSON.Coded {
        @Named("addTarget")
        public var addTarget: Google.Firestore.Target?
        public var labels: [String: String]?
        @Named("removeTarget")
        public var removeTarget: Int32?
        @Named("requestOptions")
        public var requestOptions: Google.Firestore.RequestOptions?

        @inline(never)
        public init(addTarget: Google.Firestore.Target? = nil, labels: [String: String]? = nil, removeTarget: Int32? = nil, requestOptions: Google.Firestore.RequestOptions? = nil) {
            self.addTarget = addTarget
            self.labels = labels
            self.removeTarget = removeTarget
            self.requestOptions = requestOptions
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Documents.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rollback: Hashable, Sendable, JSON.Coded {
        public var transaction: IETF.RFC.`4648`.Base64.Bytes
        @Named("requestOptions")
        public var requestOptions: Google.Firestore.RequestOptions?

        public init(transaction: IETF.RFC.`4648`.Base64.Bytes, requestOptions: Google.Firestore.RequestOptions? = nil) {
            self.transaction = transaction
            self.requestOptions = requestOptions
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Documents.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct WriteQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Documents.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Write: Hashable, Sendable, JSON.Coded {
        public var labels: [String: String]?
        @Named("requestOptions")
        public var requestOptions: Google.Firestore.RequestOptions?
        @Named("streamId")
        public var streamId: String?
        @Named("streamToken")
        public var streamToken: IETF.RFC.`4648`.Base64.Bytes?
        public var writes: [Google.Firestore.Write]?

        public init(
            labels: [String: String]? = nil,
            requestOptions: Google.Firestore.RequestOptions? = nil,
            streamId: String? = nil,
            streamToken: IETF.RFC.`4648`.Base64.Bytes? = nil,
            writes: [Google.Firestore.Write]? = nil
        ) {
            self.labels = labels
            self.requestOptions = requestOptions
            self.streamId = streamId
            self.streamToken = streamToken
            self.writes = writes
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Documents.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("mask.fieldPaths")
        public var maskFieldPaths: [String]?
        @Named("readTime")
        public var readTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("requestOptions.requestTags")
        public var requestOptionsRequestTags: [String]?
        public var transaction: IETF.RFC.`4648`.Base64.Bytes?

        public init(
            maskFieldPaths: [String]? = nil,
            readTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            requestOptionsRequestTags: [String]? = nil,
            transaction: IETF.RFC.`4648`.Base64.Bytes? = nil
        ) {
            self.maskFieldPaths = maskFieldPaths
            self.readTime = readTime
            self.requestOptionsRequestTags = requestOptionsRequestTags
            self.transaction = transaction
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Documents.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateProjectIdDatabaseIdCollectionIdDocumentPathQuery2: Hashable, Sendable, Form.Coded {
        @Named("currentDocument.exists")
        public var currentDocumentExists: Bool?
        @Named("currentDocument.updateTime")
        public var currentDocumentUpdateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("mask.fieldPaths")
        public var maskFieldPaths: [String]?
        @Named("requestOptions.requestTags")
        public var requestOptionsRequestTags: [String]?
        @Named("updateMask.fieldPaths")
        public var updateMaskFieldPaths: [String]?

        public init(
            currentDocumentExists: Bool? = nil,
            currentDocumentUpdateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            maskFieldPaths: [String]? = nil,
            requestOptionsRequestTags: [String]? = nil,
            updateMaskFieldPaths: [String]? = nil
        ) {
            self.currentDocumentExists = currentDocumentExists
            self.currentDocumentUpdateTime = currentDocumentUpdateTime
            self.maskFieldPaths = maskFieldPaths
            self.requestOptionsRequestTags = requestOptionsRequestTags
            self.updateMaskFieldPaths = updateMaskFieldPaths
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Documents.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateProjectIdDatabaseIdCollectionIdDocumentPathQuery: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var fields: [String: Google.Firestore.Value]?
        public var name: String?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            fields: [String: Google.Firestore.Value]? = nil,
            name: String? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.createTime = createTime
            self.fields = fields
            self.name = name
            self.updateTime = updateTime
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Documents.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("currentDocument.exists")
        public var currentDocumentExists: Bool?
        @Named("currentDocument.updateTime")
        public var currentDocumentUpdateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("requestOptions.requestTags")
        public var requestOptionsRequestTags: [String]?

        public init(currentDocumentExists: Bool? = nil, currentDocumentUpdateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, requestOptionsRequestTags: [String]? = nil) {
            self.currentDocumentExists = currentDocumentExists
            self.currentDocumentUpdateTime = currentDocumentUpdateTime
            self.requestOptionsRequestTags = requestOptionsRequestTags
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Documents.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListProjectIdDatabaseIdCollectionIdDocumentPathQuery: Hashable, Sendable, Form.Coded {
        @Named("mask.fieldPaths")
        public var maskFieldPaths: [String]?
        @Named("orderBy")
        public var orderBy: String?
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        @Named("readTime")
        public var readTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var recursive: Bool?
        @Named("requestOptions.requestTags")
        public var requestOptionsRequestTags: [String]?
        @Named("showMissing")
        public var showMissing: Bool?
        public var transaction: IETF.RFC.`4648`.Base64.Bytes?

        public init(
            maskFieldPaths: [String]? = nil,
            orderBy: String? = nil,
            pageSize: Int32? = nil,
            pageToken: String? = nil,
            readTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            recursive: Bool? = nil,
            requestOptionsRequestTags: [String]? = nil,
            showMissing: Bool? = nil,
            transaction: IETF.RFC.`4648`.Base64.Bytes? = nil
        ) {
            self.maskFieldPaths = maskFieldPaths
            self.orderBy = orderBy
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.readTime = readTime
            self.recursive = recursive
            self.requestOptionsRequestTags = requestOptionsRequestTags
            self.showMissing = showMissing
            self.transaction = transaction
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Documents.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateProjectIdDatabaseIdCollectionIdDocumentPathSubcollectionIdQuery: Hashable, Sendable, Form.Coded {
        @Named("documentId")
        public var documentId: String?
        @Named("mask.fieldPaths")
        public var maskFieldPaths: [String]?
        @Named("requestOptions.requestTags")
        public var requestOptionsRequestTags: [String]?

        public init(documentId: String? = nil, maskFieldPaths: [String]? = nil, requestOptionsRequestTags: [String]? = nil) {
            self.documentId = documentId
            self.maskFieldPaths = maskFieldPaths
            self.requestOptionsRequestTags = requestOptionsRequestTags
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Documents.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateProjectIdDatabaseIdCollectionIdDocumentPathSubcollectionId: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var fields: [String: Google.Firestore.Value]?
        public var name: String?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            fields: [String: Google.Firestore.Value]? = nil,
            name: String? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.createTime = createTime
            self.fields = fields
            self.name = name
            self.updateTime = updateTime
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Documents.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListCollectionIdsProjectIdDatabaseIdRequest: Hashable, Sendable, JSON.Coded {
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        @Named("readTime")
        public var readTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("requestOptions")
        public var requestOptions: Google.Firestore.RequestOptions?

        public init(pageSize: Int32? = nil, pageToken: String? = nil, readTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, requestOptions: Google.Firestore.RequestOptions? = nil) {
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.readTime = readTime
            self.requestOptions = requestOptions
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Documents.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListCollectionIdsProjectIdDatabaseIdCollectionId: Hashable, Sendable, JSON.Coded {
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        @Named("readTime")
        public var readTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("requestOptions")
        public var requestOptions: Google.Firestore.RequestOptions?

        public init(pageSize: Int32? = nil, pageToken: String? = nil, readTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, requestOptions: Google.Firestore.RequestOptions? = nil) {
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.readTime = readTime
            self.requestOptions = requestOptions
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Documents.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PartitionQueryProjectIdDatabaseIdRequest: Hashable, Sendable, JSON.Coded {
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        @Named("partitionCount")
        public var partitionCount: Coder::Coder.Text<Int64>?
        @Named("readTime")
        public var readTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("requestOptions")
        public var requestOptions: Google.Firestore.RequestOptions?
        @Named("structuredQuery")
        public var structuredQuery: Google.Firestore.StructuredQuery?

        @inline(never)
        public init(
            pageSize: Int32? = nil,
            pageToken: String? = nil,
            partitionCount: Coder::Coder.Text<Int64>? = nil,
            readTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            requestOptions: Google.Firestore.RequestOptions? = nil,
            structuredQuery: Google.Firestore.StructuredQuery? = nil
        ) {
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.partitionCount = partitionCount
            self.readTime = readTime
            self.requestOptions = requestOptions
            self.structuredQuery = structuredQuery
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Documents.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PartitionQueryProjectIdDatabaseIdCollectionId: Hashable, Sendable, JSON.Coded {
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        @Named("partitionCount")
        public var partitionCount: Coder::Coder.Text<Int64>?
        @Named("readTime")
        public var readTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("requestOptions")
        public var requestOptions: Google.Firestore.RequestOptions?
        @Named("structuredQuery")
        public var structuredQuery: Google.Firestore.StructuredQuery?

        @inline(never)
        public init(
            pageSize: Int32? = nil,
            pageToken: String? = nil,
            partitionCount: Coder::Coder.Text<Int64>? = nil,
            readTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            requestOptions: Google.Firestore.RequestOptions? = nil,
            structuredQuery: Google.Firestore.StructuredQuery? = nil
        ) {
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.partitionCount = partitionCount
            self.readTime = readTime
            self.requestOptions = requestOptions
            self.structuredQuery = structuredQuery
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Documents.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunAggregationQueryProjectIdDatabaseIdRequest: Hashable, Sendable, JSON.Coded {
        @Named("explainOptions")
        public var explainOptions: Google.Firestore.ExplainOptions?
        @Named("newTransaction")
        public var newTransaction: Google.Firestore.TransactionOptions?
        @Named("readTime")
        public var readTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("requestOptions")
        public var requestOptions: Google.Firestore.RequestOptions?
        @Named("structuredAggregationQuery")
        public var structuredAggregationQuery: Google.Firestore.StructuredAggregationQuery?
        public var transaction: IETF.RFC.`4648`.Base64.Bytes?

        @inline(never)
        public init(
            explainOptions: Google.Firestore.ExplainOptions? = nil,
            newTransaction: Google.Firestore.TransactionOptions? = nil,
            readTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            requestOptions: Google.Firestore.RequestOptions? = nil,
            structuredAggregationQuery: Google.Firestore.StructuredAggregationQuery? = nil,
            transaction: IETF.RFC.`4648`.Base64.Bytes? = nil
        ) {
            self.explainOptions = explainOptions
            self.newTransaction = newTransaction
            self.readTime = readTime
            self.requestOptions = requestOptions
            self.structuredAggregationQuery = structuredAggregationQuery
            self.transaction = transaction
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Documents.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunAggregationQueryProjectIdDatabaseIdCollectionId: Hashable, Sendable, JSON.Coded {
        @Named("explainOptions")
        public var explainOptions: Google.Firestore.ExplainOptions?
        @Named("newTransaction")
        public var newTransaction: Google.Firestore.TransactionOptions?
        @Named("readTime")
        public var readTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("requestOptions")
        public var requestOptions: Google.Firestore.RequestOptions?
        @Named("structuredAggregationQuery")
        public var structuredAggregationQuery: Google.Firestore.StructuredAggregationQuery?
        public var transaction: IETF.RFC.`4648`.Base64.Bytes?

        @inline(never)
        public init(
            explainOptions: Google.Firestore.ExplainOptions? = nil,
            newTransaction: Google.Firestore.TransactionOptions? = nil,
            readTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            requestOptions: Google.Firestore.RequestOptions? = nil,
            structuredAggregationQuery: Google.Firestore.StructuredAggregationQuery? = nil,
            transaction: IETF.RFC.`4648`.Base64.Bytes? = nil
        ) {
            self.explainOptions = explainOptions
            self.newTransaction = newTransaction
            self.readTime = readTime
            self.requestOptions = requestOptions
            self.structuredAggregationQuery = structuredAggregationQuery
            self.transaction = transaction
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Documents.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunQueryProjectIdDatabaseIdRequest: Hashable, Sendable, JSON.Coded {
        @Named("explainOptions")
        public var explainOptions: Google.Firestore.ExplainOptions?
        @Named("newTransaction")
        public var newTransaction: Google.Firestore.TransactionOptions?
        @Named("readTime")
        public var readTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("requestOptions")
        public var requestOptions: Google.Firestore.RequestOptions?
        @Named("structuredQuery")
        public var structuredQuery: Google.Firestore.StructuredQuery?
        public var transaction: IETF.RFC.`4648`.Base64.Bytes?

        @inline(never)
        public init(
            explainOptions: Google.Firestore.ExplainOptions? = nil,
            newTransaction: Google.Firestore.TransactionOptions? = nil,
            readTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            requestOptions: Google.Firestore.RequestOptions? = nil,
            structuredQuery: Google.Firestore.StructuredQuery? = nil,
            transaction: IETF.RFC.`4648`.Base64.Bytes? = nil
        ) {
            self.explainOptions = explainOptions
            self.newTransaction = newTransaction
            self.readTime = readTime
            self.requestOptions = requestOptions
            self.structuredQuery = structuredQuery
            self.transaction = transaction
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.Documents.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunQueryProjectIdDatabaseIdCollectionId: Hashable, Sendable, JSON.Coded {
        @Named("explainOptions")
        public var explainOptions: Google.Firestore.ExplainOptions?
        @Named("newTransaction")
        public var newTransaction: Google.Firestore.TransactionOptions?
        @Named("readTime")
        public var readTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("requestOptions")
        public var requestOptions: Google.Firestore.RequestOptions?
        @Named("structuredQuery")
        public var structuredQuery: Google.Firestore.StructuredQuery?
        public var transaction: IETF.RFC.`4648`.Base64.Bytes?

        @inline(never)
        public init(
            explainOptions: Google.Firestore.ExplainOptions? = nil,
            newTransaction: Google.Firestore.TransactionOptions? = nil,
            readTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            requestOptions: Google.Firestore.RequestOptions? = nil,
            structuredQuery: Google.Firestore.StructuredQuery? = nil,
            transaction: IETF.RFC.`4648`.Base64.Bytes? = nil
        ) {
            self.explainOptions = explainOptions
            self.newTransaction = newTransaction
            self.readTime = readTime
            self.requestOptions = requestOptions
            self.structuredQuery = structuredQuery
            self.transaction = transaction
        }
    }
}
