/*
/// Module: ozzy_task_one
module ozzy_task_one::ozzy_task_one;
*/

// For Move coding conventions, see
// https://docs.sui.io/concepts/sui-move-concepts/conventions


module ozzy_task_one::ozzy_task_one {

    use std::string;
  
    public struct Student has key, store { 
        id: UID,
        name: string::String,
        department: string::String,
        faculty: string::String,
    }

  public fun mint_demo(ctx: &mut TxContext): (Student, Student, Student) {
    let student1 = Student {
        id: object::new(ctx),
        name: string::utf8(b"Ozzy"),
        department: string::utf8(b"Computer Science"),
        faculty: string::utf8(b"Engineering"),
    };

    let student2 = Student {
        id: object::new(ctx),
        name: string::utf8(b"Breezy"),
        department: string::utf8(b"Social Science"),
        faculty: string::utf8(b"Arts"),
    };

    let student3 = Student {
        id: object::new(ctx),
        name: string::utf8(b"Addy"),
        department: string::utf8(b"English"),
        faculty: string::utf8(b"Education"),
    };

    (student1, student2, student3)
}

public fun mint_with_values(
    name: string::String,
    department: string::String,
    faculty: string::String,
    ctx: &mut TxContext
): Student {
    let student = Student {
        id: object::new(ctx),
        name,
        department,
        faculty,
    };
    student
}
}
