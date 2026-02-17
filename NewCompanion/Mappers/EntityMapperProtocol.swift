import Foundation

public protocol EntityMapperProtocol<Entity, MappedEntity> {
    associatedtype Entity
    associatedtype MappedEntity
    
    func map(_ entity: Entity) throws -> MappedEntity
}
