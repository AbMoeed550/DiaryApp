
import Foundation

class AddViewModel{
    func validateUser(_ user: PersonInfo) -> (Bool, String) {
        
        guard  !user.title.isEmpty, !user.notes.isEmpty else {
            return(false, "All field are required")
        }
        return (true, " ")
    }
}
