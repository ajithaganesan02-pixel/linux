(1,'OOPS','Basic',
'What is the main purpose of Object-Oriented Programming?',
'To increase execution speed',
'To organize software using objects',
'To remove the need for functions',
'To avoid using variables',
'B',
'Correct Answer: B.
OOP organizes software design around objects that combine data and behavior.
Option A is wrong because OOP is about design structure, not performance optimization.
Option C is wrong because functions (methods) are essential in OOP.
Option D is wrong because variables (attributes) are fundamental to objects.'),

(2,'OOPS','Basic',
'Which of the following represents the blueprint of an object?',
'Method',
'Variable',
'Class',
'Interface',
'C',
'Correct Answer: C.
A class acts as a blueprint defining properties and behaviors of objects.
Option A is wrong because a method defines behavior only.
Option B is wrong because a variable stores data.
Option D is wrong because an interface defines contracts but cannot create objects directly.'),

(3,'OOPS','Basic',
'Which OOP concept binds data and methods together?',
'Polymorphism',
'Encapsulation',
'Inheritance',
'Abstraction',
'B',
'Correct Answer: B.
Encapsulation binds data and related methods into a single unit and restricts access.
Option A is wrong because polymorphism allows multiple behaviors.
Option C is wrong because inheritance enables reuse from parent.
Option D is wrong because abstraction hides implementation details.'),

(4,'OOPS','Basic',
'Which feature allows a child class to acquire properties of parent class?',
'Abstraction',
'Inheritance',
'Encapsulation',
'Composition',
'B',
'Correct Answer: B.
Inheritance allows a subclass to reuse and extend parent class features.
Option A is wrong because abstraction hides details.
Option C is wrong because encapsulation protects data.
Option D is wrong because composition represents HAS-A relationship.'),

(5,'OOPS','Basic',
'Which concept allows same method name with different implementations?',
'Encapsulation',
'Abstraction',
'Polymorphism',
'Constructor',
'C',
'Correct Answer: C.
Polymorphism allows methods to behave differently depending on context.
Option A is wrong because encapsulation protects data.
Option B is wrong because abstraction hides internal logic.
Option D is wrong because constructor initializes object.'),

(6,'OOPS','Basic',
'Which keyword is used to create an object in Java?',
'create',
'new',
'class',
'object',
'B',
'Correct Answer: B.
The new keyword allocates memory and creates an object instance.
Option A is wrong because create is not a Java keyword.
Option C is wrong because class defines blueprint.
Option D is wrong because object is not a keyword.'),

(7,'OOPS','Basic',
'What is constructor mainly used for?',
'Destroying object',
'Initializing object data',
'Overriding methods',
'Creating interface',
'B',
'Correct Answer: B.
Constructor initializes object attributes when object is created.
Option A is wrong because destructor destroys object.
Option C is wrong because overriding is redefining method.
Option D is wrong because interface is defined separately.'),

(8,'OOPS','Basic',
'Which access modifier restricts access only within the same class?',
'public',
'protected',
'default',
'private',
'D',
'Correct Answer: D.
Private restricts access to within the same class only.
Option A is wrong because public allows access everywhere.
Option B is wrong because protected allows subclass access.
Option C is wrong because default allows package-level access.'),

(9,'OOPS','Intermediate',
'Method overloading is an example of?',
'Runtime polymorphism',
'Compile-time polymorphism',
'Encapsulation',
'Abstraction',
'B',
'Correct Answer: B.
Method overloading is resolved at compile time based on method signature.
Option A is wrong because runtime polymorphism refers to overriding.
Option C is wrong because encapsulation hides data.
Option D is wrong because abstraction hides implementation.'),

(10,'OOPS','Intermediate',
'Method overriding supports which type of polymorphism?',
'Compile-time',
'Static',
'Runtime',
'Constructor overloading',
'C',
'Correct Answer: C.
Method overriding enables runtime polymorphism using dynamic method dispatch.
Option A is wrong because compile-time applies to overloading.
Option B is wrong because static binding does not allow dynamic behavior.
Option D is wrong because constructor overloading is unrelated.')
;

(11,'OOPS','Intermediate',
'What is abstraction in OOPS?',
'Hiding implementation details and showing only essential features',
'Binding data and methods together',
'Deriving new class from existing class',
'Allowing multiple methods with same name',
'A',
'Correct Answer: A.
Abstraction hides internal implementation details and exposes only necessary functionality to the user.
Option B is wrong because binding data and methods together refers to encapsulation.
Option C is wrong because deriving a class from another is inheritance.
Option D is wrong because allowing same method name refers to polymorphism.'),

(12,'OOPS','Intermediate',
'Which keyword is used to inherit a class in Java?',
'implements',
'inherits',
'extends',
'instanceof',
'C',
'Correct Answer: C.
The extends keyword is used to inherit a class in Java.
Option A is wrong because implements is used for interfaces.
Option B is wrong because inherits is not a Java keyword.
Option D is wrong because instanceof checks object type.'),

(13,'OOPS','Basic',
'Which of the following is NOT a pillar of OOPS?',
'Encapsulation',
'Polymorphism',
'Compilation',
'Inheritance',
'C',
'Correct Answer: C.
Compilation is a programming process, not a core OOPS concept.
Option A is wrong because encapsulation is a core pillar.
Option B is wrong because polymorphism is a core pillar.
Option D is wrong because inheritance is a core pillar.'),

(14,'OOPS','Intermediate',
'Which type of inheritance is not supported directly in Java classes?',
'Single',
'Multilevel',
'Multiple',
'Hierarchical',
'C',
'Correct Answer: C.
Java does not support multiple inheritance of classes to avoid ambiguity problems.
Option A is wrong because single inheritance is supported.
Option B is wrong because multilevel inheritance is supported.
Option D is wrong because hierarchical inheritance is supported.'),

(15,'OOPS','Basic',
'What is an object in OOPS?',
'A function',
'An instance of a class',
'A loop structure',
'A compiler',
'B',
'Correct Answer: B.
An object is an instance of a class containing data and behavior.
Option A is wrong because a function defines behavior only.
Option C is wrong because a loop controls iteration.
Option D is wrong because a compiler translates code.'),

(16,'OOPS','Intermediate',
'Which feature allows reusing existing code?',
'Encapsulation',
'Inheritance',
'Abstraction',
'Method hiding',
'B',
'Correct Answer: B.
Inheritance allows a subclass to reuse properties and methods of parent class.
Option A is wrong because encapsulation protects data.
Option C is wrong because abstraction hides complexity.
Option D is wrong because method hiding is different from reuse.'),

(17,'OOPS','Advanced',
'What problem does multiple inheritance cause?',
'Memory leak',
'Dangling pointer',
'Diamond problem',
'Stack overflow',
'C',
'Correct Answer: C.
Multiple inheritance may cause diamond problem where ambiguity occurs due to same base class.
Option A is wrong because memory leak relates to memory management.
Option B is wrong because dangling pointer relates to invalid memory reference.
Option D is wrong because stack overflow relates to recursion depth.'),

(18,'OOPS','Basic',
'Which method has the same name as class?',
'Destructor',
'Constructor',
'Static method',
'Final method',
'B',
'Correct Answer: B.
Constructor has same name as class and initializes object.
Option A is wrong because destructor is used for cleanup.
Option C is wrong because static method belongs to class not object.
Option D is wrong because final method cannot be overridden.'),

(19,'OOPS','Intermediate',
'What is runtime polymorphism achieved through?',
'Method overloading',
'Method overriding',
'Constructor overloading',
'Encapsulation',
'B',
'Correct Answer: B.
Runtime polymorphism is achieved using method overriding.
Option A is wrong because overloading is compile-time polymorphism.
Option C is wrong because constructor overloading is not runtime behavior.
Option D is wrong because encapsulation hides data.'),

(20,'OOPS','Advanced',
'Which keyword prevents method overriding in Java?',
'static',
'abstract',
'final',
'private',
'C',
'Correct Answer: C.
Final keyword prevents a method from being overridden.
Option A is wrong because static methods can be hidden but not overridden.
Option B is wrong because abstract methods must be overridden.
Option D is wrong because private methods are not visible to subclasses.'),

(21,'OOPS','Basic',
'Which access modifier allows access everywhere?',
'protected',
'default',
'private',
'public',
'D',
'Correct Answer: D.
Public members are accessible from any class.
Option A is wrong because protected limits access to package and subclasses.
Option B is wrong because default restricts to package.
Option C is wrong because private restricts to same class.'),

(22,'OOPS','Intermediate',
'Which concept is represented by IS-A relationship?',
'Composition',
'Aggregation',
'Inheritance',
'Encapsulation',
'C',
'Correct Answer: C.
Inheritance represents IS-A relationship.
Option A is wrong because composition represents HAS-A.
Option B is wrong because aggregation is a weak HAS-A.
Option D is wrong because encapsulation is data protection.'),

(23,'OOPS','Advanced',
'Which keyword refers to current object?',
'super',
'parent',
'this',
'base',
'C',
'Correct Answer: C.
The this keyword refers to current object instance.
Option A is wrong because super refers to parent class.
Option B is wrong because parent is not Java keyword.
Option D is wrong because base is used in C#.'),

(24,'OOPS','Intermediate',
'Which principle improves security of data?',
'Inheritance',
'Encapsulation',
'Overriding',
'Overloading',
'B',
'Correct Answer: B.
Encapsulation hides internal data using access modifiers.
Option A is wrong because inheritance focuses on reuse.
Option C is wrong because overriding changes behavior.
Option D is wrong because overloading changes method signature.'),

(25,'OOPS','Advanced',
'Which SOLID principle allows adding new features without changing existing code?',
'Open Closed Principle',
'Single Responsibility',
'Liskov Substitution',
'Dependency Inversion',
'A',
'Correct Answer: A.
Open Closed Principle states classes should be open for extension but closed for modification.
Option B is wrong because SRP limits responsibility.
Option C is wrong because LSP ensures substitutability.
Option D is wrong because DIP depends on abstractions.'),

(26,'OOPS','Basic',
'Which OOPS concept hides complexity?',
'Polymorphism',
'Abstraction',
'Inheritance',
'Constructor',
'B',
'Correct Answer: B.
Abstraction hides implementation details and exposes essential functionality.
Option A is wrong because polymorphism allows multiple behaviors.
Option C is wrong because inheritance enables reuse.
Option D is wrong because constructor initializes object.'),

(27,'OOPS','Intermediate',
'Which relationship is strong HAS-A?',
'Aggregation',
'Composition',
'Inheritance',
'Polymorphism',
'B',
'Correct Answer: B.
Composition represents strong HAS-A where object lifecycle depends on parent.
Option A is wrong because aggregation is weak HAS-A.
Option C is wrong because inheritance is IS-A.
Option D is wrong because polymorphism relates to behavior.'),

(28,'OOPS','Advanced',
'Which pattern restricts class to one instance?',
'Factory',
'Singleton',
'Decorator',
'Strategy',
'B',
'Correct Answer: B.
Singleton ensures only one object instance exists.
Option A is wrong because factory creates multiple objects.
Option C is wrong because decorator adds behavior.
Option D is wrong because strategy changes algorithm.'),

(29,'OOPS','Intermediate',
'Which type of binding occurs in overriding?',
'Static binding',
'Early binding',
'Dynamic binding',
'Compile binding',
'C',
'Correct Answer: C.
Method overriding uses dynamic binding resolved at runtime.
Option A is wrong because static binding occurs at compile time.
Option B is wrong because early binding means compile-time resolution.
Option D is wrong because compile binding refers to overloading.'),

(30,'OOPS','Advanced',
'Which principle reduces tight coupling?',
'Dependency Inversion',
'Inheritance',
'Private constructor',
'Static variable',
'A',
'Correct Answer: A.
Dependency Inversion promotes dependency on abstractions reducing coupling.
Option B is wrong because inheritance can increase coupling.
Option C is wrong because private constructor limits instantiation only.
Option D is wrong because static variables increase coupling.')
;

(31,'OOPS','Intermediate',
'What is aggregation in OOPS?',
'A strong ownership relationship',
'A weak HAS-A relationship',
'An IS-A relationship',
'A type of polymorphism',
'B',
'Correct Answer: B.
Aggregation represents a weak HAS-A relationship where the child object can exist independently of the parent.
Option A is wrong because strong ownership refers to composition.
Option C is wrong because IS-A represents inheritance.
Option D is wrong because aggregation is a structural relationship, not polymorphism.'),

(32,'OOPS','Advanced',
'What is the Diamond Problem?',
'A memory allocation issue',
'A method duplication error',
'A conflict caused by multiple inheritance',
'A circular dependency error',
'C',
'Correct Answer: C.
The Diamond Problem occurs in multiple inheritance when two parent classes inherit from the same base class and a child inherits from both, causing ambiguity.
Option A is wrong because it relates to memory management.
Option B is wrong because duplication is not the main issue, ambiguity is.
Option D is wrong because circular dependency is a different architectural issue.'),

(33,'OOPS','Basic',
'Which of the following can have abstract methods?',
'Concrete class',
'Abstract class',
'Final class',
'Static class',
'B',
'Correct Answer: B.
Abstract classes can contain abstract methods that must be implemented by subclasses.
Option A is wrong because concrete classes must provide implementation.
Option C is wrong because final classes cannot be extended.
Option D is wrong because static classes cannot define abstract behavior.'),

(34,'OOPS','Intermediate',
'Which keyword is used to call parent constructor in Java?',
'this()',
'super()',
'parent()',
'base()',
'B',
'Correct Answer: B.
super() is used to call the constructor of the parent class.
Option A is wrong because this() calls another constructor in same class.
Option C is wrong because parent() is not a Java keyword.
Option D is wrong because base() is used in C#, not Java.'),

(35,'OOPS','Advanced',
'Which design pattern is used to define a family of algorithms?',
'Observer',
'Strategy',
'Singleton',
'Factory',
'B',
'Correct Answer: B.
Strategy pattern allows selecting an algorithm at runtime from a family of algorithms.
Option A is wrong because Observer handles event notifications.
Option C is wrong because Singleton restricts instance creation.
Option D is wrong because Factory handles object creation.'),

(36,'OOPS','Basic',
'Which concept allows different objects to respond differently to same method call?',
'Encapsulation',
'Abstraction',
'Polymorphism',
'Inheritance',
'C',
'Correct Answer: C.
Polymorphism allows different implementations of the same method.
Option A is wrong because encapsulation hides data.
Option B is wrong because abstraction hides implementation.
Option D is wrong because inheritance enables reuse, not behavior variation alone.'),

(37,'OOPS','Intermediate',
'Which of the following increases flexibility in software design?',
'Hard coding',
'Loose coupling',
'Global variables',
'Tight binding',
'B',
'Correct Answer: B.
Loose coupling makes systems flexible and easier to maintain.
Option A is wrong because hard coding reduces flexibility.
Option C is wrong because global variables increase dependency.
Option D is wrong because tight binding reduces adaptability.'),

(38,'OOPS','Advanced',
'Which principle states a class should have only one reason to change?',
'Open Closed Principle',
'Single Responsibility Principle',
'Liskov Substitution Principle',
'Dependency Inversion Principle',
'B',
'Correct Answer: B.
Single Responsibility Principle states a class should have one responsibility.
Option A is wrong because OCP focuses on extension without modification.
Option C is wrong because LSP ensures substitutability.
Option D is wrong because DIP focuses on abstraction dependency.'),

(39,'OOPS','Basic',
'Which method is automatically called when object is created?',
'Destructor',
'Constructor',
'Finalize',
'Main',
'B',
'Correct Answer: B.
Constructor runs automatically during object creation.
Option A is wrong because destructor runs during destruction.
Option C is wrong because finalize is for garbage collection in Java.
Option D is wrong because main is entry point of program.'),

(40,'OOPS','Intermediate',
'Which keyword allows subclass to access protected members?',
'private',
'public',
'protected',
'static',
'C',
'Correct Answer: C.
Protected allows access within same package and subclasses.
Option A is wrong because private restricts to same class.
Option B is wrong because public allows access everywhere.
Option D is wrong because static defines class-level member.'),

(41,'OOPS','Advanced',
'Which concept ensures derived class maintains base class behavior contract?',
'Encapsulation',
'Liskov Substitution Principle',
'Abstraction',
'Overloading',
'B',
'Correct Answer: B.
LSP ensures subclass can replace base class without altering expected behavior.
Option A is wrong because encapsulation protects data.
Option C is wrong because abstraction hides details.
Option D is wrong because overloading is compile-time polymorphism.'),

(42,'OOPS','Basic',
'Which OOPS feature reduces code redundancy?',
'Inheritance',
'Overloading',
'Private methods',
'Static variables',
'A',
'Correct Answer: A.
Inheritance promotes code reuse and reduces duplication.
Option B is wrong because overloading does not reduce redundancy.
Option C is wrong because private methods restrict access.
Option D is wrong because static variables do not prevent duplication.'),

(43,'OOPS','Intermediate',
'Which concept separates interface from implementation?',
'Encapsulation',
'Abstraction',
'Inheritance',
'Composition',
'B',
'Correct Answer: B.
Abstraction separates interface from implementation details.
Option A is wrong because encapsulation binds data and methods.
Option C is wrong because inheritance creates hierarchy.
Option D is wrong because composition represents object containment.'),

(44,'OOPS','Advanced',
'Which pattern provides a simplified interface to complex subsystem?',
'Adapter',
'Facade',
'Observer',
'Builder',
'B',
'Correct Answer: B.
Facade pattern provides simplified interface to complex systems.
Option A is wrong because adapter converts interface.
Option C is wrong because observer handles event notification.
Option D is wrong because builder constructs complex objects.'),

(45,'OOPS','Basic',
'Which keyword is used to prevent class inheritance?',
'static',
'final',
'abstract',
'private',
'B',
'Correct Answer: B.
Final class cannot be extended.
Option A is wrong because static relates to class-level members.
Option C is wrong because abstract class must be extended.
Option D is wrong because private cannot be applied to top-level class.'),

(46,'OOPS','Intermediate',
'Which binding occurs during compile time?',
'Dynamic binding',
'Runtime binding',
'Late binding',
'Static binding',
'D',
'Correct Answer: D.
Static binding occurs at compile time.
Option A is wrong because dynamic binding occurs at runtime.
Option B is wrong because runtime binding is same as dynamic.
Option C is wrong because late binding also means runtime resolution.'),

(47,'OOPS','Advanced',
'Which pattern allows adding responsibilities dynamically?',
'Decorator',
'Singleton',
'Factory',
'Proxy',
'A',
'Correct Answer: A.
Decorator pattern adds new functionality dynamically without modifying original class.
Option B is wrong because singleton restricts instance count.
Option C is wrong because factory creates objects.
Option D is wrong because proxy controls access.'),

(48,'OOPS','Basic',
'Which concept protects data from unauthorized access?',
'Inheritance',
'Encapsulation',
'Overriding',
'Aggregation',
'B',
'Correct Answer: B.
Encapsulation protects data using access modifiers.
Option A is wrong because inheritance focuses on reuse.
Option C is wrong because overriding changes behavior.
Option D is wrong because aggregation defines relationship.'),

(49,'OOPS','Intermediate',
'Which method cannot be overridden?',
'Virtual method',
'Abstract method',
'Final method',
'Protected method',
'C',
'Correct Answer: C.
Final methods cannot be overridden in subclass.
Option A is wrong because virtual methods are designed to be overridden.
Option B is wrong because abstract methods must be overridden.
Option D is wrong because protected methods can be overridden.'),

(50,'OOPS','Advanced',
'Which principle suggests high-level modules should not depend on low-level modules?',
'Single Responsibility Principle',
'Open Closed Principle',
'Dependency Inversion Principle',
'Encapsulation',
'C',
'Correct Answer: C.
Dependency Inversion Principle states high-level modules should depend on abstractions, not concrete implementations.
Option A is wrong because SRP focuses on single responsibility.
Option B is wrong because OCP focuses on extension without modification.
Option D is wrong because encapsulation hides internal data.')
;

(51,'OOPS','Intermediate',
'Which of the following best describes composition?',
'Objects exist independently of each other',
'Strong ownership where child cannot exist without parent',
'Multiple inheritance mechanism',
'Method overriding concept',
'B',
'Correct Answer: B.
Composition represents strong ownership where the contained object cannot exist independently of the container.
Option A is wrong because independent existence describes aggregation.
Option C is wrong because composition is not inheritance.
Option D is wrong because overriding is related to polymorphism.'),

(52,'OOPS','Basic',
'Which OOPS principle is used to achieve data security?',
'Encapsulation',
'Inheritance',
'Polymorphism',
'Overloading',
'A',
'Correct Answer: A.
Encapsulation restricts direct access to data using access modifiers.
Option B is wrong because inheritance promotes reuse.
Option C is wrong because polymorphism enables multiple behaviors.
Option D is wrong because overloading changes method signature.'),

(53,'OOPS','Advanced',
'Which design pattern ensures controlled access to an object?',
'Proxy',
'Builder',
'Factory',
'Strategy',
'A',
'Correct Answer: A.
Proxy pattern controls access to another object.
Option B is wrong because builder constructs complex objects.
Option C is wrong because factory creates objects.
Option D is wrong because strategy defines interchangeable algorithms.'),

(54,'OOPS','Intermediate',
'Which concept allows a subclass to provide specific implementation of a method defined in parent?',
'Overloading',
'Overriding',
'Encapsulation',
'Abstraction',
'B',
'Correct Answer: B.
Method overriding allows subclass to redefine parent method behavior.
Option A is wrong because overloading occurs in same class.
Option C is wrong because encapsulation hides data.
Option D is wrong because abstraction hides implementation.'),

(55,'OOPS','Basic',
'Which keyword is used to define a class in Java?',
'object',
'define',
'class',
'struct',
'C',
'Correct Answer: C.
The class keyword defines a class in Java.
Option A is wrong because object is not a keyword.
Option B is wrong because define is not Java syntax.
Option D is wrong because struct is used in C/C++.'),

(56,'OOPS','Advanced',
'Which SOLID principle ensures subclass should extend without modifying base behavior?',
'Liskov Substitution Principle',
'Single Responsibility Principle',
'Open Closed Principle',
'Dependency Inversion Principle',
'A',
'Correct Answer: A.
LSP ensures subclasses maintain expected behavior of base class.
Option B is wrong because SRP deals with responsibilities.
Option C is wrong because OCP focuses on extension without modification.
Option D is wrong because DIP deals with abstraction dependency.'),

(57,'OOPS','Intermediate',
'Which access modifier allows visibility within same package only?',
'default',
'private',
'public',
'protected',
'A',
'Correct Answer: A.
Default access allows visibility only within same package.
Option B is wrong because private restricts to same class.
Option C is wrong because public allows global access.
Option D is wrong because protected allows subclass access outside package.'),

(58,'OOPS','Advanced',
'Which pattern is used when object creation is complex and step-by-step?',
'Observer',
'Builder',
'Singleton',
'Adapter',
'B',
'Correct Answer: B.
Builder pattern constructs complex objects step-by-step.
Option A is wrong because observer handles notifications.
Option C is wrong because singleton restricts instance count.
Option D is wrong because adapter converts interface.'),

(59,'OOPS','Basic',
'Which concept represents behavior sharing?',
'Inheritance',
'Encapsulation',
'Private method',
'Constructor',
'A',
'Correct Answer: A.
Inheritance allows sharing of behavior between classes.
Option B is wrong because encapsulation hides data.
Option C is wrong because private methods limit access.
Option D is wrong because constructor initializes object.'),

(60,'OOPS','Advanced',
'Which principle suggests classes should depend on interfaces rather than concrete classes?',
'Dependency Inversion Principle',
'Single Responsibility Principle',
'Polymorphism',
'Aggregation',
'A',
'Correct Answer: A.
Dependency Inversion Principle states modules should depend on abstractions.
Option B is wrong because SRP limits responsibility.
Option C is wrong because polymorphism allows multiple behaviors.
Option D is wrong because aggregation is relationship type.'),

(61,'OOPS','Intermediate',
'Which concept allows method to have same name but different parameter list?',
'Overriding',
'Overloading',
'Encapsulation',
'Abstraction',
'B',
'Correct Answer: B.
Method overloading allows same method name with different parameters.
Option A is wrong because overriding changes implementation in subclass.
Option C is wrong because encapsulation hides data.
Option D is wrong because abstraction hides complexity.'),

(62,'OOPS','Advanced',
'Which design pattern provides notification mechanism between objects?',
'Observer',
'Facade',
'Decorator',
'Factory',
'A',
'Correct Answer: A.
Observer pattern defines one-to-many dependency for notifications.
Option B is wrong because facade simplifies interface.
Option C is wrong because decorator adds responsibilities.
Option D is wrong because factory handles creation.'),

(63,'OOPS','Basic',
'Which concept hides unnecessary details from user?',
'Abstraction',
'Inheritance',
'Overloading',
'Static binding',
'A',
'Correct Answer: A.
Abstraction hides implementation complexity.
Option B is wrong because inheritance enables reuse.
Option C is wrong because overloading changes method parameters.
Option D is wrong because static binding occurs at compile time.'),

(64,'OOPS','Intermediate',
'Which keyword refers to parent class method?',
'super',
'this',
'base',
'parent',
'A',
'Correct Answer: A.
super refers to parent class members.
Option B is wrong because this refers to current object.
Option C is wrong because base is used in C#.
Option D is wrong because parent is not Java keyword.'),

(65,'OOPS','Advanced',
'Which pattern is used to convert one interface into another?',
'Adapter',
'Builder',
'Strategy',
'Singleton',
'A',
'Correct Answer: A.
Adapter converts one interface into another expected by client.
Option B is wrong because builder constructs objects.
Option C is wrong because strategy changes algorithm.
Option D is wrong because singleton restricts instance.'),

(66,'OOPS','Basic',
'Which function runs automatically when object is created?',
'Main',
'Destructor',
'Constructor',
'Finalize',
'C',
'Correct Answer: C.
Constructor initializes object upon creation.
Option A is wrong because main starts program.
Option B is wrong because destructor runs during destruction.
Option D is wrong because finalize is Java GC method.'),

(67,'OOPS','Intermediate',
'Which type of relationship is weak HAS-A?',
'Composition',
'Aggregation',
'Inheritance',
'Encapsulation',
'B',
'Correct Answer: B.
Aggregation is weak HAS-A where child can exist independently.
Option A is wrong because composition is strong HAS-A.
Option C is wrong because inheritance is IS-A.
Option D is wrong because encapsulation hides data.'),

(68,'OOPS','Advanced',
'Which principle promotes extension without modifying existing code?',
'Open Closed Principle',
'Single Responsibility',
'Liskov Substitution',
'Encapsulation',
'A',
'Correct Answer: A.
OCP allows adding new functionality without changing existing code.
Option B is wrong because SRP limits responsibilities.
Option C is wrong because LSP ensures substitutability.
Option D is wrong because encapsulation protects data.'),

(69,'OOPS','Basic',
'Which OOPS feature allows dynamic behavior at runtime?',
'Encapsulation',
'Runtime polymorphism',
'Constructor',
'Overloading',
'B',
'Correct Answer: B.
Runtime polymorphism allows dynamic method selection during execution.
Option A is wrong because encapsulation hides data.
Option C is wrong because constructor initializes object.
Option D is wrong because overloading is compile-time.'),

(70,'OOPS','Advanced',
'Which pattern is used to add new behavior without altering existing code structure?',
'Decorator',
'Singleton',
'Factory',
'Facade',
'A',
'Correct Answer: A.
Decorator adds behavior dynamically without modifying original class.
Option B is wrong because singleton limits instance.
Option C is wrong because factory handles object creation.
Option D is wrong because facade simplifies subsystem interface.')
;

(71,'OOPS','Intermediate',
'Which type of inheritance involves a chain of classes?',
'Multiple inheritance',
'Multilevel inheritance',
'Hierarchical inheritance',
'Hybrid inheritance',
'B',
'Correct Answer: B.
Multilevel inheritance occurs when a class inherits from a class which itself inherits from another class, forming a chain.
Option A is wrong because multiple inheritance involves more than one parent.
Option C is wrong because hierarchical inheritance has multiple subclasses from one parent.
Option D is wrong because hybrid inheritance combines more than one type of inheritance.'),

(72,'OOPS','Basic',
'Which keyword makes a method mandatory to override in subclass?',
'static',
'abstract',
'final',
'private',
'B',
'Correct Answer: B.
Abstract methods must be implemented by subclasses.
Option A is wrong because static methods are not overridden in runtime polymorphism.
Option C is wrong because final prevents overriding.
Option D is wrong because private methods are not visible to subclasses.'),

(73,'OOPS','Advanced',
'Which pattern separates object construction from its representation?',
'Factory',
'Builder',
'Observer',
'Prototype',
'B',
'Correct Answer: B.
Builder pattern separates construction logic from representation.
Option A is wrong because factory hides creation logic but not step-by-step construction.
Option C is wrong because observer handles notifications.
Option D is wrong because prototype copies existing objects.'),

(74,'OOPS','Intermediate',
'Which binding occurs at runtime?',
'Static binding',
'Early binding',
'Dynamic binding',
'Compile binding',
'C',
'Correct Answer: C.
Dynamic binding resolves method calls at runtime.
Option A is wrong because static binding occurs at compile time.
Option B is wrong because early binding is compile-time.
Option D is wrong because compile binding is same as static binding.'),

(75,'OOPS','Basic',
'Which principle allows same interface but different implementation?',
'Polymorphism',
'Encapsulation',
'Aggregation',
'Constructor',
'A',
'Correct Answer: A.
Polymorphism allows same method name to have different implementations.
Option B is wrong because encapsulation hides data.
Option C is wrong because aggregation defines object relationship.
Option D is wrong because constructor initializes object.'),

(76,'OOPS','Advanced',
'Which pattern creates new object by copying an existing object?',
'Prototype',
'Factory',
'Decorator',
'Strategy',
'A',
'Correct Answer: A.
Prototype pattern creates new objects by cloning existing instances.
Option B is wrong because factory creates objects without cloning.
Option C is wrong because decorator adds behavior.
Option D is wrong because strategy selects algorithm.'),

(77,'OOPS','Intermediate',
'Which concept restricts direct access to object data?',
'Inheritance',
'Encapsulation',
'Polymorphism',
'Overloading',
'B',
'Correct Answer: B.
Encapsulation protects data using private variables and public methods.
Option A is wrong because inheritance focuses on reuse.
Option C is wrong because polymorphism changes behavior.
Option D is wrong because overloading changes parameter list.'),

(78,'OOPS','Advanced',
'Which principle ensures software entities should be open for extension but closed for modification?',
'Single Responsibility',
'Dependency Inversion',
'Open Closed Principle',
'Liskov Substitution',
'C',
'Correct Answer: C.
Open Closed Principle allows adding new features without modifying existing code.
Option A is wrong because SRP focuses on one responsibility.
Option B is wrong because DIP focuses on abstraction.
Option D is wrong because LSP ensures substitutability.'),

(79,'OOPS','Basic',
'Which keyword is used to prevent method overriding?',
'abstract',
'final',
'protected',
'virtual',
'B',
'Correct Answer: B.
Final method cannot be overridden.
Option A is wrong because abstract methods must be overridden.
Option C is wrong because protected allows overriding.
Option D is wrong because virtual allows overriding in C++.'),

(80,'OOPS','Advanced',
'Which design pattern allows behavior to be selected at runtime?',
'Strategy',
'Singleton',
'Facade',
'Builder',
'A',
'Correct Answer: A.
Strategy pattern allows selecting algorithm dynamically at runtime.
Option B is wrong because singleton restricts instance.
Option C is wrong because facade simplifies subsystem.
Option D is wrong because builder constructs objects.'),

(81,'OOPS','Intermediate',
'Which relationship indicates "uses-a" relationship?',
'Dependency',
'Inheritance',
'Composition',
'Polymorphism',
'A',
'Correct Answer: A.
Dependency indicates a temporary usage relationship.
Option B is wrong because inheritance is IS-A.
Option C is wrong because composition is strong HAS-A.
Option D is wrong because polymorphism is behavior concept.'),

(82,'OOPS','Advanced',
'Which pattern provides global access to a single object?',
'Observer',
'Factory',
'Singleton',
'Adapter',
'C',
'Correct Answer: C.
Singleton ensures one instance with global access.
Option A is wrong because observer manages notifications.
Option B is wrong because factory creates multiple objects.
Option D is wrong because adapter converts interface.'),

(83,'OOPS','Basic',
'Which method cleans up resources in C++?',
'Constructor',
'Destructor',
'Finalize',
'Main',
'B',
'Correct Answer: B.
Destructor releases resources when object goes out of scope.
Option A is wrong because constructor initializes object.
Option C is wrong because finalize is Java-specific.
Option D is wrong because main starts program.'),

(84,'OOPS','Intermediate',
'Which concept promotes reusability?',
'Inheritance',
'Private methods',
'Static variables',
'Hard coding',
'A',
'Correct Answer: A.
Inheritance promotes code reuse.
Option B is wrong because private methods restrict access.
Option C is wrong because static variables increase coupling.
Option D is wrong because hard coding reduces flexibility.'),

(85,'OOPS','Advanced',
'Which pattern acts as a mediator between objects?',
'Mediator',
'Decorator',
'Builder',
'Prototype',
'A',
'Correct Answer: A.
Mediator pattern centralizes communication between objects.
Option B is wrong because decorator adds responsibilities.
Option C is wrong because builder constructs objects.
Option D is wrong because prototype clones objects.'),

(86,'OOPS','Basic',
'Which OOPS principle is achieved using access modifiers?',
'Encapsulation',
'Polymorphism',
'Inheritance',
'Abstraction',
'A',
'Correct Answer: A.
Encapsulation uses access modifiers to protect data.
Option B is wrong because polymorphism changes behavior.
Option C is wrong because inheritance reuses code.
Option D is wrong because abstraction hides implementation.'),

(87,'OOPS','Advanced',
'Which pattern is used to provide placeholder for another object?',
'Proxy',
'Strategy',
'Factory',
'Observer',
'A',
'Correct Answer: A.
Proxy controls access by acting as placeholder.
Option B is wrong because strategy selects algorithm.
Option C is wrong because factory creates objects.
Option D is wrong because observer handles notifications.'),

(88,'OOPS','Intermediate',
'Which keyword is used to access parent class variables?',
'super',
'this',
'base',
'extends',
'A',
'Correct Answer: A.
super accesses parent class members.
Option B is wrong because this refers to current object.
Option C is wrong because base is C# keyword.
Option D is wrong because extends defines inheritance.'),

(89,'OOPS','Basic',
'Which concept helps manage complexity?',
'Abstraction',
'Constructor',
'Static binding',
'Final class',
'A',
'Correct Answer: A.
Abstraction hides unnecessary complexity.
Option B is wrong because constructor initializes object.
Option C is wrong because static binding resolves at compile time.
Option D is wrong because final class prevents inheritance.'),

(90,'OOPS','Advanced',
'Which pattern ensures objects notify dependents automatically?',
'Observer',
'Facade',
'Decorator',
'Adapter',
'A',
'Correct Answer: A.
Observer pattern provides automatic notification.
Option B is wrong because facade simplifies subsystem.
Option C is wrong because decorator adds behavior.
Option D is wrong because adapter converts interface.'),

(91,'OOPS','Intermediate',
'Which feature allows extending existing class behavior?',
'Inheritance',
'Private constructor',
'Static variable',
'Final method',
'A',
'Correct Answer: A.
Inheritance allows extension of existing class functionality.
Option B is wrong because private constructor restricts instantiation.
Option C is wrong because static variable is class-level.
Option D is wrong because final method prevents overriding.'),

(92,'OOPS','Advanced',
'Which principle reduces direct dependency between modules?',
'Dependency Inversion Principle',
'Overloading',
'Encapsulation',
'Constructor',
'A',
'Correct Answer: A.
DIP reduces direct dependency by depending on abstractions.
Option B is wrong because overloading changes signature.
Option C is wrong because encapsulation hides data.
Option D is wrong because constructor initializes object.'),

(93,'OOPS','Basic',
'Which keyword defines abstract class in Java?',
'interface',
'abstract',
'final',
'extends',
'B',
'Correct Answer: B.
Abstract keyword defines abstract class.
Option A is wrong because interface is different structure.
Option C is wrong because final prevents inheritance.
Option D is wrong because extends is for inheritance.'),

(94,'OOPS','Advanced',
'Which pattern defines one-to-many dependency?',
'Observer',
'Factory',
'Builder',
'Singleton',
'A',
'Correct Answer: A.
Observer defines one-to-many dependency.
Option B is wrong because factory creates objects.
Option C is wrong because builder constructs objects.
Option D is wrong because singleton restricts instance.'),

(95,'OOPS','Intermediate',
'Which concept allows same function name with different parameters?',
'Overloading',
'Overriding',
'Encapsulation',
'Abstraction',
'A',
'Correct Answer: A.
Overloading allows different parameter lists.
Option B is wrong because overriding changes implementation.
Option C is wrong because encapsulation hides data.
Option D is wrong because abstraction hides details.'),

(96,'OOPS','Advanced',
'Which pattern allows adding responsibilities at runtime?',
'Decorator',
'Singleton',
'Facade',
'Prototype',
'A',
'Correct Answer: A.
Decorator adds behavior dynamically.
Option B is wrong because singleton restricts instance.
Option C is wrong because facade simplifies interface.
Option D is wrong because prototype clones object.'),

(97,'OOPS','Basic',
'Which keyword prevents class from being extended?',
'final',
'abstract',
'protected',
'static',
'A',
'Correct Answer: A.
Final class cannot be inherited.
Option B is wrong because abstract must be extended.
Option C is wrong because protected is access modifier.
Option D is wrong because static is class-level keyword.'),

(98,'OOPS','Advanced',
'Which pattern simplifies complex subsystem interface?',
'Facade',
'Decorator',
'Strategy',
'Observer',
'A',
'Correct Answer: A.
Facade provides simplified interface.
Option B is wrong because decorator adds responsibilities.
Option C is wrong because strategy selects algorithm.
Option D is wrong because observer manages notifications.'),

(99,'OOPS','Intermediate',
'Which type of polymorphism occurs at compile time?',
'Runtime polymorphism',
'Method overriding',
'Method overloading',
'Dynamic binding',
'C',
'Correct Answer: C.
Method overloading is compile-time polymorphism.
Option A is wrong because runtime polymorphism occurs during execution.
Option B is wrong because overriding is runtime polymorphism.
Option D is wrong because dynamic binding is runtime resolution.'),

(100,'OOPS','Advanced',
'Which principle ensures a class should not be forced to implement unused methods?',
'Interface Segregation Principle',
'Open Closed Principle',
'Single Responsibility Principle',
'Liskov Substitution Principle',
'A',
'Correct Answer: A.
Interface Segregation Principle states clients should not depend on methods they do not use.
Option B is wrong because OCP focuses on extension without modification.
Option C is wrong because SRP focuses on single responsibility.
Option D is wrong because LSP ensures substitutability.')
;

(101,'OOPS','Advanced',
'Which OOPS principle allows different classes to be treated as instances of the same parent class?',
'Encapsulation',
'Abstraction',
'Polymorphism',
'Composition',
'C',
'Correct Answer: C.
Polymorphism allows objects of different classes to be treated as objects of a common superclass, typically through method overriding or interfaces.
Why Option A is wrong: Encapsulation is about hiding internal data, not treating objects uniformly.
Why Option B is wrong: Abstraction hides implementation details but does not enable object substitution.
Why Option D is wrong: Composition is about "has-a" relationships, not runtime behavior substitution.')

(102,'OOPS','Advanced',
'Which keyword is used in Java to prevent method overriding?',
'final',
'static',
'const',
'private',
'A',
'Correct Answer: A.
The final keyword prevents a method from being overridden in subclasses.
Why Option B is wrong: static methods are hidden, not overridden.
Why Option C is wrong: Java does not use const for methods.
Why Option D is wrong: private methods are not visible to subclasses, so they cannot be overridden, but private itself does not conceptually prevent overriding like final.')

(103,'OOPS','Advanced',
'Which concept is demonstrated when a class contains an object of another class?',
'Inheritance',
'Composition',
'Polymorphism',
'Abstraction',
'B',
'Correct Answer: B.
Composition represents a "has-a" relationship where one class contains another as a member.
Why Option A is wrong: Inheritance is an "is-a" relationship.
Why Option C is wrong: Polymorphism is about behavior at runtime.
Why Option D is wrong: Abstraction hides complexity but does not imply containment.')

(104,'OOPS','Advanced',
'Method overloading is resolved at which time?',
'Runtime',
'Compile time',
'Link time',
'Execution time',
'B',
'Correct Answer: B.
Method overloading is resolved at compile time based on method signature.
Why Option A is wrong: Runtime resolution applies to overriding.
Why Option C is wrong: Link time is not used for overloading resolution.
Why Option D is wrong: Execution time refers to runtime, not compile-time binding.')

(105,'OOPS','Advanced',
'Which feature enables dynamic method dispatch?',
'Method Overloading',
'Method Overriding',
'Static Binding',
'Constructor Chaining',
'B',
'Correct Answer: B.
Method overriding enables dynamic method dispatch at runtime.
Why Option A is wrong: Overloading is compile-time polymorphism.
Why Option C is wrong: Static binding occurs at compile time.
Why Option D is wrong: Constructor chaining relates to constructor calls.')

(106,'OOPS','Advanced',
'Which access modifier provides maximum restriction?',
'public',
'protected',
'default',
'private',
'D',
'Correct Answer: D.
private provides the highest level of restriction within the class only.
Why Option A is wrong: public allows access everywhere.
Why Option B is wrong: protected allows subclass access.
Why Option C is wrong: default allows package-level access.')

(107,'OOPS','Advanced',
'What is the main purpose of an interface?',
'Store state',
'Provide multiple inheritance',
'Define behavior contracts',
'Increase memory usage',
'C',
'Correct Answer: C.
Interfaces define contracts that implementing classes must follow.
Why Option A is wrong: Interfaces typically do not store state.
Why Option B is wrong: Multiple inheritance is a side benefit, not the main purpose.
Why Option D is wrong: Interfaces do not increase memory usage.')

(108,'OOPS','Advanced',
'Which OOPS concept improves code reusability?',
'Inheritance',
'Encapsulation',
'Abstraction',
'Overloading',
'A',
'Correct Answer: A.
Inheritance allows reuse of existing class functionality.
Why Option B is wrong: Encapsulation protects data.
Why Option C is wrong: Abstraction hides implementation.
Why Option D is wrong: Overloading improves flexibility, not reuse.')

(109,'OOPS','Advanced',
'What happens if a subclass does not override an inherited method?',
'Compile error',
'Runtime error',
'Parent class method executes',
'Program crashes',
'C',
'Correct Answer: C.
If not overridden, the parent class method is inherited and executed.
Why Option A is wrong: It is not mandatory to override.
Why Option B is wrong: No runtime error occurs.
Why Option D is wrong: The program runs normally.')

(110,'OOPS','Advanced',
'Which keyword refers to the current object?',
'super',
'this',
'current',
'self',
'B',
'Correct Answer: B.
this refers to the current object instance.
Why Option A is wrong: super refers to parent class.
Why Option C is wrong: current is not a Java keyword.
Why Option D is wrong: self is used in Python, not Java.')

(111,'OOPS','Advanced',
'Which keyword calls parent class constructor?',
'this',
'base',
'super',
'parent',
'C',
'Correct Answer: C.
super calls the parent class constructor.
Why Option A is wrong: this calls current class constructor.
Why Option B is wrong: base is used in C#.
Why Option D is wrong: parent is not a Java keyword.')

(112,'OOPS','Advanced',
'Which type of inheritance is not supported in Java with classes?',
'Single',
'Multiple',
'Multilevel',
'Hierarchical',
'B',
'Correct Answer: B.
Java does not support multiple inheritance with classes to avoid ambiguity.
Why Option A is wrong: Single inheritance is supported.
Why Option C is wrong: Multilevel is supported.
Why Option D is wrong: Hierarchical is supported.')

(113,'OOPS','Advanced',
'What is tight coupling?',
'Classes are independent',
'Classes depend heavily on each other',
'Classes are abstract',
'Classes are encapsulated',
'B',
'Correct Answer: B.
Tight coupling means classes are highly dependent on each other.
Why Option A is wrong: That describes loose coupling.
Why Option C is wrong: Abstraction is unrelated.
Why Option D is wrong: Encapsulation hides data, not dependency.')

(114,'OOPS','Advanced',
'Which principle promotes loose coupling?',
'Encapsulation',
'Abstraction',
'Polymorphism',
'Dependency Injection',
'D',
'Correct Answer: D.
Dependency Injection reduces tight coupling between classes.
Why Option A is wrong: Encapsulation hides data.
Why Option B is wrong: Abstraction simplifies design.
Why Option C is wrong: Polymorphism changes behavior.')

(115,'OOPS','Advanced',
'What is constructor overloading?',
'Same constructor name different parameters',
'Constructor overriding',
'Constructor inheritance',
'Deleting constructor',
'A',
'Correct Answer: A.
Constructor overloading means multiple constructors with different parameter lists.
Why Option B is wrong: Constructors cannot be overridden.
Why Option C is wrong: Constructors are not inherited.
Why Option D is wrong: Deleting is unrelated.')


(116,'OOPS','Advanced',
'Which OOPS concept allows one object to take many forms?',
'Encapsulation',
'Polymorphism',
'Abstraction',
'Association',
'B',
'Correct Answer: B.
Polymorphism allows an object to behave differently depending on the context, especially through method overriding and interfaces.
Why Option A is wrong: Encapsulation hides data, not behavior variation.
Why Option C is wrong: Abstraction hides implementation details.
Why Option D is wrong: Association defines relationships, not runtime behavior changes.')

(117,'OOPS','Advanced',
'Which relationship represents "is-a" in OOPS?',
'Composition',
'Aggregation',
'Inheritance',
'Dependency',
'C',
'Correct Answer: C.
Inheritance represents an "is-a" relationship (e.g., Dog is-a Animal).
Why Option A is wrong: Composition represents "has-a".
Why Option B is wrong: Aggregation is a weak "has-a" relationship.
Why Option D is wrong: Dependency is a temporary usage relationship.')

(118,'OOPS','Advanced',
'Which binding occurs during runtime?',
'Static binding',
'Early binding',
'Dynamic binding',
'Compile binding',
'C',
'Correct Answer: C.
Dynamic binding resolves method calls at runtime, mainly for overridden methods.
Why Option A is wrong: Static binding happens at compile time.
Why Option B is wrong: Early binding is another term for compile-time binding.
Why Option D is wrong: Compile binding happens before execution.')

(119,'OOPS','Advanced',
'What is the main advantage of encapsulation?',
'Code duplication',
'Data security',
'Multiple inheritance',
'Faster execution',
'B',
'Correct Answer: B.
Encapsulation protects internal data by restricting direct access.
Why Option A is wrong: It reduces duplication, not increases.
Why Option C is wrong: It does not enable multiple inheritance.
Why Option D is wrong: It does not directly affect speed.')

(120,'OOPS','Advanced',
'Which method cannot be overridden?',
'final method',
'abstract method',
'public method',
'protected method',
'A',
'Correct Answer: A.
A final method cannot be overridden in subclasses.
Why Option B is wrong: Abstract methods must be overridden.
Why Option C is wrong: Public methods can be overridden.
Why Option D is wrong: Protected methods can also be overridden.')

(121,'OOPS','Advanced',
'Which keyword prevents class inheritance in Java?',
'private',
'static',
'final',
'sealed',
'C',
'Correct Answer: C.
A final class cannot be extended.
Why Option A is wrong: private restricts access.
Why Option B is wrong: static relates to class-level members.
Why Option D is wrong: sealed is newer and restricts inheritance selectively, but final fully prevents it.')

(122,'OOPS','Advanced',
'What is abstraction mainly achieved using?',
'Interfaces and abstract classes',
'Constructors',
'Static variables',
'Main method',
'A',
'Correct Answer: A.
Abstraction is implemented using interfaces and abstract classes.
Why Option B is wrong: Constructors initialize objects.
Why Option C is wrong: Static variables store shared data.
Why Option D is wrong: Main method is program entry point.')

(123,'OOPS','Advanced',
'Which concept allows code extensibility without modifying existing code?',
'Open/Closed Principle',
'Encapsulation',
'Coupling',
'Compilation',
'A',
'Correct Answer: A.
Open/Closed Principle states software entities should be open for extension but closed for modification.
Why Option B is wrong: Encapsulation hides data.
Why Option C is wrong: Coupling measures dependency.
Why Option D is wrong: Compilation is unrelated.')

(124,'OOPS','Advanced',
'What is method hiding?',
'Overriding static methods',
'Deleting methods',
'Encapsulating methods',
'Abstracting methods',
'A',
'Correct Answer: A.
Static methods are hidden, not overridden.
Why Option B is wrong: Methods cannot be deleted dynamically.
Why Option C is wrong: Encapsulation hides data.
Why Option D is wrong: Abstraction hides implementation.')

(125,'OOPS','Advanced',
'Which principle reduces complexity by exposing only essentials?',
'Abstraction',
'Inheritance',
'Overloading',
'Aggregation',
'A',
'Correct Answer: A.
Abstraction hides unnecessary details.
Why Option B is wrong: Inheritance reuses code.
Why Option C is wrong: Overloading changes method signatures.
Why Option D is wrong: Aggregation defines relationships.')

(126,'OOPS','Advanced',
'What is aggregation?',
'Strong ownership',
'Weak has-a relationship',
'Is-a relationship',
'Method overriding',
'B',
'Correct Answer: B.
Aggregation is a weak "has-a" relationship where objects can exist independently.
Why Option A is wrong: Strong ownership is composition.
Why Option C is wrong: Is-a is inheritance.
Why Option D is wrong: Overriding changes behavior.')

(127,'OOPS','Advanced',
'Which SOLID principle deals with single responsibility?',
'Liskov Substitution',
'Single Responsibility Principle',
'Dependency Inversion',
'Interface Segregation',
'B',
'Correct Answer: B.
SRP states a class should have only one reason to change.
Why Option A is wrong: LSP ensures substitutability.
Why Option C is wrong: DIP reduces dependency.
Why Option D is wrong: ISP splits interfaces.')

(128,'OOPS','Advanced',
'Liskov Substitution Principle ensures:',
'Child replaces parent safely',
'Multiple inheritance',
'Constructor chaining',
'Static binding',
'A',
'Correct Answer: A.
LSP ensures subclass objects can replace parent objects without breaking behavior.
Why Option B is wrong: It does not allow multiple inheritance.
Why Option C is wrong: Constructor chaining is unrelated.
Why Option D is wrong: Static binding is compile-time.')

(129,'OOPS','Advanced',
'Which concept increases flexibility?',
'Hard coding',
'Polymorphism',
'Global variables',
'Static binding',
'B',
'Correct Answer: B.
Polymorphism enables flexible and extensible code.
Why Option A is wrong: Hard coding reduces flexibility.
Why Option C is wrong: Globals increase dependency.
Why Option D is wrong: Static binding reduces flexibility.')

(130,'OOPS','Advanced',
'Which relationship has strong ownership?',
'Association',
'Aggregation',
'Composition',
'Dependency',
'C',
'Correct Answer: C.
Composition implies strong ownership; contained objects cannot exist independently.
Why Option A is wrong: Association is general relation.
Why Option B is wrong: Aggregation is weak ownership.
Why Option D is wrong: Dependency is temporary usage.')

(131,'OOPS','Advanced',
'Which keyword is used for abstract method declaration?',
'abstract',
'final',
'static',
'private',
'A',
'Correct Answer: A.
Abstract keyword declares a method without implementation.
Why Option B is wrong: final prevents overriding.
Why Option C is wrong: static belongs to class.
Why Option D is wrong: private restricts access.')

(132,'OOPS','Advanced',
'Which is an example of runtime polymorphism?',
'Method Overriding',
'Method Overloading',
'Constructor Overloading',
'Static method',
'A',
'Correct Answer: A.
Overriding is resolved at runtime.
Why Option B is wrong: Overloading is compile-time.
Why Option C is wrong: Constructor overloading is compile-time.
Why Option D is wrong: Static methods use static binding.')

(133,'OOPS','Advanced',
'Which principle promotes interface-specific design?',
'ISP',
'LSP',
'SRP',
'OCP',
'A',
'Correct Answer: A.
Interface Segregation Principle avoids forcing classes to implement unused methods.
Why Option B is wrong: LSP ensures substitutability.
Why Option C is wrong: SRP ensures one responsibility.
Why Option D is wrong: OCP deals with extension.')

(134,'OOPS','Advanced',
'Dependency Inversion Principle suggests:',
'Depend on abstractions',
'Depend on concrete classes',
'Use global variables',
'Avoid interfaces',
'A',
'Correct Answer: A.
DIP promotes depending on abstractions rather than concrete implementations.
Why Option B is wrong: It increases coupling.
Why Option C is wrong: Globals increase tight coupling.
Why Option D is wrong: Interfaces are encouraged.')

(135,'OOPS','Advanced',
'Which concept allows object interaction?',
'Association',
'Abstraction',
'Overloading',
'Encapsulation',
'A',
'Correct Answer: A.
Association defines how objects communicate.
Why Option B is wrong: Abstraction hides details.
Why Option C is wrong: Overloading changes parameters.
Why Option D is wrong: Encapsulation hides data.')

(136,'OOPS','Advanced',
'Which binding is faster?',
'Dynamic',
'Runtime',
'Static',
'Late',
'C',
'Correct Answer: C.
Static binding is faster because it is resolved at compile time.
Why Option A is wrong: Dynamic binding has runtime overhead.
Why Option B is wrong: Runtime binding equals dynamic.
Why Option D is wrong: Late binding occurs at runtime.')

(137,'OOPS','Advanced',
'Which concept avoids direct data access?',
'Encapsulation',
'Inheritance',
'Overloading',
'Polymorphism',
'A',
'Correct Answer: A.
Encapsulation restricts direct access using private variables.
Why Option B is wrong: Inheritance extends functionality.
Why Option C is wrong: Overloading changes parameters.
Why Option D is wrong: Polymorphism changes behavior.')

(138,'OOPS','Advanced',
'Which is NOT a feature of OOPS?',
'Encapsulation',
'Abstraction',
'Compilation',
'Inheritance',
'C',
'Correct Answer: C.
Compilation is not an OOPS concept.
Why Option A is wrong: Encapsulation is core feature.
Why Option B is wrong: Abstraction is core feature.
Why Option D is wrong: Inheritance is core feature.')

(139,'OOPS','Advanced',
'Which keyword refers parent class variable?',
'super',
'this',
'parent',
'base',
'A',
'Correct Answer: A.
super refers to parent class members.
Why Option B is wrong: this refers current object.
Why Option C is wrong: parent is not Java keyword.
Why Option D is wrong: base is C# keyword.')

(140,'OOPS','Advanced',
'Which improves maintainability?',
'Loose coupling',
'Tight coupling',
'Global state',
'Hard coding',
'A',
'Correct Answer: A.
Loose coupling improves maintainability.
Why Option B is wrong: Tight coupling increases dependency.
Why Option C is wrong: Globals reduce modularity.
Why Option D is wrong: Hard coding reduces flexibility.')

(141,'OOPS','Advanced',
'Which concept ensures data hiding?',
'Encapsulation',
'Association',
'Inheritance',
'Overloading',
'A',
'Correct Answer: A.
Encapsulation hides data via access modifiers.
Why Option B is wrong: Association connects objects.
Why Option C is wrong: Inheritance extends class.
Why Option D is wrong: Overloading changes signature.')

(142,'OOPS','Advanced',
'Which is example of compile-time polymorphism?',
'Overloading',
'Overriding',
'Dynamic dispatch',
'Virtual method',
'A',
'Correct Answer: A.
Overloading is resolved at compile time.
Why Option B is wrong: Overriding is runtime.
Why Option C is wrong: Dynamic dispatch is runtime.
Why Option D is wrong: Virtual methods support runtime binding.')

(143,'OOPS','Advanced',
'Which concept allows extension without modifying original class?',
'Open Closed Principle',
'SRP',
'LSP',
'ISP',
'A',
'Correct Answer: A.
OCP allows adding new functionality without modifying existing code.
Why Option B is wrong: SRP limits responsibility.
Why Option C is wrong: LSP ensures substitutability.
Why Option D is wrong: ISP splits interfaces.')

(144,'OOPS','Advanced',
'Which relationship is temporary usage?',
'Dependency',
'Composition',
'Inheritance',
'Aggregation',
'A',
'Correct Answer: A.
Dependency is short-term relationship.
Why Option B is wrong: Composition is strong ownership.
Why Option C is wrong: Inheritance is permanent.
Why Option D is wrong: Aggregation is structural.')

(145,'OOPS','Advanced',
'Which prevents subclass from changing behavior?',
'final method',
'abstract method',
'virtual method',
'public method',
'A',
'Correct Answer: A.
final method cannot be overridden.
Why Option B is wrong: Abstract must be overridden.
Why Option C is wrong: Virtual supports overriding.
Why Option D is wrong: Public does not prevent overriding.')

(146,'OOPS','Advanced',
'Which is strong form of aggregation?',
'Composition',
'Association',
'Dependency',
'Overloading',
'A',
'Correct Answer: A.
Composition is strong aggregation.
Why Option B is wrong: Association is generic relation.
Why Option C is wrong: Dependency is temporary.
Why Option D is wrong: Overloading unrelated.')

(147,'OOPS','Advanced',
'Which promotes flexible architecture?',
'Interfaces',
'Global variables',
'Static binding',
'Hard coding',
'A',
'Correct Answer: A.
Interfaces allow flexible and extensible design.
Why Option B is wrong: Globals increase dependency.
Why Option C is wrong: Static binding reduces flexibility.
Why Option D is wrong: Hard coding limits extension.')

(148,'OOPS','Advanced',
'Which concept models real world entities?',
'Classes and Objects',
'Compiler',
'Debugger',
'Interpreter',
'A',
'Correct Answer: A.
Classes and objects model real-world entities.
Why Option B is wrong: Compiler translates code.
Why Option C is wrong: Debugger finds bugs.
Why Option D is wrong: Interpreter executes line by line.')

(149,'OOPS','Advanced',
'Which principle avoids forcing clients to depend on unused methods?',
'ISP',
'LSP',
'OCP',
'DIP',
'A',
'Correct Answer: A.
ISP splits large interfaces into smaller specific ones.
Why Option B is wrong: LSP ensures substitutability.
Why Option C is wrong: OCP allows extension.
Why Option D is wrong: DIP depends on abstractions.')

(150,'OOPS','Advanced',
'Which concept combines data and methods into single unit?',
'Encapsulation',
'Polymorphism',
'Aggregation',
'Overriding',
'A',
'Correct Answer: A.
Encapsulation bundles data and methods into one unit (class).
Why Option B is wrong: Polymorphism changes behavior.
Why Option C is wrong: Aggregation defines relationship.
Why Option D is wrong: Overriding modifies inherited behavior.')

(151,'OOPS','Advanced',
'Which concept allows subclass to provide specific implementation of a parent method?',
'Method Overloading',
'Method Overriding',
'Constructor Chaining',
'Encapsulation',
'B',
'Correct Answer: B.
Method overriding allows a subclass to provide its own implementation of a method already defined in its parent class.
Why Option A is wrong: Overloading changes parameters, not inherited behavior.
Why Option C is wrong: Constructor chaining relates to constructor calls.
Why Option D is wrong: Encapsulation hides data, not modify inherited methods.')

(152,'OOPS','Advanced',
'Which OOPS principle is mainly concerned with hiding internal details?',
'Inheritance',
'Polymorphism',
'Abstraction',
'Dependency',
'C',
'Correct Answer: C.
Abstraction hides complex implementation details and shows only essential features.
Why Option A is wrong: Inheritance promotes reuse.
Why Option B is wrong: Polymorphism allows multiple behaviors.
Why Option D is wrong: Dependency is relationship between classes.')

(153,'OOPS','Advanced',
'Which type of class cannot be instantiated?',
'Concrete class',
'Final class',
'Abstract class',
'Static class',
'C',
'Correct Answer: C.
Abstract classes cannot be instantiated directly because they may contain abstract methods.
Why Option A is wrong: Concrete classes can be instantiated.
Why Option B is wrong: Final class can be instantiated but not extended.
Why Option D is wrong: Static class concept differs and does not prevent instantiation in same way.')

(154,'OOPS','Advanced',
'Which keyword is used to achieve runtime polymorphism in Java?',
'virtual',
'override',
'super',
'None (runtime polymorphism achieved via overriding)',
'D',
'Correct Answer: D.
Java achieves runtime polymorphism through method overriding, not a specific keyword like virtual.
Why Option A is wrong: virtual is used in C++.
Why Option B is wrong: override is annotation, not keyword controlling polymorphism.
Why Option C is wrong: super calls parent members.')

(155,'OOPS','Advanced',
'Which relationship indicates that one class uses another temporarily?',
'Composition',
'Aggregation',
'Dependency',
'Inheritance',
'C',
'Correct Answer: C.
Dependency represents a temporary usage relationship between classes.
Why Option A is wrong: Composition implies strong ownership.
Why Option B is wrong: Aggregation is weak ownership.
Why Option D is wrong: Inheritance is permanent relationship.')

(156,'OOPS','Advanced',
'Which concept ensures child class can replace parent class without breaking code?',
'Encapsulation',
'Liskov Substitution Principle',
'Interface Segregation',
'Constructor Overloading',
'B',
'Correct Answer: B.
LSP ensures that subclasses can be substituted for their parent classes.
Why Option A is wrong: Encapsulation hides data.
Why Option C is wrong: ISP deals with interface design.
Why Option D is wrong: Constructor overloading is unrelated.')

(157,'OOPS','Advanced',
'Which access modifier allows access within same package and subclasses?',
'private',
'public',
'protected',
'default',
'C',
'Correct Answer: C.
Protected allows access within same package and subclasses in other packages.
Why Option A is wrong: Private restricts within class.
Why Option B is wrong: Public allows everywhere.
Why Option D is wrong: Default allows only within package, not outside subclasses.')

(158,'OOPS','Advanced',
'Which principle reduces interdependency between modules?',
'Tight coupling',
'Loose coupling',
'Hard coding',
'Static binding',
'B',
'Correct Answer: B.
Loose coupling reduces interdependency between modules.
Why Option A is wrong: Tight coupling increases dependency.
Why Option C is wrong: Hard coding reduces flexibility.
Why Option D is wrong: Static binding relates to method resolution.')

(159,'OOPS','Advanced',
'Which feature allows same function name with different parameter lists?',
'Overriding',
'Overloading',
'Encapsulation',
'Aggregation',
'B',
'Correct Answer: B.
Overloading allows methods with same name but different parameters.
Why Option A is wrong: Overriding requires inheritance.
Why Option C is wrong: Encapsulation hides data.
Why Option D is wrong: Aggregation defines relationship.')

(160,'OOPS','Advanced',
'Which type of polymorphism is achieved using interfaces?',
'Compile-time',
'Static',
'Runtime',
'None',
'C',
'Correct Answer: C.
Interfaces enable runtime polymorphism through implementation.
Why Option A is wrong: Compile-time uses overloading.
Why Option B is wrong: Static relates to class-level.
Why Option D is wrong: It clearly supports polymorphism.')

(161,'OOPS','Advanced',
'Which principle states class should have only one responsibility?',
'SRP',
'OCP',
'LSP',
'DIP',
'A',
'Correct Answer: A.
Single Responsibility Principle ensures one reason to change.
Why Option B is wrong: OCP deals with extension.
Why Option C is wrong: LSP deals with substitution.
Why Option D is wrong: DIP deals with abstractions.')

(162,'OOPS','Advanced',
'Which relationship allows object existence independent of container?',
'Composition',
'Aggregation',
'Inheritance',
'Dependency',
'B',
'Correct Answer: B.
Aggregation allows independent lifecycle of contained objects.
Why Option A is wrong: Composition does not allow independence.
Why Option C is wrong: Inheritance defines hierarchy.
Why Option D is wrong: Dependency is temporary use.')

(163,'OOPS','Advanced',
'Which concept is used to call immediate parent constructor?',
'this()',
'super()',
'parent()',
'base()',
'B',
'Correct Answer: B.
super() calls immediate parent constructor.
Why Option A is wrong: this() calls same class constructor.
Why Option C is wrong: parent() not Java keyword.
Why Option D is wrong: base() is C# keyword.')

(164,'OOPS','Advanced',
'Which concept improves scalability of system?',
'Loose coupling',
'Hard coding',
'Global variables',
'Tight coupling',
'A',
'Correct Answer: A.
Loose coupling improves scalability and maintainability.
Why Option B is wrong: Hard coding reduces scalability.
Why Option C is wrong: Globals create dependency.
Why Option D is wrong: Tight coupling reduces flexibility.')

(165,'OOPS','Advanced',
'Which class member belongs to class rather than instance?',
'Instance variable',
'Object reference',
'Static variable',
'Local variable',
'C',
'Correct Answer: C.
Static variable belongs to class level.
Why Option A is wrong: Instance variable belongs to object.
Why Option B is wrong: Object reference points to object.
Why Option D is wrong: Local variable exists inside method.')

(166,'OOPS','Advanced',
'Which mechanism is used for achieving code reuse?',
'Inheritance',
'Overloading',
'Encapsulation',
'Dependency',
'A',
'Correct Answer: A.
Inheritance promotes code reuse.
Why Option B is wrong: Overloading improves flexibility.
Why Option C is wrong: Encapsulation hides data.
Why Option D is wrong: Dependency relates usage.')

(167,'OOPS','Advanced',
'Which principle suggests splitting large interfaces?',
'ISP',
'LSP',
'DIP',
'OCP',
'A',
'Correct Answer: A.
Interface Segregation Principle promotes smaller specific interfaces.
Why Option B is wrong: LSP ensures substitutability.
Why Option C is wrong: DIP depends on abstractions.
Why Option D is wrong: OCP allows extension.')

(168,'OOPS','Advanced',
'Which binding occurs at compile time?',
'Dynamic',
'Late',
'Static',
'Runtime',
'C',
'Correct Answer: C.
Static binding occurs at compile time.
Why Option A is wrong: Dynamic binding occurs at runtime.
Why Option B is wrong: Late binding equals runtime.
Why Option D is wrong: Runtime binding occurs during execution.')

(169,'OOPS','Advanced',
'Which relationship is strongest?',
'Association',
'Aggregation',
'Composition',
'Dependency',
'C',
'Correct Answer: C.
Composition represents strongest ownership relationship.
Why Option A is wrong: Association is general.
Why Option B is wrong: Aggregation is weaker.
Why Option D is wrong: Dependency is temporary.')

(170,'OOPS','Advanced',
'Which concept enables method behavior change without modifying base class?',
'Overriding',
'Overloading',
'Static binding',
'Constructor chaining',
'A',
'Correct Answer: A.
Overriding allows behavior change in subclass.
Why Option B is wrong: Overloading changes parameters.
Why Option C is wrong: Static binding prevents runtime change.
Why Option D is wrong: Constructor chaining unrelated.')

(171,'OOPS','Advanced',
'Which keyword prevents inheritance completely?',
'abstract',
'final',
'static',
'private',
'B',
'Correct Answer: B.
Final class cannot be extended.
Why Option A is wrong: Abstract must be extended.
Why Option C is wrong: Static relates to class members.
Why Option D is wrong: Private restricts access.')

(172,'OOPS','Advanced',
'Which supports multiple inheritance in Java?',
'Classes',
'Interfaces',
'Abstract classes',
'Constructors',
'B',
'Correct Answer: B.
Java supports multiple inheritance using interfaces.
Why Option A is wrong: Classes cannot extend multiple classes.
Why Option C is wrong: Abstract classes cannot multiply inherit.
Why Option D is wrong: Constructors are not inherited.')

(173,'OOPS','Advanced',
'Which principle promotes flexibility through abstraction?',
'DIP',
'LSP',
'SRP',
'Aggregation',
'A',
'Correct Answer: A.
Dependency Inversion Principle promotes flexibility via abstractions.
Why Option B is wrong: LSP ensures substitutability.
Why Option C is wrong: SRP limits responsibility.
Why Option D is wrong: Aggregation defines relationship.')

(174,'OOPS','Advanced',
'Which concept combines inheritance and polymorphism?',
'Dynamic binding',
'Encapsulation',
'Overloading',
'Association',
'A',
'Correct Answer: A.
Dynamic binding works with overriding and inheritance.
Why Option B is wrong: Encapsulation hides data.
Why Option C is wrong: Overloading is compile-time.
Why Option D is wrong: Association links objects.')

(175,'OOPS','Advanced',
'Which improves testability?',
'Loose coupling',
'Global state',
'Hard coding',
'Tight coupling',
'A',
'Correct Answer: A.
Loose coupling improves testability.
Why Option B is wrong: Global state complicates testing.
Why Option C is wrong: Hard coding reduces flexibility.
Why Option D is wrong: Tight coupling increases dependency.')

(176,'OOPS','Advanced',
'Which is example of abstraction?',
'ATM machine interface',
'Calculator code',
'Database storage',
'Memory allocation',
'A',
'Correct Answer: A.
ATM interface hides internal banking operations.
Why Option B is wrong: Calculator code shows implementation.
Why Option C is wrong: Database storage is backend.
Why Option D is wrong: Memory allocation is system-level.')

(177,'OOPS','Advanced',
'Which concept allows flexibility in method implementation?',
'Interfaces',
'Final class',
'Private constructor',
'Static variable',
'A',
'Correct Answer: A.
Interfaces allow flexible implementation.
Why Option B is wrong: Final class restricts extension.
Why Option C is wrong: Private constructor restricts instantiation.
Why Option D is wrong: Static variable unrelated.')

(178,'OOPS','Advanced',
'Which prevents data from unauthorized access?',
'Encapsulation',
'Overloading',
'Inheritance',
'Aggregation',
'A',
'Correct Answer: A.
Encapsulation ensures data protection.
Why Option B is wrong: Overloading changes parameters.
Why Option C is wrong: Inheritance reuses code.
Why Option D is wrong: Aggregation defines relation.')

(179,'OOPS','Advanced',
'Which concept allows default behavior sharing?',
'Inheritance',
'Dependency',
'Association',
'Compilation',
'A',
'Correct Answer: A.
Inheritance shares default behavior.
Why Option B is wrong: Dependency is temporary.
Why Option C is wrong: Association is connection.
Why Option D is wrong: Compilation unrelated.')

(180,'OOPS','Advanced',
'Which promotes extensible architecture?',
'OCP',
'Hard coding',
'Tight coupling',
'Global variables',
'A',
'Correct Answer: A.
Open Closed Principle supports extensibility.
Why Option B is wrong: Hard coding limits changes.
Why Option C is wrong: Tight coupling reduces flexibility.
Why Option D is wrong: Globals increase dependency.')

(181,'OOPS','Advanced',
'Which ensures subclass does not weaken parent behavior?',
'LSP',
'SRP',
'ISP',
'DIP',
'A',
'Correct Answer: A.
LSP ensures behavioral consistency.
Why Option B is wrong: SRP single responsibility.
Why Option C is wrong: ISP interface segregation.
Why Option D is wrong: DIP abstraction dependency.')

(182,'OOPS','Advanced',
'Which concept is essential for dynamic dispatch?',
'Overriding',
'Overloading',
'Static binding',
'Encapsulation',
'A',
'Correct Answer: A.
Dynamic dispatch depends on method overriding.
Why Option B is wrong: Overloading compile-time.
Why Option C is wrong: Static binding compile-time.
Why Option D is wrong: Encapsulation hides data.')

(183,'OOPS','Advanced',
'Which relationship is general connection between classes?',
'Association',
'Composition',
'Inheritance',
'Overriding',
'A',
'Correct Answer: A.
Association represents general relationship.
Why Option B is wrong: Composition strong ownership.
Why Option C is wrong: Inheritance hierarchy.
Why Option D is wrong: Overriding method behavior.')

(184,'OOPS','Advanced',
'Which concept models real world relationships?',
'Classes and Objects',
'Compiler',
'Debugger',
'Assembler',
'A',
'Correct Answer: A.
Classes and objects model entities and relations.
Why Option B is wrong: Compiler translates code.
Why Option C is wrong: Debugger finds bugs.
Why Option D is wrong: Assembler converts assembly.')

(185,'OOPS','Advanced',
'Which promotes maintainable software?',
'SOLID principles',
'Hard coding',
'Global variables',
'Monolithic design',
'A',
'Correct Answer: A.
SOLID principles improve maintainability.
Why Option B is wrong: Hard coding reduces flexibility.
Why Option C is wrong: Globals increase dependency.
Why Option D is wrong: Monolithic design reduces modularity.')

(186,'OOPS','Advanced',
'Which is benefit of abstraction?',
'Reduced complexity',
'Increased dependency',
'Hard coding',
'Code duplication',
'A',
'Correct Answer: A.
Abstraction reduces system complexity.
Why Option B is wrong: It reduces dependency.
Why Option C is wrong: It avoids hard coding.
Why Option D is wrong: It reduces duplication.')

(187,'OOPS','Advanced',
'Which allows object substitution?',
'Polymorphism',
'Encapsulation',
'Aggregation',
'Compilation',
'A',
'Correct Answer: A.
Polymorphism enables substitution of objects.
Why Option B is wrong: Encapsulation hides data.
Why Option C is wrong: Aggregation defines relationship.
Why Option D is wrong: Compilation unrelated.')

(188,'OOPS','Advanced',
'Which principle supports change without modifying core?',
'OCP',
'SRP',
'LSP',
'ISP',
'A',
'Correct Answer: A.
OCP allows extension without modification.
Why Option B is wrong: SRP one responsibility.
Why Option C is wrong: LSP substitution.
Why Option D is wrong: ISP interface design.')

(189,'OOPS','Advanced',
'Which concept ensures modular design?',
'Encapsulation',
'Hard coding',
'Global variables',
'Static binding',
'A',
'Correct Answer: A.
Encapsulation supports modular design.
Why Option B is wrong: Hard coding reduces modularity.
Why Option C is wrong: Globals reduce isolation.
Why Option D is wrong: Static binding unrelated.')

(190,'OOPS','Advanced',
'Which binding is resolved during execution?',
'Dynamic binding',
'Static binding',
'Compile binding',
'Early binding',
'A',
'Correct Answer: A.
Dynamic binding resolved at runtime.
Why Option B is wrong: Static binding compile-time.
Why Option C is wrong: Compile binding before execution.
Why Option D is wrong: Early binding compile-time.')

(191,'OOPS','Advanced',
'Which improves extensibility?',
'Interfaces',
'Tight coupling',
'Hard coding',
'Static variables',
'A',
'Correct Answer: A.
Interfaces enable extensible architecture.
Why Option B is wrong: Tight coupling reduces flexibility.
Why Option C is wrong: Hard coding restricts extension.
Why Option D is wrong: Static variables not related.')

(192,'OOPS','Advanced',
'Which is core feature of OOPS?',
'Encapsulation',
'Compilation',
'Execution',
'Linking',
'A',
'Correct Answer: A.
Encapsulation is core OOPS feature.
Why Option B is wrong: Compilation not OOPS concept.
Why Option C is wrong: Execution not OOPS principle.
Why Option D is wrong: Linking unrelated.')

(193,'OOPS','Advanced',
'Which principle separates interface from implementation?',
'Abstraction',
'Inheritance',
'Overloading',
'Dependency',
'A',
'Correct Answer: A.
Abstraction separates what from how.
Why Option B is wrong: Inheritance hierarchy.
Why Option C is wrong: Overloading parameters.
Why Option D is wrong: Dependency relationship.')

(194,'OOPS','Advanced',
'Which concept increases reusability?',
'Inheritance',
'Hard coding',
'Global variables',
'Compilation',
'A',
'Correct Answer: A.
Inheritance promotes reuse.
Why Option B is wrong: Hard coding reduces reuse.
Why Option C is wrong: Globals increase coupling.
Why Option D is wrong: Compilation unrelated.')

(195,'OOPS','Advanced',
'Which allows method behavior override?',
'Inheritance',
'Overloading',
'Encapsulation',
'Static binding',
'A',
'Correct Answer: A.
Inheritance enables overriding.
Why Option B is wrong: Overloading compile-time.
Why Option C is wrong: Encapsulation hides data.
Why Option D is wrong: Static binding prevents runtime change.')

(196,'OOPS','Advanced',
'Which reduces system complexity?',
'Abstraction',
'Tight coupling',
'Hard coding',
'Global variables',
'A',
'Correct Answer: A.
Abstraction reduces complexity.
Why Option B is wrong: Tight coupling increases complexity.
Why Option C is wrong: Hard coding reduces flexibility.
Why Option D is wrong: Globals increase dependency.')

(197,'OOPS','Advanced',
'Which ensures security of data?',
'Encapsulation',
'Inheritance',
'Overriding',
'Aggregation',
'A',
'Correct Answer: A.
Encapsulation ensures data protection.
Why Option B is wrong: Inheritance reuses code.
Why Option C is wrong: Overriding modifies behavior.
Why Option D is wrong: Aggregation relationship.')

(198,'OOPS','Advanced',
'Which principle encourages depending on abstractions?',
'DIP',
'LSP',
'SRP',
'ISP',
'A',
'Correct Answer: A.
Dependency Inversion Principle encourages abstraction dependency.
Why Option B is wrong: LSP substitution.
Why Option C is wrong: SRP responsibility.
Why Option D is wrong: ISP interface segregation.')

(199,'OOPS','Advanced',
'Which enables runtime flexibility?',
'Polymorphism',
'Encapsulation',
'Compilation',
'Static binding',
'A',
'Correct Answer: A.
Polymorphism provides runtime flexibility.
Why Option B is wrong: Encapsulation hides data.
Why Option C is wrong: Compilation compile-time.
Why Option D is wrong: Static binding compile-time.')

(200,'OOPS','Advanced',
'Which concept integrates data and behavior?',
'Encapsulation',
'Overloading',
'Aggregation',
'Dependency',
'A',
'Correct Answer: A.
Encapsulation bundles data and methods together.
Why Option B is wrong: Overloading parameter change.
Why Option C is wrong: Aggregation relation.
Why Option D is wrong: Dependency temporary usage.')


(201,'OOPS','Basic',
'What is Encapsulation in Object-Oriented Programming?',
'Binding data and methods together inside a class',
'Hiding multiple inheritance',
'Creating multiple objects',
'Destroying objects automatically',
'A',
'Correct Answer: A.
Why it is correct: Encapsulation means binding variables (data) and methods (functions) together inside a single unit called a class. It also restricts direct access to data.
Why Option A is wrong: (Not wrong – this is correct.)
Why Option B is wrong: Multiple inheritance is about inheriting from multiple parent classes, not encapsulation.
Why Option C is wrong: Object creation is instantiation, not encapsulation.
Why Option D is wrong: Object destruction is handled by destructors, unrelated to encapsulation.')

(202,'OOPS','Basic',
'Which access modifier makes members accessible only inside the same class?',
'Protected',
'Private',
'Public',
'Global',
'B',
'Correct Answer: B.
Why it is correct: Private members can only be accessed within the same class.
Why Option A is wrong: Protected allows access within the class and subclasses.
Why Option B is wrong: (Not wrong – this is correct.)
Why Option C is wrong: Public allows access from anywhere.
Why Option D is wrong: Global is not an OOP access modifier.')

(203,'OOPS','Basic',
'What is the main purpose of a constructor?',
'To delete objects',
'To initialize object data',
'To inherit classes',
'To override methods',
'B',
'Correct Answer: B.
Why it is correct: A constructor initializes object attributes when the object is created.
Why Option A is wrong: Object deletion is handled by destructors.
Why Option B is wrong: (Not wrong – this is correct.)
Why Option C is wrong: Inheritance is handled using inheritance syntax.
Why Option D is wrong: Overriding is related to polymorphism.')

(204,'OOPS','Basic',
'Which OOP concept allows one interface to be used for different data types?',
'Encapsulation',
'Abstraction',
'Polymorphism',
'Inheritance',
'C',
'Correct Answer: C.
Why it is correct: Polymorphism allows the same method name to behave differently depending on context.
Why Option A is wrong: Encapsulation binds data and methods.
Why Option B is wrong: Abstraction hides implementation details.
Why Option C is wrong: (Not wrong – this is correct.)
Why Option D is wrong: Inheritance allows reuse of code.')

(205,'OOPS','Basic',
'Which keyword is used to inherit a class in Java?',
'implements',
'extends',
'inherit',
'using',
'B',
'Correct Answer: B.
Why it is correct: In Java, "extends" is used to inherit a class.
Why Option A is wrong: "implements" is used for interfaces.
Why Option B is wrong: (Not wrong – this is correct.)
Why Option C is wrong: "inherit" is not a Java keyword.
Why Option D is wrong: "using" is not for inheritance in Java.')

(206,'OOPS','Basic',
'What is Abstraction in OOP?',
'Hiding implementation details',
'Creating multiple classes',
'Destroying unused objects',
'Increasing memory usage',
'A',
'Correct Answer: A.
Why it is correct: Abstraction hides internal implementation and shows only essential features.
Why Option A is wrong: (Not wrong – this is correct.)
Why Option B is wrong: Class creation is not abstraction.
Why Option C is wrong: Object destruction is unrelated.
Why Option D is wrong: Abstraction does not increase memory usage.')

(207,'OOPS','Basic',
'Which feature of OOP reduces code duplication?',
'Encapsulation',
'Inheritance',
'Abstraction',
'Compilation',
'B',
'Correct Answer: B.
Why it is correct: Inheritance allows reuse of existing class code, reducing duplication.
Why Option A is wrong: Encapsulation organizes code but does not reduce duplication.
Why Option B is wrong: (Not wrong – this is correct.)
Why Option C is wrong: Abstraction hides details.
Why Option D is wrong: Compilation translates code.')

(208,'OOPS','Basic',
'What is method overriding?',
'Using same method in same class',
'Redefining parent method in child class',
'Deleting method',
'Calling constructor manually',
'B',
'Correct Answer: B.
Why it is correct: Method overriding allows a subclass to provide specific implementation of a parent class method.
Why Option A is wrong: Same method in same class is not overriding.
Why Option B is wrong: (Not wrong – this is correct.)
Why Option C is wrong: Methods are not deleted this way.
Why Option D is wrong: Constructors are not manually called for overriding.')

(209,'OOPS','Basic',
'Which concept allows multiple methods with same name but different parameters?',
'Overloading',
'Overriding',
'Encapsulation',
'Abstraction',
'A',
'Correct Answer: A.
Why it is correct: Method overloading allows same method name with different parameter lists.
Why Option A is wrong: (Not wrong – this is correct.)
Why Option B is wrong: Overriding requires inheritance.
Why Option C is wrong: Encapsulation binds data.
Why Option D is wrong: Abstraction hides implementation.')

(210,'OOPS','Basic',
'Which OOP principle focuses on security?',
'Encapsulation',
'Polymorphism',
'Inheritance',
'Compilation',
'A',
'Correct Answer: A.
Why it is correct: Encapsulation protects data by restricting direct access.
Why Option A is wrong: (Not wrong – this is correct.)
Why Option B is wrong: Polymorphism changes behavior.
Why Option C is wrong: Inheritance reuses code.
Why Option D is wrong: Compilation is unrelated.')

(211,'OOPS','Basic',
'What is a class in Object-Oriented Programming?',
'A blueprint for creating objects',
'A function inside another function',
'A variable that stores multiple values',
'An operator used for inheritance',
'A',
'Correct Answer: A.
Why it is correct: A class is a blueprint or template used to create objects. It defines properties and behaviors.
Why Option A is wrong: (Not wrong – this is correct.)
Why Option B is wrong: Nested functions are not classes.
Why Option C is wrong: That describes an array or collection.
Why Option D is wrong: There is no operator specifically for inheritance like this.')

(212,'OOPS','Basic',
'What is an object in OOP?',
'A real-world entity with state and behavior',
'A keyword used for inheritance',
'A method inside a class',
'A memory leak issue',
'A',
'Correct Answer: A.
Why it is correct: An object represents a real-world entity containing attributes (state) and methods (behavior).
Why Option A is wrong: (Not wrong – this is correct.)
Why Option B is wrong: Inheritance uses specific keywords like extends.
Why Option C is wrong: Methods belong to objects, but object is not just a method.
Why Option D is wrong: Memory leak is unrelated to object definition.')

(213,'OOPS','Basic',
'Which keyword is used to refer to the current object in Java?',
'this',
'super',
'self',
'current',
'A',
'Correct Answer: A.
Why it is correct: The "this" keyword refers to the current object instance.
Why Option A is wrong: (Not wrong – this is correct.)
Why Option B is wrong: "super" refers to parent class.
Why Option C is wrong: "self" is used in Python, not Java.
Why Option D is wrong: "current" is not a Java keyword.')

(214,'OOPS','Basic',
'Which concept helps hide internal details from the user?',
'Encapsulation',
'Inheritance',
'Looping',
'Compilation',
'A',
'Correct Answer: A.
Why it is correct: Encapsulation hides internal data and implementation details.
Why Option A is wrong: (Not wrong – this is correct.)
Why Option B is wrong: Inheritance is code reuse.
Why Option C is wrong: Looping is control flow.
Why Option D is wrong: Compilation translates code.')

(215,'OOPS','Basic',
'Which feature allows a child class to use methods of parent class?',
'Encapsulation',
'Inheritance',
'Polymorphism',
'Overloading',
'B',
'Correct Answer: B.
Why it is correct: Inheritance allows child class to access parent class properties and methods.
Why Option A is wrong: Encapsulation protects data.
Why Option B is wrong: (Not wrong – this is correct.)
Why Option C is wrong: Polymorphism changes behavior.
Why Option D is wrong: Overloading uses same method name.')

(216,'OOPS','Basic',
'Which method is automatically called when an object is created?',
'Destructor',
'Constructor',
'Main method',
'Static block',
'B',
'Correct Answer: B.
Why it is correct: A constructor runs automatically when an object is instantiated.
Why Option A is wrong: Destructor is called during object destruction.
Why Option B is wrong: (Not wrong – this is correct.)
Why Option C is wrong: Main method starts program execution.
Why Option D is wrong: Static block runs once during class loading.')

(217,'OOPS','Basic',
'Which OOP concept improves code flexibility?',
'Polymorphism',
'Encapsulation',
'Compilation',
'Execution',
'A',
'Correct Answer: A.
Why it is correct: Polymorphism allows dynamic method behavior, improving flexibility.
Why Option A is wrong: (Not wrong – this is correct.)
Why Option B is wrong: Encapsulation focuses on protection.
Why Option C is wrong: Compilation converts code.
Why Option D is wrong: Execution runs program.')

(218,'OOPS','Basic',
'What is method overloading based on?',
'Return type only',
'Parameter list',
'Access modifier',
'Class name',
'B',
'Correct Answer: B.
Why it is correct: Overloading depends on different parameter lists.
Why Option A is wrong: Return type alone cannot differentiate methods.
Why Option B is wrong: (Not wrong – this is correct.)
Why Option C is wrong: Access modifier does not define overloading.
Why Option D is wrong: Class name is unrelated.')

(219,'OOPS','Basic',
'Which keyword prevents a class from being inherited in Java?',
'static',
'final',
'private',
'abstract',
'B',
'Correct Answer: B.
Why it is correct: The "final" keyword prevents inheritance.
Why Option A is wrong: Static is for class-level members.
Why Option B is wrong: (Not wrong – this is correct.)
Why Option C is wrong: Private restricts access.
Why Option D is wrong: Abstract allows inheritance.')

(220,'OOPS','Basic',
'Which principle combines data and methods together?',
'Encapsulation',
'Inheritance',
'Abstraction',
'Overriding',
'A',
'Correct Answer: A.
Why it is correct: Encapsulation binds data and methods in a class.
Why Option A is wrong: (Not wrong – this is correct.)
Why Option B is wrong: Inheritance reuses code.
Why Option C is wrong: Abstraction hides implementation.
Why Option D is wrong: Overriding modifies behavior.')

(221,'OOPS','Basic',
'Which concept allows a class to have multiple constructors?',
'Overloading',
'Overriding',
'Encapsulation',
'Abstraction',
'A',
'Correct Answer: A.
Why it is correct: Constructor overloading allows multiple constructors with different parameters.
Why Option A is wrong: (Not wrong – this is correct.)
Why Option B is wrong: Overriding requires inheritance.
Why Option C is wrong: Encapsulation hides data.
Why Option D is wrong: Abstraction hides implementation.')

(222,'OOPS','Basic',
'Which keyword is used to call parent class constructor?',
'this',
'super',
'parent',
'base',
'B',
'Correct Answer: B.
Why it is correct: "super" calls parent class constructor.
Why Option A is wrong: "this" refers to current class.
Why Option B is wrong: (Not wrong – this is correct.)
Why Option C is wrong: Parent is not keyword.
Why Option D is wrong: Base is used in C#, not Java.')

(223,'OOPS','Basic',
'Which type of inheritance is not supported in Java classes?',
'Single',
'Multiple',
'Multilevel',
'Hierarchical',
'B',
'Correct Answer: B.
Why it is correct: Java does not support multiple inheritance with classes.
Why Option A is wrong: Single inheritance is supported.
Why Option B is wrong: (Not wrong – this is correct.)
Why Option C is wrong: Multilevel is supported.
Why Option D is wrong: Hierarchical is supported.')

(224,'OOPS','Basic',
'Which feature ensures method implementation is hidden?',
'Abstraction',
'Inheritance',
'Compilation',
'Looping',
'A',
'Correct Answer: A.
Why it is correct: Abstraction hides method implementation details.
Why Option A is wrong: (Not wrong – this is correct.)
Why Option B is wrong: Inheritance shares code.
Why Option C is wrong: Compilation converts code.
Why Option D is wrong: Looping repeats execution.')

(225,'OOPS','Basic',
'Which method cannot be overridden?',
'Static method',
'Public method',
'Protected method',
'Abstract method',
'A',
'Correct Answer: A.
Why it is correct: Static methods belong to class, not instance, so they cannot be overridden.
Why Option A is wrong: (Not wrong – this is correct.)
Why Option B is wrong: Public methods can be overridden.
Why Option C is wrong: Protected methods can be overridden.
Why Option D is wrong: Abstract methods must be overridden.')

(226,'OOPS','Basic',
'Which concept allows one object to take many forms?',
'Polymorphism',
'Encapsulation',
'Compilation',
'Constructor',
'A',
'Correct Answer: A.
Why it is correct: Polymorphism means many forms of the same method or object.
Why Option A is wrong: (Not wrong – this is correct.)
Why Option B is wrong: Encapsulation protects data.
Why Option C is wrong: Compilation translates code.
Why Option D is wrong: Constructor initializes object.')

(227,'OOPS','Basic',
'Which block executes only once when class loads?',
'Constructor',
'Instance block',
'Static block',
'Destructor',
'C',
'Correct Answer: C.
Why it is correct: Static block executes once when class is loaded.
Why Option A is wrong: Constructor runs per object.
Why Option B is wrong: Instance block runs per object.
Why Option C is wrong: (Not wrong – this is correct.)
Why Option D is wrong: Destructor runs during cleanup.')

(228,'OOPS','Basic',
'What is the default access modifier in Java?',
'Public',
'Private',
'Protected',
'Package-private',
'D',
'Correct Answer: D.
Why it is correct: If no modifier is specified, it is package-private.
Why Option A is wrong: Public must be specified.
Why Option B is wrong: Private must be specified.
Why Option C is wrong: Protected must be specified.
Why Option D is wrong: (Not wrong – this is correct.)')

(229,'OOPS','Basic',
'Which keyword is used to define an abstract class?',
'interface',
'abstract',
'virtual',
'extends',
'B',
'Correct Answer: B.
Why it is correct: The "abstract" keyword defines abstract classes.
Why Option A is wrong: Interface is different concept.
Why Option B is wrong: (Not wrong – this is correct.)
Why Option C is wrong: Virtual is C++ concept.
Why Option D is wrong: Extends is used for inheritance.')

(230,'OOPS','Basic',
'Which feature allows runtime method selection?',
'Compile-time binding',
'Static binding',
'Dynamic binding',
'Encapsulation',
'C',
'Correct Answer: C.
Why it is correct: Dynamic binding enables runtime method resolution.
Why Option A is wrong: Compile-time binding happens earlier.
Why Option B is wrong: Static binding is compile-time.
Why Option C is wrong: (Not wrong – this is correct.)
Why Option D is wrong: Encapsulation hides data.')


(231,'OOPS','Basic',
'What is the purpose of an interface in OOP?',
'To provide multiple method implementations',
'To define a contract of methods without implementation',
'To store object data permanently',
'To prevent inheritance completely',
'B',
'Correct Answer: B.
Why it is correct: An interface defines a contract of abstract methods that implementing classes must provide.
Why Option A is wrong: Interfaces do not provide full method implementations (except default/static in newer versions).
Why Option B is wrong: (Not wrong – this is correct.)
Why Option C is wrong: Interfaces do not store persistent object data.
Why Option D is wrong: Interfaces actually allow multiple inheritance of type.')

(232,'OOPS','Basic',
'Which concept allows extending functionality of an existing class?',
'Inheritance',
'Looping',
'Compilation',
'Encapsulation',
'A',
'Correct Answer: A.
Why it is correct: Inheritance allows a new class to extend an existing class and reuse its behavior.
Why Option A is wrong: (Not wrong – this is correct.)
Why Option B is wrong: Looping repeats execution, not extend functionality.
Why Option C is wrong: Compilation converts source code to bytecode.
Why Option D is wrong: Encapsulation protects data.')

(233,'OOPS','Basic',
'What is data hiding achieved through?',
'Public variables',
'Getter and Setter methods with private variables',
'Global variables',
'Static blocks',
'B',
'Correct Answer: B.
Why it is correct: Data hiding is achieved by declaring variables private and accessing them via getters and setters.
Why Option A is wrong: Public variables expose data directly.
Why Option B is wrong: (Not wrong – this is correct.)
Why Option C is wrong: Global variables reduce security.
Why Option D is wrong: Static blocks do not hide data.')

(234,'OOPS','Basic',
'Which OOP concept represents "IS-A" relationship?',
'Encapsulation',
'Inheritance',
'Abstraction',
'Composition',
'B',
'Correct Answer: B.
Why it is correct: Inheritance represents IS-A relationship between parent and child classes.
Why Option A is wrong: Encapsulation binds data and methods.
Why Option B is wrong: (Not wrong – this is correct.)
Why Option C is wrong: Abstraction hides implementation.
Why Option D is wrong: Composition represents HAS-A relationship.')

(235,'OOPS','Basic',
'Which OOP concept represents "HAS-A" relationship?',
'Inheritance',
'Abstraction',
'Composition',
'Polymorphism',
'C',
'Correct Answer: C.
Why it is correct: Composition represents HAS-A relationship between classes.
Why Option A is wrong: Inheritance is IS-A relationship.
Why Option B is wrong: Abstraction hides internal details.
Why Option C is wrong: (Not wrong – this is correct.)
Why Option D is wrong: Polymorphism changes behavior.')

(236,'OOPS','Basic',
'Which keyword allows a method to be implemented by subclasses only?',
'final',
'abstract',
'static',
'private',
'B',
'Correct Answer: B.
Why it is correct: Abstract methods must be implemented by subclasses.
Why Option A is wrong: Final prevents overriding.
Why Option B is wrong: (Not wrong – this is correct.)
Why Option C is wrong: Static methods belong to class.
Why Option D is wrong: Private methods cannot be overridden.')

(237,'OOPS','Basic',
'Which concept helps in achieving runtime polymorphism?',
'Method Overloading',
'Method Overriding',
'Constructor',
'Static Binding',
'B',
'Correct Answer: B.
Why it is correct: Runtime polymorphism is achieved through method overriding.
Why Option A is wrong: Overloading is compile-time polymorphism.
Why Option B is wrong: (Not wrong – this is correct.)
Why Option C is wrong: Constructor initializes objects.
Why Option D is wrong: Static binding happens at compile time.')

(238,'OOPS','Basic',
'Which OOP principle improves maintainability?',
'Encapsulation',
'Execution',
'Compilation',
'Printing',
'A',
'Correct Answer: A.
Why it is correct: Encapsulation organizes code and reduces dependency, improving maintainability.
Why Option A is wrong: (Not wrong – this is correct.)
Why Option B is wrong: Execution runs the program.
Why Option C is wrong: Compilation translates code.
Why Option D is wrong: Printing outputs data.')

(239,'OOPS','Basic',
'What happens if a class is declared final?',
'It cannot have objects',
'It cannot be inherited',
'It cannot contain methods',
'It becomes abstract automatically',
'B',
'Correct Answer: B.
Why it is correct: A final class cannot be extended or inherited.
Why Option A is wrong: Final classes can still have objects.
Why Option B is wrong: (Not wrong – this is correct.)
Why Option C is wrong: Final class can contain methods.
Why Option D is wrong: Final and abstract cannot coexist.')

(240,'OOPS','Basic',
'Which method is called when object goes out of scope in some languages?',
'Constructor',
'Destructor',
'Main method',
'Static block',
'B',
'Correct Answer: B.
Why it is correct: Destructor is used to release resources when object is destroyed.
Why Option A is wrong: Constructor creates object.
Why Option B is wrong: (Not wrong – this is correct.)
Why Option C is wrong: Main method starts program.
Why Option D is wrong: Static block runs at class load.')

(241,'OOPS','Basic',
'Which keyword is used to prevent method overriding?',
'abstract',
'static',
'final',
'protected',
'C',
'Correct Answer: C.
Why it is correct: Final keyword prevents method overriding.
Why Option A is wrong: Abstract requires overriding.
Why Option B is wrong: Static methods are hidden, not overridden.
Why Option C is wrong: (Not wrong – this is correct.)
Why Option D is wrong: Protected controls access level.')

(242,'OOPS','Basic',
'Which type of polymorphism occurs at compile time?',
'Runtime polymorphism',
'Method Overloading',
'Dynamic binding',
'Method Overriding',
'B',
'Correct Answer: B.
Why it is correct: Method overloading is resolved at compile time.
Why Option A is wrong: Runtime polymorphism happens at execution.
Why Option B is wrong: (Not wrong – this is correct.)
Why Option C is wrong: Dynamic binding occurs at runtime.
Why Option D is wrong: Overriding is runtime polymorphism.')

(243,'OOPS','Basic',
'Which feature ensures only required details are exposed?',
'Abstraction',
'Compilation',
'Inheritance',
'Looping',
'A',
'Correct Answer: A.
Why it is correct: Abstraction exposes only essential features.
Why Option A is wrong: (Not wrong – this is correct.)
Why Option B is wrong: Compilation translates code.
Why Option C is wrong: Inheritance reuses code.
Why Option D is wrong: Looping controls flow.')

(244,'OOPS','Basic',
'Which method must be implemented in abstract class?',
'Static method',
'Abstract method',
'Private method',
'Final method',
'B',
'Correct Answer: B.
Why it is correct: Abstract methods must be implemented in subclass.
Why Option A is wrong: Static methods do not require overriding.
Why Option B is wrong: (Not wrong – this is correct.)
Why Option C is wrong: Private methods cannot be overridden.
Why Option D is wrong: Final methods cannot be overridden.')

(245,'OOPS','Basic',
'Which relationship promotes loose coupling?',
'Inheritance',
'Composition',
'Static binding',
'Compilation',
'B',
'Correct Answer: B.
Why it is correct: Composition promotes loose coupling between classes.
Why Option A is wrong: Inheritance creates tight coupling.
Why Option B is wrong: (Not wrong – this is correct.)
Why Option C is wrong: Static binding is unrelated.
Why Option D is wrong: Compilation is code translation.')

(246,'OOPS','Basic',
'Which keyword allows subclass to access parent method?',
'this',
'super',
'base',
'extends',
'B',
'Correct Answer: B.
Why it is correct: Super allows access to parent class members.
Why Option A is wrong: This refers to current object.
Why Option B is wrong: (Not wrong – this is correct.)
Why Option C is wrong: Base is C# keyword.
Why Option D is wrong: Extends is for inheritance declaration.')

(247,'OOPS','Basic',
'Which concept improves code reusability?',
'Inheritance',
'Printing',
'Execution',
'Compilation',
'A',
'Correct Answer: A.
Why it is correct: Inheritance allows reuse of existing class functionality.
Why Option A is wrong: (Not wrong – this is correct.)
Why Option B is wrong: Printing outputs data.
Why Option C is wrong: Execution runs program.
Why Option D is wrong: Compilation translates code.')

(248,'OOPS','Basic',
'Which OOP concept allows different classes to share common behavior?',
'Encapsulation',
'Inheritance',
'Looping',
'Conditionals',
'B',
'Correct Answer: B.
Why it is correct: Inheritance allows classes to share behavior from parent.
Why Option A is wrong: Encapsulation hides data.
Why Option B is wrong: (Not wrong – this is correct.)
Why Option C is wrong: Looping repeats code.
Why Option D is wrong: Conditionals control logic.')

(249,'OOPS','Basic',
'Which feature helps in reducing system complexity?',
'Abstraction',
'Compilation',
'Printing',
'Execution',
'A',
'Correct Answer: A.
Why it is correct: Abstraction hides complex details and reduces system complexity.
Why Option A is wrong: (Not wrong – this is correct.)
Why Option B is wrong: Compilation translates code.
Why Option C is wrong: Printing outputs data.
Why Option D is wrong: Execution runs program.')

(250,'OOPS','Basic',
'Which concept ensures objects communicate through methods?',
'Encapsulation',
'Compilation',
'Inheritance',
'Execution',
'A',
'Correct Answer: A.
Why it is correct: Encapsulation ensures interaction through public methods.
Why Option A is wrong: (Not wrong – this is correct.)
Why Option B is wrong: Compilation translates code.
Why Option C is wrong: Inheritance shares properties.
Why Option D is wrong: Execution runs program.')

(251,'OOPS','Basic',
'Which OOP principle restricts direct access to object data?',
'Encapsulation',
'Inheritance',
'Polymorphism',
'Compilation',
'A',
'Correct Answer: A.
Why it is correct: Encapsulation restricts direct access to data by making variables private and accessing them through methods.
Why Option A is wrong: (Not wrong – this is correct.)
Why Option B is wrong: Inheritance allows code reuse.
Why Option C is wrong: Polymorphism allows multiple forms.
Why Option D is wrong: Compilation translates code.')

(252,'OOPS','Basic',
'Which concept allows a subclass to provide its own implementation of a parent method?',
'Method Overloading',
'Method Overriding',
'Constructor Chaining',
'Abstraction',
'B',
'Correct Answer: B.
Why it is correct: Method overriding allows a subclass to redefine a parent class method.
Why Option A is wrong: Overloading occurs within the same class.
Why Option B is wrong: (Not wrong – this is correct.)
Why Option C is wrong: Constructor chaining links constructors.
Why Option D is wrong: Abstraction hides implementation.')

(253,'OOPS','Basic',
'Which relationship indicates strong coupling between classes?',
'Composition',
'Inheritance',
'Abstraction',
'Encapsulation',
'B',
'Correct Answer: B.
Why it is correct: Inheritance creates tight coupling between parent and child classes.
Why Option A is wrong: Composition promotes loose coupling.
Why Option B is wrong: (Not wrong – this is correct.)
Why Option C is wrong: Abstraction hides details.
Why Option D is wrong: Encapsulation protects data.')

(254,'OOPS','Basic',
'Which keyword allows only one instance of a class to exist?',
'abstract',
'final',
'static',
'private constructor',
'D',
'Correct Answer: D.
Why it is correct: A private constructor prevents external instantiation, used in Singleton pattern.
Why Option A is wrong: Abstract class cannot be instantiated but can have multiple subclasses.
Why Option B is wrong: Final prevents inheritance.
Why Option C is wrong: Static does not restrict instance count.
Why Option D is wrong: (Not wrong – this is correct.)')

(255,'OOPS','Basic',
'Which concept is used to achieve code extensibility?',
'Inheritance',
'Printing',
'Execution',
'Compilation',
'A',
'Correct Answer: A.
Why it is correct: Inheritance allows extending existing class functionality.
Why Option A is wrong: (Not wrong – this is correct.)
Why Option B is wrong: Printing outputs data.
Why Option C is wrong: Execution runs code.
Why Option D is wrong: Compilation converts code.')

(256,'OOPS','Basic',
'Which type of binding occurs at runtime?',
'Static binding',
'Early binding',
'Dynamic binding',
'Compile-time binding',
'C',
'Correct Answer: C.
Why it is correct: Dynamic binding resolves method calls at runtime.
Why Option A is wrong: Static binding happens at compile time.
Why Option B is wrong: Early binding is compile-time.
Why Option C is wrong: (Not wrong – this is correct.)
Why Option D is wrong: Compile-time binding occurs before execution.')

(257,'OOPS','Basic',
'Which feature supports implementation hiding?',
'Abstraction',
'Looping',
'Execution',
'Printing',
'A',
'Correct Answer: A.
Why it is correct: Abstraction hides internal implementation details.
Why Option A is wrong: (Not wrong – this is correct.)
Why Option B is wrong: Looping repeats code.
Why Option C is wrong: Execution runs program.
Why Option D is wrong: Printing outputs data.')

(258,'OOPS','Basic',
'Which keyword ensures a variable cannot be modified?',
'static',
'final',
'abstract',
'volatile',
'B',
'Correct Answer: B.
Why it is correct: Final variable cannot be reassigned after initialization.
Why Option A is wrong: Static belongs to class.
Why Option B is wrong: (Not wrong – this is correct.)
Why Option C is wrong: Abstract is for classes/methods.
Why Option D is wrong: Volatile relates to threads.')

(259,'OOPS','Basic',
'Which principle allows treating subclass object as parent type?',
'Inheritance',
'Upcasting',
'Encapsulation',
'Compilation',
'B',
'Correct Answer: B.
Why it is correct: Upcasting allows treating subclass object as parent type.
Why Option A is wrong: Inheritance enables relationship but not the casting itself.
Why Option B is wrong: (Not wrong – this is correct.)
Why Option C is wrong: Encapsulation hides data.
Why Option D is wrong: Compilation translates code.')

(260,'OOPS','Basic',
'Which method type cannot access instance variables directly?',
'Instance method',
'Static method',
'Abstract method',
'Overloaded method',
'B',
'Correct Answer: B.
Why it is correct: Static methods belong to class and cannot directly access instance variables.
Why Option A is wrong: Instance methods can access instance variables.
Why Option B is wrong: (Not wrong – this is correct.)
Why Option C is wrong: Abstract methods depend on implementation.
Why Option D is wrong: Overloaded methods can be instance methods.')

(261,'OOPS','Basic',
'Which concept helps achieve modular programming?',
'Encapsulation',
'Execution',
'Printing',
'Compilation',
'A',
'Correct Answer: A.
Why it is correct: Encapsulation groups related data and methods together.
Why Option A is wrong: (Not wrong – this is correct.)
Why Option B is wrong: Execution runs code.
Why Option C is wrong: Printing outputs data.
Why Option D is wrong: Compilation translates code.')

(262,'OOPS','Basic',
'Which inheritance type involves more than one level?',
'Single',
'Multilevel',
'Hierarchical',
'Multiple',
'B',
'Correct Answer: B.
Why it is correct: Multilevel inheritance involves a chain of inheritance.
Why Option A is wrong: Single has only one level.
Why Option B is wrong: (Not wrong – this is correct.)
Why Option C is wrong: Hierarchical has multiple subclasses.
Why Option D is wrong: Multiple is not supported in Java classes.')

(263,'OOPS','Basic',
'Which concept provides flexibility in method behavior?',
'Polymorphism',
'Encapsulation',
'Execution',
'Printing',
'A',
'Correct Answer: A.
Why it is correct: Polymorphism allows methods to behave differently based on context.
Why Option A is wrong: (Not wrong – this is correct.)
Why Option B is wrong: Encapsulation protects data.
Why Option C is wrong: Execution runs program.
Why Option D is wrong: Printing outputs data.')

(264,'OOPS','Basic',
'Which keyword is used to inherit class in C++?',
'extends',
'implements',
':',
'using',
'C',
'Correct Answer: C.
Why it is correct: In C++, inheritance is declared using colon (:).
Why Option A is wrong: Extends is Java keyword.
Why Option B is wrong: Implements is Java interface keyword.
Why Option C is wrong: (Not wrong – this is correct.)
Why Option D is wrong: Using is for namespace.')

(265,'OOPS','Basic',
'Which OOP concept increases security?',
'Encapsulation',
'Execution',
'Compilation',
'Looping',
'A',
'Correct Answer: A.
Why it is correct: Encapsulation protects internal data.
Why Option A is wrong: (Not wrong – this is correct.)
Why Option B is wrong: Execution runs code.
Why Option C is wrong: Compilation translates code.
Why Option D is wrong: Looping controls repetition.')

(266,'OOPS','Basic',
'Which relationship reduces dependency between classes?',
'Inheritance',
'Composition',
'Static binding',
'Execution',
'B',
'Correct Answer: B.
Why it is correct: Composition reduces dependency by using objects as members.
Why Option A is wrong: Inheritance increases dependency.
Why Option B is wrong: (Not wrong – this is correct.)
Why Option C is wrong: Static binding is method resolution.
Why Option D is wrong: Execution runs code.')

(267,'OOPS','Basic',
'Which concept allows same method name with different functionality?',
'Polymorphism',
'Encapsulation',
'Compilation',
'Destructor',
'A',
'Correct Answer: A.
Why it is correct: Polymorphism allows same method name to behave differently.
Why Option A is wrong: (Not wrong – this is correct.)
Why Option B is wrong: Encapsulation hides data.
Why Option C is wrong: Compilation converts code.
Why Option D is wrong: Destructor cleans resources.')

(268,'OOPS','Basic',
'Which type of constructor has no parameters?',
'Parameterized constructor',
'Default constructor',
'Static constructor',
'Private constructor',
'B',
'Correct Answer: B.
Why it is correct: Default constructor has no parameters.
Why Option A is wrong: Parameterized constructor takes arguments.
Why Option B is wrong: (Not wrong – this is correct.)
Why Option C is wrong: Static constructor is language specific.
Why Option D is wrong: Private constructor restricts instantiation.')

(269,'OOPS','Basic',
'Which feature promotes real-world modeling?',
'Objects',
'Compilation',
'Printing',
'Execution',
'A',
'Correct Answer: A.
Why it is correct: Objects represent real-world entities.
Why Option A is wrong: (Not wrong – this is correct.)
Why Option B is wrong: Compilation translates code.
Why Option C is wrong: Printing outputs text.
Why Option D is wrong: Execution runs program.')

(270,'OOPS','Basic',
'Which concept allows dynamic method dispatch?',
'Method Overriding',
'Method Overloading',
'Constructor',
'Encapsulation',
'A',
'Correct Answer: A.
Why it is correct: Overriding enables dynamic method dispatch.
Why Option A is wrong: (Not wrong – this is correct.)
Why Option B is wrong: Overloading is compile-time.
Why Option C is wrong: Constructor initializes object.
Why Option D is wrong: Encapsulation protects data.')

(271,'OOPS','Basic',
'Which concept allows creating a new class based on an existing class?',
'Polymorphism',
'Inheritance',
'Encapsulation',
'Abstraction',
'B',
'Correct Answer: B.
Why it is correct: Inheritance allows a new class to derive properties and behavior from an existing class.
Why Option A is wrong: Polymorphism allows multiple forms of a method, not class creation.
Why Option B is wrong: (Not wrong – this is correct.)
Why Option C is wrong: Encapsulation binds data and methods.
Why Option D is wrong: Abstraction hides implementation details.')

(272,'OOPS','Basic',
'Which OOP concept hides unnecessary details from the user?',
'Inheritance',
'Abstraction',
'Method Overloading',
'Static Binding',
'B',
'Correct Answer: B.
Why it is correct: Abstraction hides internal details and shows only essential features.
Why Option A is wrong: Inheritance enables code reuse.
Why Option B is wrong: (Not wrong – this is correct.)
Why Option C is wrong: Overloading allows same method name with different parameters.
Why Option D is wrong: Static binding occurs at compile time.')

(273,'OOPS','Basic',
'Which feature allows objects to behave differently for the same method call?',
'Encapsulation',
'Compilation',
'Polymorphism',
'Looping',
'C',
'Correct Answer: C.
Why it is correct: Polymorphism enables different implementations of the same method.
Why Option A is wrong: Encapsulation protects data.
Why Option B is wrong: Compilation converts code.
Why Option C is wrong: (Not wrong – this is correct.)
Why Option D is wrong: Looping repeats execution.')

(274,'OOPS','Basic',
'Which keyword is used to stop inheritance of a class?',
'abstract',
'final',
'static',
'protected',
'B',
'Correct Answer: B.
Why it is correct: Final class cannot be extended.
Why Option A is wrong: Abstract classes are meant to be inherited.
Why Option B is wrong: (Not wrong – this is correct.)
Why Option C is wrong: Static is not for preventing inheritance.
Why Option D is wrong: Protected controls visibility.')

(275,'OOPS','Basic',
'Which concept ensures data integrity?',
'Encapsulation',
'Printing',
'Execution',
'Compilation',
'A',
'Correct Answer: A.
Why it is correct: Encapsulation protects data by restricting direct access.
Why Option A is wrong: (Not wrong – this is correct.)
Why Option B is wrong: Printing displays output.
Why Option C is wrong: Execution runs program.
Why Option D is wrong: Compilation translates code.')

(276,'OOPS','Basic',
'Which type of polymorphism is achieved using method overloading?',
'Runtime polymorphism',
'Dynamic binding',
'Compile-time polymorphism',
'Inheritance',
'C',
'Correct Answer: C.
Why it is correct: Method overloading is resolved at compile time.
Why Option A is wrong: Runtime polymorphism uses overriding.
Why Option B is wrong: Dynamic binding occurs at runtime.
Why Option C is wrong: (Not wrong – this is correct.)
Why Option D is wrong: Inheritance is separate concept.')

(277,'OOPS','Basic',
'Which relationship exists when one class contains an object of another class?',
'Inheritance',
'Composition',
'Overriding',
'Abstraction',
'B',
'Correct Answer: B.
Why it is correct: Composition represents HAS-A relationship.
Why Option A is wrong: Inheritance represents IS-A relationship.
Why Option B is wrong: (Not wrong – this is correct.)
Why Option C is wrong: Overriding modifies method behavior.
Why Option D is wrong: Abstraction hides details.')

(278,'OOPS','Basic',
'Which method is automatically invoked when an object is destroyed in C++?',
'Constructor',
'Destructor',
'Main method',
'Static method',
'B',
'Correct Answer: B.
Why it is correct: Destructor releases resources when object is destroyed.
Why Option A is wrong: Constructor creates object.
Why Option B is wrong: (Not wrong – this is correct.)
Why Option C is wrong: Main starts execution.
Why Option D is wrong: Static methods belong to class.')

(279,'OOPS','Basic',
'Which concept reduces interdependency between modules?',
'Composition',
'Inheritance',
'Static binding',
'Looping',
'A',
'Correct Answer: A.
Why it is correct: Composition promotes loose coupling.
Why Option A is wrong: (Not wrong – this is correct.)
Why Option B is wrong: Inheritance increases dependency.
Why Option C is wrong: Static binding is method resolution.
Why Option D is wrong: Looping controls repetition.')

(280,'OOPS','Basic',
'Which access modifier allows access within the same package only in Java?',
'Public',
'Private',
'Protected',
'Default',
'D',
'Correct Answer: D.
Why it is correct: Default (package-private) allows access within same package.
Why Option A is wrong: Public allows access everywhere.
Why Option B is wrong: Private restricts to same class.
Why Option C is wrong: Protected allows subclass access.
Why Option D is wrong: (Not wrong – this is correct.)')

(281,'OOPS','Basic',
'Which keyword is used to refer parent class method?',
'super',
'this',
'parent',
'base',
'A',
'Correct Answer: A.
Why it is correct: Super keyword refers to parent class.
Why Option A is wrong: (Not wrong – this is correct.)
Why Option B is wrong: This refers to current class.
Why Option C is wrong: Parent is not a keyword.
Why Option D is wrong: Base is C# keyword.')

(282,'OOPS','Basic',
'Which concept supports code scalability?',
'Inheritance',
'Printing',
'Execution',
'Compilation',
'A',
'Correct Answer: A.
Why it is correct: Inheritance helps extend functionality easily.
Why Option A is wrong: (Not wrong – this is correct.)
Why Option B is wrong: Printing outputs data.
Why Option C is wrong: Execution runs code.
Why Option D is wrong: Compilation translates code.')

(283,'OOPS','Basic',
'Which concept allows one interface with multiple implementations?',
'Polymorphism',
'Encapsulation',
'Static binding',
'Looping',
'A',
'Correct Answer: A.
Why it is correct: Polymorphism allows multiple implementations of same interface.
Why Option A is wrong: (Not wrong – this is correct.)
Why Option B is wrong: Encapsulation protects data.
Why Option C is wrong: Static binding occurs at compile time.
Why Option D is wrong: Looping repeats execution.')

(284,'OOPS','Basic',
'Which method must be overridden in subclass if abstract?',
'Abstract method',
'Static method',
'Final method',
'Private method',
'A',
'Correct Answer: A.
Why it is correct: Abstract methods must be implemented in subclass.
Why Option A is wrong: (Not wrong – this is correct.)
Why Option B is wrong: Static methods are not overridden.
Why Option C is wrong: Final methods cannot be overridden.
Why Option D is wrong: Private methods cannot be overridden.')

(285,'OOPS','Basic',
'Which concept helps divide large program into manageable pieces?',
'Encapsulation',
'Compilation',
'Execution',
'Printing',
'A',
'Correct Answer: A.
Why it is correct: Encapsulation groups related data and methods.
Why Option A is wrong: (Not wrong – this is correct.)
Why Option B is wrong: Compilation converts code.
Why Option C is wrong: Execution runs program.
Why Option D is wrong: Printing outputs data.')

(286,'OOPS','Basic',
'Which binding happens during method overriding?',
'Dynamic binding',
'Static binding',
'Early binding',
'Compile-time binding',
'A',
'Correct Answer: A.
Why it is correct: Overriding uses dynamic binding at runtime.
Why Option A is wrong: (Not wrong – this is correct.)
Why Option B is wrong: Static binding is compile-time.
Why Option C is wrong: Early binding is compile-time.
Why Option D is wrong: Compile-time binding happens before execution.')

(287,'OOPS','Basic',
'Which keyword prevents variable modification?',
'volatile',
'static',
'final',
'abstract',
'C',
'Correct Answer: C.
Why it is correct: Final variable cannot be reassigned.
Why Option A is wrong: Volatile deals with threads.
Why Option B is wrong: Static belongs to class.
Why Option C is wrong: (Not wrong – this is correct.)
Why Option D is wrong: Abstract is for classes/methods.')

(288,'OOPS','Basic',
'Which concept allows extending behavior without modifying original code?',
'Inheritance',
'Printing',
'Execution',
'Looping',
'A',
'Correct Answer: A.
Why it is correct: Inheritance extends behavior via subclassing.
Why Option A is wrong: (Not wrong – this is correct.)
Why Option B is wrong: Printing outputs data.
Why Option C is wrong: Execution runs program.
Why Option D is wrong: Looping repeats execution.')

(289,'OOPS','Basic',
'Which OOP concept allows dynamic method selection?',
'Overriding',
'Overloading',
'Encapsulation',
'Constructor',
'A',
'Correct Answer: A.
Why it is correct: Method overriding enables runtime method selection.
Why Option A is wrong: (Not wrong – this is correct.)
Why Option B is wrong: Overloading is compile-time.
Why Option C is wrong: Encapsulation hides data.
Why Option D is wrong: Constructor initializes object.')

(290,'OOPS','Basic',
'Which concept focuses on what an object does rather than how?',
'Abstraction',
'Inheritance',
'Compilation',
'Printing',
'A',
'Correct Answer: A.
Why it is correct: Abstraction focuses on behavior, not implementation.
Why Option A is wrong: (Not wrong – this is correct.)
Why Option B is wrong: Inheritance reuses code.
Why Option C is wrong: Compilation translates code.
Why Option D is wrong: Printing outputs data.')

(291,'OOPS','Basic',
'Which OOP concept allows creating a generalized structure for related classes?',
'Encapsulation',
'Inheritance',
'Abstraction',
'Looping',
'C',
'Correct Answer: C.
Why it is correct: Abstraction allows defining a generalized structure (like abstract classes or interfaces) for related subclasses.
Why Option A is wrong: Encapsulation protects data but does not generalize structure.
Why Option B is wrong: Inheritance reuses code but does not define abstraction itself.
Why Option C is wrong: (Not wrong – this is correct.)
Why Option D is wrong: Looping controls repetition.')

(292,'OOPS','Basic',
'Which feature allows a class to implement multiple interfaces in Java?',
'Multiple inheritance',
'Interface implementation',
'Constructor chaining',
'Static binding',
'B',
'Correct Answer: B.
Why it is correct: Java allows implementing multiple interfaces using the implements keyword.
Why Option A is wrong: Java does not support multiple inheritance with classes.
Why Option B is wrong: (Not wrong – this is correct.)
Why Option C is wrong: Constructor chaining links constructors.
Why Option D is wrong: Static binding is compile-time resolution.')

(293,'OOPS','Basic',
'Which principle ensures that only necessary operations are exposed?',
'Abstraction',
'Execution',
'Compilation',
'Printing',
'A',
'Correct Answer: A.
Why it is correct: Abstraction exposes only essential features while hiding internal details.
Why Option A is wrong: (Not wrong – this is correct.)
Why Option B is wrong: Execution runs code.
Why Option C is wrong: Compilation translates code.
Why Option D is wrong: Printing displays output.')

(294,'OOPS','Basic',
'Which concept allows child class to modify behavior of parent class method?',
'Method Overriding',
'Method Overloading',
'Encapsulation',
'Static binding',
'A',
'Correct Answer: A.
Why it is correct: Method overriding allows subclass to change implementation of parent method.
Why Option A is wrong: (Not wrong – this is correct.)
Why Option B is wrong: Overloading occurs in same class.
Why Option C is wrong: Encapsulation protects data.
Why Option D is wrong: Static binding is compile-time resolution.')

(295,'OOPS','Basic',
'Which relationship indicates "part-of" association?',
'Inheritance',
'Composition',
'Abstraction',
'Polymorphism',
'B',
'Correct Answer: B.
Why it is correct: Composition represents part-of relationship between objects.
Why Option A is wrong: Inheritance represents IS-A relationship.
Why Option B is wrong: (Not wrong – this is correct.)
Why Option C is wrong: Abstraction hides details.
Why Option D is wrong: Polymorphism allows multiple forms.')

(296,'OOPS','Basic',
'Which keyword ensures a method cannot be overridden?',
'abstract',
'static',
'final',
'protected',
'C',
'Correct Answer: C.
Why it is correct: Final methods cannot be overridden in subclasses.
Why Option A is wrong: Abstract methods must be overridden.
Why Option B is wrong: Static methods are hidden, not prevented explicitly.
Why Option C is wrong: (Not wrong – this is correct.)
Why Option D is wrong: Protected controls access level.')

(297,'OOPS','Basic',
'Which feature supports runtime decision making in OOP?',
'Dynamic binding',
'Static binding',
'Compilation',
'Looping',
'A',
'Correct Answer: A.
Why it is correct: Dynamic binding resolves method calls during runtime.
Why Option A is wrong: (Not wrong – this is correct.)
Why Option B is wrong: Static binding occurs at compile time.
Why Option C is wrong: Compilation translates code.
Why Option D is wrong: Looping repeats statements.')

(298,'OOPS','Basic',
'Which type of constructor is called when no constructor is defined?',
'Parameterized constructor',
'Private constructor',
'Default constructor',
'Static constructor',
'C',
'Correct Answer: C.
Why it is correct: Compiler provides default constructor if none is defined.
Why Option A is wrong: Parameterized constructor requires parameters.
Why Option B is wrong: Private constructor restricts instantiation.
Why Option C is wrong: (Not wrong – this is correct.)
Why Option D is wrong: Static constructor is language-specific.')

(299,'OOPS','Basic',
'Which concept improves flexibility and scalability of systems?',
'Polymorphism',
'Printing',
'Execution',
'Compilation',
'A',
'Correct Answer: A.
Why it is correct: Polymorphism allows flexible method implementation and scalability.
Why Option A is wrong: (Not wrong – this is correct.)
Why Option B is wrong: Printing outputs data.
Why Option C is wrong: Execution runs program.
Why Option D is wrong: Compilation converts code.')

(300,'OOPS','Basic',
'Which principle promotes secure programming practices?',
'Encapsulation',
'Inheritance',
'Looping',
'Execution',
'A',
'Correct Answer: A.
Why it is correct: Encapsulation protects sensitive data by restricting access.
Why Option A is wrong: (Not wrong – this is correct.)
Why Option B is wrong: Inheritance enables reuse.
Why Option C is wrong: Looping controls repetition.
Why Option D is wrong: Execution runs program.')

(301,'OOPS','Basic',
'Which keyword allows access to parent class constructor?',
'super',
'this',
'extends',
'base',
'A',
'Correct Answer: A.
Why it is correct: Super keyword calls parent class constructor.
Why Option A is wrong: (Not wrong – this is correct.)
Why Option B is wrong: This refers to current object.
Why Option C is wrong: Extends declares inheritance.
Why Option D is wrong: Base is C# keyword.')

(302,'OOPS','Basic',
'Which concept is achieved through interfaces in Java?',
'Multiple inheritance of type',
'Single inheritance',
'Data hiding only',
'Static binding',
'A',
'Correct Answer: A.
Why it is correct: Interfaces allow multiple inheritance of type in Java.
Why Option A is wrong: (Not wrong – this is correct.)
Why Option B is wrong: Single inheritance applies to classes.
Why Option C is wrong: Interfaces are not just for data hiding.
Why Option D is wrong: Static binding is compile-time resolution.')

(303,'OOPS','Basic',
'Which method is used to release system resources?',
'Constructor',
'Destructor',
'Main method',
'Static block',
'B',
'Correct Answer: B.
Why it is correct: Destructor frees resources when object is destroyed.
Why Option A is wrong: Constructor initializes object.
Why Option B is wrong: (Not wrong – this is correct.)
Why Option C is wrong: Main starts execution.
Why Option D is wrong: Static block runs at class load.')

(304,'OOPS','Basic',
'Which principle ensures objects interact only through defined interfaces?',
'Encapsulation',
'Compilation',
'Execution',
'Looping',
'A',
'Correct Answer: A.
Why it is correct: Encapsulation ensures controlled interaction via methods.
Why Option A is wrong: (Not wrong – this is correct.)
Why Option B is wrong: Compilation translates code.
Why Option C is wrong: Execution runs program.
Why Option D is wrong: Looping repeats statements.')

(305,'OOPS','Basic',
'Which concept allows one class to acquire properties of another?',
'Inheritance',
'Abstraction',
'Printing',
'Execution',
'A',
'Correct Answer: A.
Why it is correct: Inheritance allows a class to acquire properties and methods of another class.
Why Option A is wrong: (Not wrong – this is correct.)
Why Option B is wrong: Abstraction hides implementation.
Why Option C is wrong: Printing displays output.
Why Option D is wrong: Execution runs program.')

(306,'OOPS','Basic',
'Which concept focuses on reducing complexity?',
'Abstraction',
'Looping',
'Compilation',
'Printing',
'A',
'Correct Answer: A.
Why it is correct: Abstraction hides complex implementation details.
Why Option A is wrong: (Not wrong – this is correct.)
Why Option B is wrong: Looping repeats execution.
Why Option C is wrong: Compilation converts code.
Why Option D is wrong: Printing outputs data.')

(307,'OOPS','Basic',
'Which type of polymorphism is method overriding?',
'Compile-time polymorphism',
'Runtime polymorphism',
'Static polymorphism',
'Early binding',
'B',
'Correct Answer: B.
Why it is correct: Method overriding occurs at runtime.
Why Option A is wrong: Compile-time polymorphism is overloading.
Why Option B is wrong: (Not wrong – this is correct.)
Why Option C is wrong: Static polymorphism refers to overloading.
Why Option D is wrong: Early binding is compile-time.')

(308,'OOPS','Basic',
'Which keyword allows class-level variables?',
'static',
'final',
'abstract',
'volatile',
'A',
'Correct Answer: A.
Why it is correct: Static variables belong to class rather than instance.
Why Option A is wrong: (Not wrong – this is correct.)
Why Option B is wrong: Final prevents reassignment.
Why Option C is wrong: Abstract is for methods/classes.
Why Option D is wrong: Volatile relates to threads.')

(309,'OOPS','Basic',
'Which relationship promotes reuse without tight coupling?',
'Composition',
'Inheritance',
'Static binding',
'Execution',
'A',
'Correct Answer: A.
Why it is correct: Composition allows reuse with loose coupling.
Why Option A is wrong: (Not wrong – this is correct.)
Why Option B is wrong: Inheritance creates tighter dependency.
Why Option C is wrong: Static binding is compile-time resolution.
Why Option D is wrong: Execution runs program.')

(310,'OOPS','Basic',
'Which concept enables flexibility in program design?',
'Polymorphism',
'Compilation',
'Printing',
'Looping',
'A',
'Correct Answer: A.
Why it is correct: Polymorphism allows flexible method behavior.
Why Option A is wrong: (Not wrong – this is correct.)
Why Option B is wrong: Compilation translates code.
Why Option C is wrong: Printing outputs data.
Why Option D is wrong: Looping repeats execution.')

(311,'OOPS','Basic',
'Which keyword prevents inheritance of a method?',
'final',
'abstract',
'static',
'protected',
'A',
'Correct Answer: A.
Why it is correct: Final method cannot be overridden.
Why Option A is wrong: (Not wrong – this is correct.)
Why Option B is wrong: Abstract requires overriding.
Why Option C is wrong: Static methods are hidden.
Why Option D is wrong: Protected controls access.')

(312,'OOPS','Basic',
'Which feature enables late binding?',
'Dynamic binding',
'Static binding',
'Compilation',
'Looping',
'A',
'Correct Answer: A.
Why it is correct: Dynamic binding occurs at runtime.
Why Option A is wrong: (Not wrong – this is correct.)
Why Option B is wrong: Static binding occurs at compile time.
Why Option C is wrong: Compilation converts code.
Why Option D is wrong: Looping repeats statements.')

(313,'OOPS','Basic',
'Which constructor is used in Singleton pattern?',
'Public constructor',
'Parameterized constructor',
'Private constructor',
'Static constructor',
'C',
'Correct Answer: C.
Why it is correct: Private constructor prevents external instantiation.
Why Option A is wrong: Public allows multiple objects.
Why Option B is wrong: Parameterized still allows multiple objects.
Why Option C is wrong: (Not wrong – this is correct.)
Why Option D is wrong: Static constructor does not restrict instance creation.')

(314,'OOPS','Basic',
'Which concept improves maintainability of code?',
'Encapsulation',
'Execution',
'Printing',
'Compilation',
'A',
'Correct Answer: A.
Why it is correct: Encapsulation organizes and protects code structure.
Why Option A is wrong: (Not wrong – this is correct.)
Why Option B is wrong: Execution runs program.
Why Option C is wrong: Printing outputs data.
Why Option D is wrong: Compilation translates code.')

(315,'OOPS','Basic',
'Which relationship is stronger in dependency?',
'Inheritance',
'Composition',
'Abstraction',
'Polymorphism',
'A',
'Correct Answer: A.
Why it is correct: Inheritance creates strong dependency between classes.
Why Option A is wrong: (Not wrong – this is correct.)
Why Option B is wrong: Composition reduces dependency.
Why Option C is wrong: Abstraction hides details.
Why Option D is wrong: Polymorphism changes behavior.')

(316,'OOPS','Basic',
'Which concept allows same function name with different parameters?',
'Overloading',
'Overriding',
'Encapsulation',
'Compilation',
'A',
'Correct Answer: A.
Why it is correct: Overloading allows same method name with different parameter lists.
Why Option A is wrong: (Not wrong – this is correct.)
Why Option B is wrong: Overriding requires inheritance.
Why Option C is wrong: Encapsulation hides data.
Why Option D is wrong: Compilation translates code.')

(317,'OOPS','Basic',
'Which principle hides implementation but shows functionality?',
'Abstraction',
'Inheritance',
'Execution',
'Printing',
'A',
'Correct Answer: A.
Why it is correct: Abstraction hides internal implementation.
Why Option A is wrong: (Not wrong – this is correct.)
Why Option B is wrong: Inheritance shares code.
Why Option C is wrong: Execution runs program.
Why Option D is wrong: Printing outputs data.')

(318,'OOPS','Basic',
'Which keyword allows subclassing?',
'extends',
'implements',
'final',
'private',
'A',
'Correct Answer: A.
Why it is correct: Extends keyword is used to inherit a class in Java.
Why Option A is wrong: (Not wrong – this is correct.)
Why Option B is wrong: Implements is for interfaces.
Why Option C is wrong: Final prevents inheritance.
Why Option D is wrong: Private restricts access.')

(319,'OOPS','Basic',
'Which concept enables object interaction through methods?',
'Encapsulation',
'Looping',
'Compilation',
'Execution',
'A',
'Correct Answer: A.
Why it is correct: Encapsulation allows controlled interaction through methods.
Why Option A is wrong: (Not wrong – this is correct.)
Why Option B is wrong: Looping repeats statements.
Why Option C is wrong: Compilation translates code.
Why Option D is wrong: Execution runs program.')

(320,'OOPS','Basic',
'Which principle improves code flexibility and extensibility?',
'Polymorphism',
'Printing',
'Execution',
'Compilation',
'A',
'Correct Answer: A.
Why it is correct: Polymorphism enables flexible behavior changes.
Why Option A is wrong: (Not wrong – this is correct.)
Why Option B is wrong: Printing outputs data.
Why Option C is wrong: Execution runs program.
Why Option D is wrong: Compilation converts code.')


(321,'OOPS','Basic',
'What is encapsulation in OOPS?',
'Binding data and methods together in a class',
'Hiding only variables',
'Using multiple inheritance',
'Creating multiple objects',
'A',
'Correct Answer: A.
Encapsulation binds data and methods into a single unit called a class and restricts access using access modifiers.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
It is not just hiding variables; it includes binding data and methods.
Why Option C is wrong.
Multiple inheritance is a different concept.
Why Option D is wrong.
Creating objects is instantiation, not encapsulation.'),

(322,'OOPS','Basic',
'Which keyword is used to inherit a class in Java?',
'this',
'super',
'extends',
'implements',
'C',
'Correct Answer: C.
The extends keyword is used to inherit a class in Java.
Why Option A is wrong.
this refers to the current object.
Why Option B is wrong.
super refers to the parent class object.
Why Option C is wrong.
Option C is correct.
Why Option D is wrong.
implements is used for interfaces.'),

(323,'OOPS','Basic',
'What does polymorphism allow?',
'Only one method per class',
'Same method name with different behavior',
'No inheritance',
'Only private methods',
'B',
'Correct Answer: B.
Polymorphism allows the same method name to behave differently.
Why Option A is wrong.
Polymorphism supports multiple forms.
Why Option B is wrong.
Option B is correct.
Why Option C is wrong.
Polymorphism often works with inheritance.
Why Option D is wrong.
Access modifiers are unrelated.'),

(324,'OOPS','Basic',
'Which concept helps in achieving data hiding?',
'Inheritance',
'Encapsulation',
'Polymorphism',
'Abstraction',
'B',
'Correct Answer: B.
Encapsulation hides data using private variables and public methods.
Why Option A is wrong.
Inheritance is for code reuse.
Why Option B is wrong.
Option B is correct.
Why Option C is wrong.
Polymorphism provides multiple behavior.
Why Option D is wrong.
Abstraction hides implementation but encapsulation protects data.'),

(325,'OOPS','Basic',
'What is an abstract class?',
'A class with only concrete methods',
'A class that cannot be instantiated',
'A class without variables',
'A final class',
'B',
'Correct Answer: B.
An abstract class cannot be instantiated directly.
Why Option A is wrong.
Abstract classes may contain abstract methods.
Why Option B is wrong.
Option B is correct.
Why Option C is wrong.
Abstract classes can have variables.
Why Option D is wrong.
Final class cannot be inherited.'),

(326,'OOPS','Basic',
'What is method overloading?',
'Same method name, different parameters',
'Same method name, same parameters',
'Different method names',
'Overriding parent method',
'A',
'Correct Answer: A.
Method overloading means same method name with different parameters.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Same parameters cause duplication error.
Why Option C is wrong.
Different names is not overloading.
Why Option D is wrong.
That is overriding.'),

(327,'OOPS','Basic',
'Which access modifier gives highest restriction?',
'public',
'protected',
'private',
'default',
'C',
'Correct Answer: C.
Private members are accessible only within the same class.
Why Option A is wrong.
Public gives full access.
Why Option B is wrong.
Protected allows subclass access.
Why Option C is wrong.
Option C is correct.
Why Option D is wrong.
Default allows package access.'),

(328,'OOPS','Basic',
'What is constructor used for?',
'Deleting object',
'Initializing object',
'Destroying class',
'Hiding data',
'B',
'Correct Answer: B.
Constructor initializes object at creation.
Why Option A is wrong.
Deleting object is destructor.
Why Option B is wrong.
Option B is correct.
Why Option C is wrong.
Constructor does not destroy class.
Why Option D is wrong.
Data hiding is encapsulation.'),

(329,'OOPS','Basic',
'What is overriding?',
'Changing method signature',
'Rewriting parent method in child class',
'Creating new class',
'Deleting parent method',
'B',
'Correct Answer: B.
Overriding provides new implementation of parent method.
Why Option A is wrong.
Changing signature is overloading.
Why Option B is wrong.
Option B is correct.
Why Option C is wrong.
It does not create new class.
Why Option D is wrong.
Parent method still exists.'),

(330,'OOPS','Basic',
'Which OOPS concept promotes code reuse?',
'Encapsulation',
'Inheritance',
'Polymorphism',
'Abstraction',
'B',
'Correct Answer: B.
Inheritance allows reuse of parent class properties.
Why Option A is wrong.
Encapsulation protects data.
Why Option B is wrong.
Option B is correct.
Why Option C is wrong.
Polymorphism provides flexibility.
Why Option D is wrong.
Abstraction hides implementation.'),

(331,'OOPS','Basic',
'What is an object?',
'A blueprint',
'Instance of class',
'A function',
'A variable',
'B',
'Correct Answer: B.
Object is instance of class.
Why Option A is wrong.
Blueprint is class.
Why Option B is wrong.
Option B is correct.
Why Option C is wrong.
Function is method.
Why Option D is wrong.
Variable stores value.'),

(332,'OOPS','Basic',
'Which keyword refers to current class object?',
'super',
'this',
'extends',
'new',
'B',
'Correct Answer: B.
this refers to current object.
Why Option A is wrong.
super refers to parent.
Why Option B is wrong.
Option B is correct.
Why Option C is wrong.
extends is inheritance keyword.
Why Option D is wrong.
new creates object.'),

(333,'OOPS','Basic',
'Which concept hides implementation details?',
'Encapsulation',
'Inheritance',
'Abstraction',
'Overloading',
'C',
'Correct Answer: C.
Abstraction hides implementation details.
Why Option A is wrong.
Encapsulation binds data.
Why Option B is wrong.
Inheritance reuses code.
Why Option C is wrong.
Option C is correct.
Why Option D is wrong.
Overloading is compile-time polymorphism.'),

(334,'OOPS','Basic',
'Which supports runtime polymorphism?',
'Overloading',
'Overriding',
'Constructor',
'Final method',
'B',
'Correct Answer: B.
Overriding supports runtime polymorphism.
Why Option A is wrong.
Overloading is compile-time.
Why Option B is wrong.
Option B is correct.
Why Option C is wrong.
Constructor is initialization.
Why Option D is wrong.
Final method cannot be overridden.'),

(335,'OOPS','Basic',
'Which method runs automatically when object is created?',
'main()',
'constructor',
'finalize()',
'delete()',
'B',
'Correct Answer: B.
Constructor runs automatically when object is created.
Why Option A is wrong.
main() is program entry.
Why Option B is wrong.
Option B is correct.
Why Option C is wrong.
finalize() is for garbage collection.
Why Option D is wrong.
delete is not Java keyword.'),

(336,'OOPS','Basic',
'What is multiple inheritance?',
'One class inheriting from multiple classes',
'Multiple objects',
'Multiple constructors',
'Multiple variables',
'A',
'Correct Answer: A.
Multiple inheritance means inheriting from more than one class.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Objects are instances.
Why Option C is wrong.
Constructors are unrelated.
Why Option D is wrong.
Variables are data members.'),

(337,'OOPS','Basic',
'Which concept is achieved using interfaces in Java?',
'Multiple inheritance',
'Data hiding',
'Encapsulation',
'Constructor chaining',
'A',
'Correct Answer: A.
Interfaces allow multiple inheritance in Java.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Data hiding is encapsulation.
Why Option C is wrong.
Encapsulation is class design.
Why Option D is wrong.
Constructor chaining uses this/super.'),

(338,'OOPS','Basic',
'What is class?',
'Instance',
'Blueprint of object',
'Method',
'Variable',
'B',
'Correct Answer: B.
Class is blueprint for objects.
Why Option A is wrong.
Instance is object.
Why Option B is wrong.
Option B is correct.
Why Option C is wrong.
Method is function.
Why Option D is wrong.
Variable stores data.'),

(339,'OOPS','Basic',
'Which modifier prevents method overriding?',
'static',
'private',
'final',
'abstract',
'C',
'Correct Answer: C.
Final method cannot be overridden.
Why Option A is wrong.
Static can be hidden.
Why Option B is wrong.
Private is not inherited.
Why Option C is wrong.
Option C is correct.
Why Option D is wrong.
Abstract must be overridden.'),

(340,'OOPS','Basic',
'Which OOPS principle reduces complexity?',
'Abstraction',
'Inheritance',
'Constructor',
'Destructor',
'A',
'Correct Answer: A.
Abstraction reduces complexity by hiding unnecessary details.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Inheritance is reuse.
Why Option C is wrong.
Constructor initializes.
Why Option D is wrong.
Destructor cleans memory.'),

(341,'OOPS','Basic',
'Which keyword creates an object in Java?',
'create',
'new',
'object',
'make',
'B',
'Correct Answer: B.
The new keyword is used to create objects.
Why Option A is wrong.
No such keyword.
Why Option B is wrong.
Option B is correct.
Why Option C is wrong.
object is not a keyword.
Why Option D is wrong.
make is invalid.'),

(342,'OOPS','Basic',
'Can a constructor be private?',
'Yes',
'No',
'Only in interface',
'Only in abstract class',
'A',
'Correct Answer: A.
A constructor can be private to restrict object creation.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
It is allowed.
Why Option C is wrong.
Interfaces do not have constructors.
Why Option D is wrong.
Not limited to abstract class.'),

(343,'OOPS','Basic',
'Which is not OOPS principle?',
'Encapsulation',
'Abstraction',
'Compilation',
'Polymorphism',
'C',
'Correct Answer: C.
Compilation is not OOPS principle.
Why Option A is wrong.
Encapsulation is OOPS principle.
Why Option B is wrong.
Abstraction is OOPS principle.
Why Option C is wrong.
Option C is correct.
Why Option D is wrong.
Polymorphism is OOPS principle.'),

(344,'OOPS','Basic',
'Can abstract class have constructor?',
'Yes',
'No',
'Only static',
'Only final',
'A',
'Correct Answer: A.
Abstract class can have constructor.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
It is allowed.
Why Option C is wrong.
Not restricted.
Why Option D is wrong.
Final is unrelated.'),

(345,'OOPS','Basic',
'Which access modifier is default in Java?',
'public',
'private',
'protected',
'package-private',
'D',
'Correct Answer: D.
Default is package-private.
Why Option A is wrong.
Public is explicit.
Why Option B is wrong.
Private is restricted.
Why Option C is wrong.
Protected allows subclass access.
Why Option D is wrong.
Option D is correct.'),

(346,'OOPS','Basic',
'Can static method be overridden?',
'Yes',
'No',
'Only in abstract class',
'Only in interface',
'B',
'Correct Answer: B.
Static methods cannot be overridden.
Why Option A is wrong.
They are hidden, not overridden.
Why Option B is wrong.
Option B is correct.
Why Option C is wrong.
Not related.
Why Option D is wrong.
Not related.'),

(347,'OOPS','Basic',
'What is super keyword used for?',
'Call child constructor',
'Call parent constructor',
'Create object',
'Delete object',
'B',
'Correct Answer: B.
super is used to call parent class constructor or method.
Why Option A is wrong.
Child constructor uses this.
Why Option B is wrong.
Option B is correct.
Why Option C is wrong.
new creates object.
Why Option D is wrong.
No such usage.'),

(348,'OOPS','Basic',
'Which method is entry point of Java program?',
'start()',
'main()',
'run()',
'init()',
'B',
'Correct Answer: B.
main() is entry point.
Why Option A is wrong.
Not standard.
Why Option B is wrong.
Option B is correct.
Why Option C is wrong.
run() used in threads.
Why Option D is wrong.
init() not entry.'),

(349,'OOPS','Basic',
'Which concept allows same function name with different parameters?',
'Overriding',
'Overloading',
'Abstraction',
'Inheritance',
'B',
'Correct Answer: B.
Overloading allows same method name with different parameters.
Why Option A is wrong.
Overriding changes implementation.
Why Option B is wrong.
Option B is correct.
Why Option C is wrong.
Abstraction hides details.
Why Option D is wrong.
Inheritance reuses code.'),

(350,'OOPS','Basic',
'Which OOPS concept combines data and functions?',
'Encapsulation',
'Inheritance',
'Destructor',
'Operator overloading',
'A',
'Correct Answer: A.
Encapsulation combines data and methods into a single unit.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Inheritance is reuse.
Why Option C is wrong.
Destructor destroys object.
Why Option D is wrong.
Operator overloading is different concept.');

(351,'OOPS','Basic',
'Which feature allows an object to take many forms?',
'Encapsulation',
'Polymorphism',
'Inheritance',
'Abstraction',
'B',
'Correct Answer: B.
Polymorphism allows objects to take many forms, enabling flexibility in behavior.
Why Option A is wrong.
Encapsulation hides data and methods but does not change behavior.
Why Option B is wrong.
Option B is correct.
Why Option C is wrong.
Inheritance enables code reuse, not multiple forms.
Why Option D is wrong.
Abstraction hides implementation, does not provide multiple forms.'),

(352,'OOPS','Basic',
'What does the "interface" keyword define in Java?',
'Abstract class',
'Method signature contract',
'Concrete class',
'Variable holder',
'B',
'Correct Answer: B.
Interface defines a contract of methods that implementing classes must provide.
Why Option A is wrong.
Abstract class can have implementation; interface cannot.
Why Option B is wrong.
Option B is correct.
Why Option C is wrong.
Concrete class is a full implementation.
Why Option D is wrong.
Interfaces do not hold variables.'),

(353,'OOPS','Basic',
'Which concept allows hiding internal object details from outside?',
'Polymorphism',
'Abstraction',
'Encapsulation',
'Inheritance',
'B',
'Correct Answer: B.
Abstraction hides internal implementation details from the user.
Why Option A is wrong.
Polymorphism changes behavior, not hide details.
Why Option B is wrong.
Option B is correct.
Why Option C is wrong.
Encapsulation protects data but does not hide logic details completely.
Why Option D is wrong.
Inheritance is for code reuse.'),

(354,'OOPS','Basic',
'What is a class in OOPS?',
'Instance of object',
'Blueprint of object',
'Function',
'Variable',
'B',
'Correct Answer: B.
A class is a blueprint used to create objects.
Why Option A is wrong.
Instance of object is an object, not class.
Why Option B is wrong.
Option B is correct.
Why Option C is wrong.
Function is a method inside a class.
Why Option D is wrong.
Variable is a data holder, not a class.'),

(355,'OOPS','Basic',
'Which OOPS feature ensures "is-a" relationship?',
'Inheritance',
'Encapsulation',
'Polymorphism',
'Abstraction',
'A',
'Correct Answer: A.
Inheritance creates "is-a" relationships between classes.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Encapsulation does not establish "is-a".
Why Option C is wrong.
Polymorphism allows multiple behavior.
Why Option D is wrong.
Abstraction hides implementation.'),

(356,'OOPS','Basic',
'Which OOPS concept restricts access to class members?',
'Encapsulation',
'Polymorphism',
'Inheritance',
'Abstraction',
'A',
'Correct Answer: A.
Encapsulation uses private/protected modifiers to restrict access.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Polymorphism changes method behavior, not restrict access.
Why Option C is wrong.
Inheritance is for reuse, not access restriction.
Why Option D is wrong.
Abstraction hides details but not access.'),

(357,'OOPS','Basic',
'Which of the following cannot be inherited?',
'Private members',
'Public members',
'Protected members',
'Default members',
'A',
'Correct Answer: A.
Private members are not inherited in child classes.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Public members are inherited.
Why Option C is wrong.
Protected members are inherited.
Why Option D is wrong.
Default members are inherited within package.'),

(358,'OOPS','Basic',
'What is method overriding?',
'Changing method name',
'Providing new implementation in child class',
'Creating multiple objects',
'Deleting parent method',
'B',
'Correct Answer: B.
Overriding provides new implementation of a parent class method in a subclass.
Why Option A is wrong.
Method name remains same, not changed.
Why Option B is wrong.
Option B is correct.
Why Option C is wrong.
Creating objects is unrelated.
Why Option D is wrong.
Parent method still exists.'),

(359,'OOPS','Basic',
'Which keyword is used to prevent method overriding?',
'static',
'final',
'abstract',
'private',
'B',
'Correct Answer: B.
Final keyword prevents a method from being overridden.
Why Option A is wrong.
Static method is hidden, not overridden.
Why Option B is wrong.
Option B is correct.
Why Option C is wrong.
Abstract must be overridden.
Why Option D is wrong.
Private methods are not accessible but can exist in child.'),

(360,'OOPS','Basic',
'Which concept allows creating objects from blueprint?',
'Class',
'Object',
'Method',
'Interface',
'B',
'Correct Answer: B.
Object is an instance created from class blueprint.
Why Option A is wrong.
Class is blueprint itself.
Why Option B is wrong.
Option B is correct.
Why Option C is wrong.
Method is a function.
Why Option D is wrong.
Interface is contract, not instance.'),

(361,'OOPS','Basic',
'Which OOPS feature allows one name, many forms?',
'Polymorphism',
'Encapsulation',
'Abstraction',
'Inheritance',
'A',
'Correct Answer: A.
Polymorphism allows same name with different forms (overloading/overriding).
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Encapsulation binds data/methods but no multiple forms.
Why Option C is wrong.
Abstraction hides details.
Why Option D is wrong.
Inheritance is for reuse.'),

(362,'OOPS','Basic',
'Which OOPS concept is achieved using private variables and public methods?',
'Abstraction',
'Polymorphism',
'Encapsulation',
'Inheritance',
'C',
'Correct Answer: C.
Encapsulation binds data and methods, restricting direct access to variables.
Why Option A is wrong.
Abstraction hides implementation but not data.
Why Option B is wrong.
Polymorphism is unrelated.
Why Option C is wrong.
Option C is correct.
Why Option D is wrong.
Inheritance is for reuse.'),

(363,'OOPS','Basic',
'What is a constructor?',
'Method to initialize object',
'Method to delete object',
'Method to override',
'Method to overload',
'A',
'Correct Answer: A.
Constructor initializes an object when it is created.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Deleting object is handled by garbage collection.
Why Option C is wrong.
Overriding is runtime polymorphism.
Why Option D is wrong.
Overloading is compile-time polymorphism.'),

(364,'OOPS','Basic',
'Which type of polymorphism is resolved at compile time?',
'Runtime polymorphism',
'Compile-time polymorphism',
'Dynamic binding',
'Overriding',
'B',
'Correct Answer: B.
Compile-time polymorphism includes method overloading and operator overloading.
Why Option A is wrong.
Runtime polymorphism occurs at execution.
Why Option B is wrong.
Option B is correct.
Why Option C is wrong.
Dynamic binding occurs at runtime.
Why Option D is wrong.
Overriding is runtime polymorphism.'),

(365,'OOPS','Basic',
'Which type of polymorphism is resolved at runtime?',
'Compile-time polymorphism',
'Runtime polymorphism',
'Method overloading',
'Static binding',
'B',
'Correct Answer: B.
Runtime polymorphism is achieved via method overriding and dynamic method dispatch.
Why Option A is wrong.
Compile-time is method overloading.
Why Option B is wrong.
Option B is correct.
Why Option C is wrong.
Overloading is compile-time.
Why Option D is wrong.
Static binding is compile-time.'),

(366,'OOPS','Basic',
'Which keyword refers to parent class members?',
'this',
'super',
'extends',
'final',
'B',
'Correct Answer: B.
super refers to parent class methods or variables.
Why Option A is wrong.
this refers to current object.
Why Option B is wrong.
Option B is correct.
Why Option C is wrong.
extends is inheritance keyword.
Why Option D is wrong.
final is for constants or methods.'),

(367,'OOPS','Basic',
'Which keyword is used to inherit interfaces in Java?',
'extends',
'implements',
'super',
'new',
'B',
'Correct Answer: B.
implements is used for inheriting interfaces.
Why Option A is wrong.
extends is for classes.
Why Option B is wrong.
Option B is correct.
Why Option C is wrong.
super is for parent reference.
Why Option D is wrong.
new is for object creation.'),

(368,'OOPS','Basic',
'What is a final class?',
'Class that can be extended',
'Class that cannot be extended',
'Abstract class',
'Interface',
'B',
'Correct Answer: B.
Final class cannot be extended.
Why Option A is wrong.
Class cannot be extended.
Why Option B is wrong.
Option B is correct.
Why Option C is wrong.
Abstract class can be extended.
Why Option D is wrong.
Interface is unrelated.'),

(369,'OOPS','Basic',
'Which feature allows multiple classes to implement same interface?',
'Polymorphism',
'Abstraction',
'Encapsulation',
'Multiple inheritance via interface',
'D',
'Correct Answer: D.
Interfaces allow multiple inheritance and different classes can implement same interface.
Why Option A is wrong.
Polymorphism is behavior.
Why Option B is wrong.
Abstraction hides implementation.
Why Option C is wrong.
Encapsulation binds data and methods.
Why Option D is wrong.
Option D is correct.'),

(370,'OOPS','Basic',
'Which principle states “open for extension, closed for modification”?',
'Single Responsibility Principle',
'Liskov Substitution Principle',
'Open Closed Principle',
'Interface Segregation Principle',
'C',
'Correct Answer: C.
Open Closed Principle promotes extending behavior without modifying existing code.
Why Option A is wrong.
SRP is one responsibility per class.
Why Option B is wrong.
LSP ensures subtype safety.
Why Option C is wrong.
Option C is correct.
Why Option D is wrong.
ISP focuses on smaller interfaces.'),

(371,'OOPS','Basic',
'Which principle states that subclasses should be substitutable for their base class?',
'Open Closed Principle',
'Liskov Substitution Principle',
'Single Responsibility Principle',
'Dependency Inversion Principle',
'B',
'Correct Answer: B.
LSP ensures derived classes can replace base class without altering correctness.
Why Option A is wrong.
OCP is for extension.
Why Option B is wrong.
Option B is correct.
Why Option C is wrong.
SRP is unrelated.
Why Option D is wrong.
DIP is dependency abstraction.'),

(372,'OOPS','Basic',
'Which principle states that a class should have only one reason to change?',
'Single Responsibility Principle',
'Open Closed Principle',
'Liskov Substitution Principle',
'Dependency Inversion Principle',
'A',
'Correct Answer: A.
SRP ensures each class has a single focus/responsibility.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
OCP is about extension.
Why Option C is wrong.
LSP is substitution.
Why Option D is wrong.
DIP is dependency.'),

(373,'OOPS','Basic',
'Which pattern ensures a class has only one instance?',
'Singleton',
'Factory',
'Observer',
'Builder',
'A',
'Correct Answer: A.
Singleton restricts class to single instance.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Factory creates objects but not single instance.
Why Option C is wrong.
Observer manages events.
Why Option D is wrong.
Builder constructs objects.'),

(374,'OOPS','Basic',
'Which pattern provides a simplified interface to a complex subsystem?',
'Facade',
'Proxy',
'Observer',
'Decorator',
'A',
'Correct Answer: A.
Facade simplifies usage of complex systems.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Proxy controls access.
Why Option C is wrong.
Observer handles notifications.
Why Option D is wrong.
Decorator adds responsibilities.'),

(375,'OOPS','Basic',
'Which pattern controls access to another object?',
'Proxy',
'Facade',
'Builder',
'Strategy',
'A',
'Correct Answer: A.
Proxy provides a placeholder to control access to real object.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Facade simplifies interface.
Why Option C is wrong.
Builder constructs objects.
Why Option D is wrong.
Strategy selects algorithm.'),

(376,'OOPS','Basic',
'Which pattern clones an object?',
'Prototype',
'Factory',
'Singleton',
'Observer',
'A',
'Correct Answer: A.
Prototype creates new object by copying existing object.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Factory creates without cloning.
Why Option C is wrong.
Singleton restricts instance.
Why Option D is wrong.
Observer is notification pattern.'),

(377,'OOPS','Basic',
'Which pattern provides interchangeable algorithms at runtime?',
'Strategy',
'Builder',
'Facade',
'Prototype',
'A',
'Correct Answer: A.
Strategy allows runtime selection of algorithm.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Builder constructs objects.
Why Option C is wrong.
Facade simplifies subsystem.
Why Option D is wrong.
Prototype clones objects.'),

(378,'OOPS','Basic',
'Which concept defines weak ownership between objects?',
'Aggregation',
'Composition',
'Inheritance',
'Polymorphism',
'A',
'Correct Answer: A.
Aggregation represents a "has-a" relationship where part can exist independently.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Composition implies strong ownership.
Why Option C is wrong.
Inheritance is "is-a".
Why Option D is wrong.
Polymorphism is behavior.'),

(379,'OOPS','Basic',
'Which concept defines strong ownership between objects?',
'Composition',
'Aggregation',
'Association',
'Inheritance',
'A',
'Correct Answer: A.
Composition implies part cannot exist without whole.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Aggregation is weak ownership.
Why Option C is wrong.
Association is generic link.
Why Option D is wrong.
Inheritance is "is-a".'),

(380,'OOPS','Basic',
'Which keyword is used to refer current class instance?',
'this',
'super',
'new',
'class',
'A',
'Correct Answer: A.
this refers to current object instance.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
super refers to parent.
Why Option C is wrong.
new creates object.
Why Option D is wrong.
class is declaration keyword.'),

(381,'OOPS','Basic',
'Which keyword prevents inheritance of class?',
'final',
'static',
'abstract',
'private',
'A',
'Correct Answer: A.
Final class cannot be extended.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Static does not prevent inheritance.
Why Option C is wrong.
Abstract can be inherited.
Why Option D is wrong.
Private is access modifier, not inheritance control.'),

(382,'OOPS','Basic',
'Which concept allows objects to be treated as instances of their parent class?',
'Polymorphism',
'Encapsulation',
'Abstraction',
'Inheritance',
'A',
'Correct Answer: A.
Polymorphism allows child object to be referenced as parent type.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Encapsulation is data protection.
Why Option C is wrong.
Abstraction hides details.
Why Option D is wrong.
Inheritance is code reuse.'),

(383,'OOPS','Basic',
'Which OOPS feature allows hiding code implementation from user?',
'Abstraction',
'Encapsulation',
'Polymorphism',
'Inheritance',
'A',
'Correct Answer: A.
Abstraction hides implementation and exposes only functionality.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Encapsulation hides data but not full implementation.
Why Option C is wrong.
Polymorphism is behavior.
Why Option D is wrong.
Inheritance is reuse.'),

(384,'OOPS','Basic',
'Which type of class cannot be instantiated?',
'Concrete class',
'Abstract class',
'Interface implementation',
'Final class',
'B',
'Correct Answer: B.
Abstract class cannot be instantiated directly.
Why Option A is wrong.
Concrete class can be instantiated.
Why Option B is wrong.
Option B is correct.
Why Option C is wrong.
Interfaces cannot be instantiated directly but must be implemented.
Why Option D is wrong.
Final class can be instantiated.'),

(385,'OOPS','Basic',
'Which keyword is used to inherit a class in Java?',
'extends',
'implements',
'super',
'this',
'A',
'Correct Answer: A.
extends is used for class inheritance.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
implements is for interfaces.
Why Option C is wrong.
super refers to parent object.
Why Option D is wrong.
this refers to current instance.'),

(386,'OOPS','Basic',
'Which is not a type of inheritance in Java?',
'Single',
'Multiple',
'Multilevel',
'Polymorphic',
'D',
'Correct Answer: D.
Polymorphic is not an inheritance type.
Why Option A is wrong.
Single is valid inheritance type.
Why Option B is wrong.
Multiple is valid (via interfaces in Java).
Why Option C is wrong.
Multilevel is valid.
Why Option D is wrong.
Option D is correct.'),

(387,'OOPS','Basic',
'Which keyword is used to call parent class constructor?',
'super',
'this',
'extends',
'new',
'A',
'Correct Answer: A.
super calls parent class constructor.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
this refers to current constructor.
Why Option C is wrong.
extends is inheritance.
Why Option D is wrong.
new creates object.'),

(388,'OOPS','Basic',
'Which OOPS feature allows behavior changes at runtime?',
'Polymorphism',
'Encapsulation',
'Abstraction',
'Inheritance',
'A',
'Correct Answer: A.
Polymorphism allows method behavior to be determined at runtime (dynamic dispatch).
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Encapsulation hides data.
Why Option C is wrong.
Abstraction hides details.
Why Option D is wrong.
Inheritance is code reuse.'),

(389,'OOPS','Basic',
'Which keyword is used to define constants in Java?',
'const',
'final',
'static',
'immutable',
'B',
'Correct Answer: B.
final is used to declare constants.
Why Option A is wrong.
const is not a Java keyword.
Why Option B is wrong.
Option B is correct.
Why Option C is wrong.
static defines class-level variables.
Why Option D is wrong.
immutable is concept, not keyword.'),

(390,'OOPS','Basic',
'Which pattern ensures object creation is abstracted from client?',
'Factory',
'Singleton',
'Observer',
'Decorator',
'A',
'Correct Answer: A.
Factory pattern abstracts object creation.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Singleton restricts instance.
Why Option C is wrong.
Observer manages events.
Why Option D is wrong.
Decorator adds responsibility.'),

(391,'OOPS','Basic',
'Which OOPS concept is also called “HAS-A” relationship?',
'Inheritance',
'Aggregation',
'Polymorphism',
'Abstraction',
'B',
'Correct Answer: B.
Aggregation represents “HAS-A” relationship.
Why Option A is wrong.
Inheritance is “IS-A”.
Why Option B is wrong.
Option B is correct.
Why Option C is wrong.
Polymorphism is behavior.
Why Option D is wrong.
Abstraction hides implementation.'),

(392,'OOPS','Basic',
'Which access modifier allows access to subclass only?',
'private',
'public',
'protected',
'default',
'C',
'Correct Answer: C.
Protected members are accessible to subclasses.
Why Option A is wrong.
Private restricts to class only.
Why Option B is wrong.
Public allows all.
Why Option C is wrong.
Option C is correct.
Why Option D is wrong.
Default allows package-level access.'),

(393,'OOPS','Basic',
'Which pattern allows addition of responsibilities dynamically?',
'Decorator',
'Proxy',
'Facade',
'Observer',
'A',
'Correct Answer: A.
Decorator allows dynamic addition of behavior.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Proxy controls access.
Why Option C is wrong.
Facade simplifies interface.
Why Option D is wrong.
Observer handles notifications.'),

(394,'OOPS','Basic',
'Which OOPS concept allows creating multiple forms of methods with same name?',
'Polymorphism',
'Encapsulation',
'Abstraction',
'Inheritance',
'A',
'Correct Answer: A.
Polymorphism allows method overloading/overriding.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Encapsulation does not allow multiple forms.
Why Option C is wrong.
Abstraction hides implementation.
Why Option D is wrong.
Inheritance is code reuse.'),

(395,'OOPS','Basic',
'Which keyword refers to current object’s constructor?',
'this',
'super',
'extends',
'final',
'A',
'Correct Answer: A.
this can be used to call another constructor in same class.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
super calls parent constructor.
Why Option C is wrong.
extends is inheritance.
Why Option D is wrong.
final is constant.'),

(396,'OOPS','Basic',
'Which keyword is used to inherit multiple interfaces?',
'extends',
'implements',
'super',
'this',
'B',
'Correct Answer: B.
implements allows multiple interfaces to be inherited.
Why Option A is wrong.
extends is for classes.
Why Option B is wrong.
Option B is correct.
Why Option C is wrong.
super is parent reference.
Why Option D is wrong.
this refers to current object.'),

(397,'OOPS','Basic',
'Which pattern allows an object to control access to another object?',
'Proxy',
'Decorator',
'Singleton',
'Observer',
'A',
'Correct Answer: A.
Proxy pattern controls access to real object.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Decorator adds behavior.
Why Option C is wrong.
Singleton restricts instance.
Why Option D is wrong.
Observer manages notifications.'),

(398,'OOPS','Basic',
'Which pattern ensures single instance creation?',
'Singleton',
'Factory',
'Prototype',
'Builder',
'A',
'Correct Answer: A.
Singleton restricts class to one object.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Factory creates multiple objects.
Why Option C is wrong.
Prototype clones objects.
Why Option D is wrong.
Builder constructs objects.'),

(399,'OOPS','Basic',
'Which OOPS feature enables code reuse through parent-child relationship?',
'Polymorphism',
'Encapsulation',
'Inheritance',
'Abstraction',
'C',
'Correct Answer: C.
Inheritance enables code reuse by deriving new class from existing one.
Why Option A is wrong.
Polymorphism is behavior.
Why Option B is wrong.
Encapsulation hides data.
Why Option C is wrong.
Option C is correct.
Why Option D is wrong.
Abstraction hides implementation.'),

(400,'OOPS','Basic',
'Which pattern provides a contract of methods without implementation?',
'Interface',
'Abstract class',
'Concrete class',
'Final class',
'A',
'Correct Answer: A.
Interface provides method signatures without implementation for classes to implement.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Abstract class may have implementation.
Why Option C is wrong.
Concrete class has full implementation.
Why Option D is wrong.
Final class cannot be extended.');

(401,'OOPS','Basic',
'Which concept allows an object to hide its internal state and require all interaction through methods?',
'Encapsulation',
'Polymorphism',
'Abstraction',
'Inheritance',
'A',
'Correct Answer: A.
Encapsulation restricts direct access to an object’s internal data and provides controlled access via methods.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Polymorphism changes behavior but does not hide state.
Why Option C is wrong.
Abstraction hides implementation details but not necessarily data.
Why Option D is wrong.
Inheritance enables reuse but does not hide state.'),

(402,'OOPS','Basic',
'Which OOPS feature allows a single interface to represent different types of objects?',
'Polymorphism',
'Encapsulation',
'Abstraction',
'Inheritance',
'A',
'Correct Answer: A.
Polymorphism allows objects of different classes to be treated uniformly through a common interface.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Encapsulation is about data protection, not interface uniformity.
Why Option C is wrong.
Abstraction hides implementation.
Why Option D is wrong.
Inheritance allows reuse, not multiple forms.'),

(403,'OOPS','Basic',
'Which keyword in Java is used to prevent a class from being subclassed?',
'final',
'static',
'abstract',
'private',
'A',
'Correct Answer: A.
The final keyword prevents inheritance of a class.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Static does not prevent inheritance.
Why Option C is wrong.
Abstract classes are meant to be subclassed.
Why Option D is wrong.
Private is an access modifier, not for inheritance control.'),

(404,'OOPS','Basic',
'Which type of inheritance allows a class to inherit from more than one class?',
'Single inheritance',
'Multiple inheritance',
'Multilevel inheritance',
'Hierarchical inheritance',
'B',
'Correct Answer: B.
Multiple inheritance allows a class to derive features from more than one parent class.
Why Option A is wrong.
Single inheritance only allows one parent.
Why Option B is wrong.
Option B is correct.
Why Option C is wrong.
Multilevel inheritance forms a chain of classes.
Why Option D is wrong.
Hierarchical inheritance is one parent, multiple children.'),

(405,'OOPS','Basic',
'Which keyword is used in Java to refer to the immediate parent class?',
'super',
'this',
'extends',
'final',
'A',
'Correct Answer: A.
super is used to call parent class methods or constructor.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
this refers to current object.
Why Option C is wrong.
extends is used for inheritance declaration.
Why Option D is wrong.
final restricts modification.'),

(406,'OOPS','Basic',
'Which OOPS concept ensures that a subclass can replace its parent class without altering program behavior?',
'Liskov Substitution Principle',
'Single Responsibility Principle',
'Open Closed Principle',
'Interface Segregation Principle',
'A',
'Correct Answer: A.
LSP ensures that objects of a subclass can be used wherever parent class objects are expected.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
SRP defines single responsibility per class.
Why Option C is wrong.
OCP is about extension without modification.
Why Option D is wrong.
ISP is about creating small, specific interfaces.'),

(407,'OOPS','Basic',
'Which design pattern restricts instantiation of a class to a single object?',
'Singleton',
'Factory',
'Observer',
'Builder',
'A',
'Correct Answer: A.
Singleton pattern ensures only one instance of a class exists and provides global access.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Factory creates objects but not restricted to one.
Why Option C is wrong.
Observer is about notifications.
Why Option D is wrong.
Builder constructs objects in steps.'),

(408,'OOPS','Basic',
'Which pattern provides a simplified interface to a larger body of code?',
'Facade',
'Proxy',
'Decorator',
'Strategy',
'A',
'Correct Answer: A.
Facade offers a unified interface to a set of interfaces in a subsystem, simplifying usage.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Proxy controls access, not simplify interfaces.
Why Option C is wrong.
Decorator adds responsibilities dynamically.
Why Option D is wrong.
Strategy selects algorithms dynamically.'),

(409,'OOPS','Basic',
'Which pattern allows behavior of an object to change dynamically at runtime?',
'Strategy',
'Observer',
'Singleton',
'Builder',
'A',
'Correct Answer: A.
Strategy pattern allows selection of algorithms at runtime to change behavior.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Observer is for notifications.
Why Option C is wrong.
Singleton restricts instance creation.
Why Option D is wrong.
Builder constructs objects stepwise.'),

(410,'OOPS','Basic',
'Which OOPS concept represents a “has-a” relationship where part can exist independently of whole?',
'Aggregation',
'Composition',
'Inheritance',
'Polymorphism',
'A',
'Correct Answer: A.
Aggregation represents weak ownership, where the part can exist without the whole.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Composition implies strong ownership.
Why Option C is wrong.
Inheritance is “is-a”.
Why Option D is wrong.
Polymorphism is about behavior, not relationships.'),

(411,'OOPS','Basic',
'Which concept represents a strong ownership where part cannot exist without whole?',
'Composition',
'Aggregation',
'Association',
'Inheritance',
'A',
'Correct Answer: A.
Composition represents strong ownership; part’s lifecycle depends on whole.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Aggregation allows independent part.
Why Option C is wrong.
Association is a general link.
Why Option D is wrong.
Inheritance is “is-a” relationship.'),

(412,'OOPS','Basic',
'Which keyword in Java is used to refer to the current object?',
'this',
'super',
'new',
'class',
'A',
'Correct Answer: A.
this keyword refers to the current object instance.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
super refers to parent class.
Why Option C is wrong.
new creates objects.
Why Option D is wrong.
class is a declaration keyword.'),

(413,'OOPS','Basic',
'Which keyword in Java is used to prevent method overriding?',
'final',
'abstract',
'static',
'private',
'A',
'Correct Answer: A.
Final keyword prevents a method from being overridden in subclasses.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Abstract requires overriding.
Why Option C is wrong.
Static methods can be hidden, not overridden.
Why Option D is wrong.
Private methods are not visible to subclasses.'),

(414,'OOPS','Basic',
'Which feature allows a class to define multiple methods with same name but different parameters?',
'Overloading',
'Overriding',
'Encapsulation',
'Inheritance',
'A',
'Correct Answer: A.
Method overloading allows same method name with different parameters within a class.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Overriding changes behavior at runtime, not signature.
Why Option C is wrong.
Encapsulation restricts access.
Why Option D is wrong.
Inheritance is for reuse.'),

(415,'OOPS','Basic',
'Which feature allows redefining a parent class method in child class?',
'Overriding',
'Overloading',
'Polymorphism',
'Abstraction',
'A',
'Correct Answer: A.
Overriding enables runtime polymorphism by redefining parent method in child class.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Overloading is compile-time polymorphism.
Why Option C is wrong.
Polymorphism is behavior, not specific action.
Why Option D is wrong.
Abstraction hides implementation.'),

(416,'OOPS','Basic',
'Which OOPS principle states that a class should have only one reason to change?',
'Single Responsibility Principle',
'Open Closed Principle',
'Liskov Substitution Principle',
'Interface Segregation Principle',
'A',
'Correct Answer: A.
SRP enforces that a class should focus on a single responsibility.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
OCP is about extension without modification.
Why Option C is wrong.
LSP is about substitutability.
Why Option D is wrong.
ISP is about smaller interfaces.'),

(417,'OOPS','Basic',
'Which OOPS principle ensures subclasses can replace base classes safely?',
'Liskov Substitution Principle',
'Single Responsibility Principle',
'Open Closed Principle',
'Dependency Inversion Principle',
'A',
'Correct Answer: A.
LSP ensures that subclass objects can replace parent objects without altering behavior.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
SRP is about single responsibility.
Why Option C is wrong.
OCP is about extension.
Why Option D is wrong.
DIP is about dependency abstraction.'),

(418,'OOPS','Basic',
'Which principle allows classes to be open for extension but closed for modification?',
'Open Closed Principle',
'Single Responsibility Principle',
'Liskov Substitution Principle',
'Dependency Inversion Principle',
'A',
'Correct Answer: A.
OCP allows behavior extension without modifying existing code.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
SRP is unrelated.
Why Option C is wrong.
LSP is about substitutability.
Why Option D is wrong.
DIP is about dependency abstraction.'),

(419,'OOPS','Basic',
'Which principle encourages depending on abstractions, not concretions?',
'Dependency Inversion Principle',
'Single Responsibility Principle',
'Open Closed Principle',
'Liskov Substitution Principle',
'A',
'Correct Answer: A.
DIP promotes depending on abstract classes or interfaces for flexibility.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
SRP is unrelated.
Why Option C is wrong.
OCP focuses on extension.
Why Option D is wrong.
LSP ensures substitutability.'),

(420,'OOPS','Basic',
'Which principle recommends creating smaller, specific interfaces rather than large general ones?',
'Interface Segregation Principle',
'Single Responsibility Principle',
'Open Closed Principle',
'Liskov Substitution Principle',
'A',
'Correct Answer: A.
ISP enforces smaller, focused interfaces to prevent forcing classes to implement unused methods.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
SRP is about single responsibility.
Why Option C is wrong.
OCP is extension principle.
Why Option D is wrong.
LSP ensures subclass substitutability.'),

(421,'OOPS','Basic',
'Which design pattern triggers updates to dependent objects when state changes?',
'Observer',
'Factory',
'Singleton',
'Builder',
'A',
'Correct Answer: A.
Observer pattern notifies dependent objects automatically on state changes.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Factory creates objects.
Why Option C is wrong.
Singleton restricts instances.
Why Option D is wrong.
Builder constructs objects.'),

(422,'OOPS','Basic',
'Which pattern separates object creation from usage?',
'Factory',
'Prototype',
'Singleton',
'Decorator',
'A',
'Correct Answer: A.
Factory abstracts object creation from client code.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Prototype clones objects.
Why Option C is wrong.
Singleton restricts instances.
Why Option D is wrong.
Decorator adds responsibilities.'),

(423,'OOPS','Basic',
'Which pattern clones an object without creating a new instance from scratch?',
'Prototype',
'Factory',
'Singleton',
'Observer',
'A',
'Correct Answer: A.
Prototype creates objects by copying existing instances.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Factory creates from scratch.
Why Option C is wrong.
Singleton restricts instances.
Why Option D is wrong.
Observer handles notifications.'),

(424,'OOPS','Basic',
'Which pattern adds responsibilities dynamically to an object?',
'Decorator',
'Proxy',
'Facade',
'Strategy',
'A',
'Correct Answer: A.
Decorator attaches new behavior without modifying object structure.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Proxy controls access.
Why Option C is wrong.
Facade simplifies interface.
Why Option D is wrong.
Strategy changes algorithms dynamically.'),

(425,'OOPS','Basic',
'Which pattern provides a way to access elements of a collection sequentially without exposing underlying structure?',
'Iterator',
'Observer',
'Factory',
'Singleton',
'A',
'Correct Answer: A.
Iterator allows traversing elements without exposing internal representation.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Observer manages notifications.
Why Option C is wrong.
Factory creates objects.
Why Option D is wrong.
Singleton restricts instance.'),

(426,'OOPS','Basic',
'Which pattern ensures only one object controls access to a resource?',
'Singleton',
'Proxy',
'Builder',
'Observer',
'A',
'Correct Answer: A.
Singleton pattern ensures a single controlling instance.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Proxy manages access but multiple instances possible.
Why Option C is wrong.
Builder constructs objects.
Why Option D is wrong.
Observer handles events.'),

(427,'OOPS','Basic',
'Which OOPS concept allows defining a general class and deriving more specific classes from it?',
'Inheritance',
'Polymorphism',
'Encapsulation',
'Abstraction',
'A',
'Correct Answer: A.
Inheritance allows creating a hierarchy of classes to promote reuse and extension.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Polymorphism is behavior change.
Why Option C is wrong.
Encapsulation protects data.
Why Option D is wrong.
Abstraction hides details.'),

(428,'OOPS','Basic',
'Which OOPS concept allows a method to behave differently based on object type?',
'Polymorphism',
'Encapsulation',
'Abstraction',
'Inheritance',
'A',
'Correct Answer: A.
Polymorphism enables runtime or compile-time method behavior differences.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Encapsulation hides data.
Why Option C is wrong.
Abstraction hides implementation.
Why Option D is wrong.
Inheritance is code reuse.'),

(429,'OOPS','Basic',
'Which keyword is used to prevent class inheritance?',
'final',
'abstract',
'static',
'private',
'A',
'Correct Answer: A.
final keyword restricts a class from being extended.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Abstract is meant for subclassing.
Why Option C is wrong.
Static does not restrict inheritance.
Why Option D is wrong.
Private is access control only.'),

(430,'OOPS','Basic',
'Which keyword refers to parent class members?',
'super',
'this',
'extends',
'final',
'A',
'Correct Answer: A.
super allows access to parent class methods and variables.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
this refers to current instance.
Why Option C is wrong.
extends declares inheritance.
Why Option D is wrong.
final is for constants/method prevention.'),

(431,'OOPS','Basic',
'Which OOPS concept ensures that objects communicate with each other without knowing each other’s implementation?',
'Abstraction',
'Encapsulation',
'Polymorphism',
'Inheritance',
'A',
'Correct Answer: A.
Abstraction allows interaction via defined interfaces while hiding implementation.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Encapsulation hides data but not interface communication.
Why Option C is wrong.
Polymorphism is behavior change.
Why Option D is wrong.
Inheritance is code reuse.'),

(432,'OOPS','Basic',
'Which principle recommends small, focused interfaces rather than large, general-purpose ones?',
'Interface Segregation Principle',
'Single Responsibility Principle',
'Open Closed Principle',
'Liskov Substitution Principle',
'A',
'Correct Answer: A.
ISP prevents forcing classes to implement unused methods by using smaller interfaces.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
SRP is single responsibility.
Why Option C is wrong.
OCP is extension principle.
Why Option D is wrong.
LSP ensures substitutability.'),

(433,'OOPS','Basic',
'Which pattern defines a contract of methods without providing implementation?',
'Interface',
'Abstract class',
'Concrete class',
'Final class',
'A',
'Correct Answer: A.
Interface specifies method signatures without implementation for other classes to implement.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Abstract class may contain method implementation.
Why Option C is wrong.
Concrete class has full implementation.
Why Option D is wrong.
Final class cannot be extended.'),

(434,'OOPS','Basic',
'Which pattern separates object creation from business logic?',
'Factory',
'Builder',
'Singleton',
'Decorator',
'A',
'Correct Answer: A.
Factory pattern abstracts object creation to decouple client from concrete class instantiation.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Builder constructs stepwise.
Why Option C is wrong.
Singleton restricts instances.
Why Option D is wrong.
Decorator adds responsibilities.'),

(435,'OOPS','Basic',
'Which pattern allows creation of complex objects step by step?',
'Builder',
'Factory',
'Singleton',
'Prototype',
'A',
'Correct Answer: A.
Builder allows incremental construction of complex objects.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Factory creates objects in one shot.
Why Option C is wrong.
Singleton restricts instances.
Why Option D is wrong.
Prototype clones objects.'),

(436,'OOPS','Basic',
'Which principle ensures subclasses can replace parent class without breaking functionality?',
'Liskov Substitution Principle',
'Single Responsibility Principle',
'Open Closed Principle',
'Dependency Inversion Principle',
'A',
'Correct Answer: A.
LSP ensures derived class objects can replace base class objects safely.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
SRP is unrelated.
Why Option C is wrong.
OCP is about extension.
Why Option D is wrong.
DIP is about abstraction.'),

(437,'OOPS','Basic',
'Which pattern allows object to access another object through a surrogate?',
'Proxy',
'Decorator',
'Facade',
'Strategy',
'A',
'Correct Answer: A.
Proxy provides a placeholder to control access to another object.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Decorator adds responsibilities.
Why Option C is wrong.
Facade simplifies interface.
Why Option D is wrong.
Strategy selects algorithm dynamically.'),

(438,'OOPS','Basic',
'Which pattern allows notification of dependent objects when state changes?',
'Observer',
'Factory',
'Singleton',
'Builder',
'A',
'Correct Answer: A.
Observer automatically notifies dependents of changes in subject state.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Factory creates objects.
Why Option C is wrong.
Singleton restricts instance.
Why Option D is wrong.
Builder constructs objects.'),

(439,'OOPS','Basic',
'Which keyword is used to declare abstract class in Java?',
'abstract',
'final',
'static',
'interface',
'A',
'Correct Answer: A.
abstract keyword declares a class that cannot be instantiated directly.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
final prevents modification or inheritance.
Why Option C is wrong.
static does not declare abstract class.
Why Option D is wrong.
interface defines contract without implementation.'),

(440,'OOPS','Basic',
'Which OOPS concept allows defining a blueprint without implementation?',
'Abstraction',
'Encapsulation',
'Polymorphism',
'Inheritance',
'A',
'Correct Answer: A.
Abstraction allows defining what an object does, hiding how it does it.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Encapsulation hides data, not behavior blueprint.
Why Option C is wrong.
Polymorphism is behavior adaptation.
Why Option D is wrong.
Inheritance is code reuse.'),

(441,'OOPS','Basic',
'Which feature allows dynamic method selection at runtime?',
'Polymorphism',
'Encapsulation',
'Abstraction',
'Inheritance',
'A',
'Correct Answer: A.
Polymorphism allows method overriding and interface-based behavior selection.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Encapsulation hides data.
Why Option C is wrong.
Abstraction hides implementation.
Why Option D is wrong.
Inheritance is reuse.'),

(442,'OOPS','Basic',
'Which pattern provides default implementation while allowing override?',
'Template Method',
'Factory',
'Singleton',
'Builder',
'A',
'Correct Answer: A.
Template Method defines skeleton of algorithm and lets subclasses override steps.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Factory creates objects.
Why Option C is wrong.
Singleton restricts instance.
Why Option D is wrong.
Builder constructs objects.'),

(443,'OOPS','Basic',
'Which pattern ensures object creation and initialization in one step?',
'Builder',
'Factory',
'Prototype',
'Singleton',
'A',
'Correct Answer: A.
Builder separates construction and representation but ensures proper creation in steps.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Factory abstracts creation.
Why Option C is wrong.
Prototype clones objects.
Why Option D is wrong.
Singleton restricts instances.'),

(444,'OOPS','Basic',
'Which principle ensures each class has a single responsibility?',
'Single Responsibility Principle',
'Open Closed Principle',
'Liskov Substitution Principle',
'Interface Segregation Principle',
'A',
'Correct Answer: A.
SRP focuses a class on one responsibility to reduce complexity and improve maintainability.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
OCP is about extension.
Why Option C is wrong.
LSP is about substitutability.
Why Option D is wrong.
ISP is about interface design.'),

(445,'OOPS','Basic',
'Which pattern allows creation of objects based on existing instance?',
'Prototype',
'Factory',
'Singleton',
'Builder',
'A',
'Correct Answer: A.
Prototype clones existing objects to create new ones without using constructor directly.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Factory creates objects from scratch.
Why Option C is wrong.
Singleton restricts instance.
Why Option D is wrong.
Builder constructs stepwise.'),

(446,'OOPS','Basic',
'Which concept represents code reuse and hierarchical relationship?',
'Inheritance',
'Polymorphism',
'Encapsulation',
'Abstraction',
'A',
'Correct Answer: A.
Inheritance allows creating new classes from existing classes promoting reuse.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Polymorphism is behavior.
Why Option C is wrong.
Encapsulation hides data.
Why Option D is wrong.
Abstraction hides implementation.'),

(447,'OOPS','Basic',
'Which principle recommends depending on abstractions rather than concrete implementations?',
'Dependency Inversion Principle',
'Open Closed Principle',
'Single Responsibility Principle',
'Liskov Substitution Principle',
'A',
'Correct Answer: A.
DIP reduces coupling by relying on abstract interfaces.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
OCP is about extension.
Why Option C is wrong.
SRP is about responsibility.
Why Option D is wrong.
LSP ensures substitutability.'),

(448,'OOPS','Basic',
'Which keyword is used to declare a constant in Java?',
'final',
'static',
'abstract',
'const',
'A',
'Correct Answer: A.
final makes variable unchangeable once initialized.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
static only controls class-level scope.
Why Option C is wrong.
abstract cannot be instantiated.
Why Option D is wrong.
const is not valid in Java.'),

(449,'OOPS','Basic',
'Which concept allows creation of multiple forms of a function with same name?',
'Polymorphism',
'Encapsulation',
'Abstraction',
'Inheritance',
'A',
'Correct Answer: A.
Polymorphism allows method overloading (compile-time) and overriding (runtime).
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Encapsulation hides data.
Why Option C is wrong.
Abstraction hides implementation.
Why Option D is wrong.
Inheritance is for code reuse.'),

(450,'OOPS','Basic',
'Which pattern provides a single point of access to a subsystem?',
'Facade',
'Proxy',
'Decorator',
'Strategy',
'A',
'Correct Answer: A.
Facade provides unified interface to a complex subsystem.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Proxy controls access.
Why Option C is wrong.
Decorator adds responsibilities.
Why Option D is wrong.
Strategy selects algorithms dynamically.');


(451,'OOPS','Basic',
'Which keyword in Java allows a method to be overridden in a subclass?',
'abstract',
'final',
'static',
'public',
'D',
'Correct Answer: D.
public methods can be overridden in subclasses if not declared final.
Why Option A is wrong.
abstract methods must be implemented in subclasses but are not directly overridable without implementation.
Why Option B is wrong.
final methods cannot be overridden.
Why Option C is wrong.
static methods are hidden, not overridden.
Why Option D is wrong.
Option D is correct.'),

(452,'OOPS','Basic',
'Which OOPS concept allows objects to take many forms?',
'Encapsulation',
'Polymorphism',
'Abstraction',
'Inheritance',
'B',
'Correct Answer: B.
Polymorphism allows objects to behave differently based on context and type.
Why Option A is wrong.
Encapsulation protects data but does not change behavior.
Why Option B is wrong.
Option B is correct.
Why Option C is wrong.
Abstraction hides implementation but does not allow multiple forms.
Why Option D is wrong.
Inheritance enables reuse, not multiple forms.'),

(453,'OOPS','Basic',
'Which pattern ensures only one instance of a class exists?',
'Singleton',
'Factory',
'Prototype',
'Decorator',
'A',
'Correct Answer: A.
Singleton restricts instantiation and provides a global point of access.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Factory creates multiple objects.
Why Option C is wrong.
Prototype clones objects.
Why Option D is wrong.
Decorator adds behavior dynamically.'),

(454,'OOPS','Basic',
'Which pattern provides a simplified interface to a complex subsystem?',
'Facade',
'Proxy',
'Strategy',
'Observer',
'A',
'Correct Answer: A.
Facade hides complexity and provides a single interface to the subsystem.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Proxy controls access to an object.
Why Option C is wrong.
Strategy selects algorithms dynamically.
Why Option D is wrong.
Observer handles notifications.'),

(455,'OOPS','Basic',
'Which pattern allows selecting an algorithm at runtime?',
'Strategy',
'Factory',
'Singleton',
'Builder',
'A',
'Correct Answer: A.
Strategy pattern enables runtime selection of algorithms.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Factory creates objects, not algorithms.
Why Option C is wrong.
Singleton restricts instances.
Why Option D is wrong.
Builder constructs objects stepwise.'),

(456,'OOPS','Basic',
'Which concept binds data and methods together and hides internal state?',
'Encapsulation',
'Polymorphism',
'Abstraction',
'Inheritance',
'A',
'Correct Answer: A.
Encapsulation ensures controlled access to data via methods.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Polymorphism changes behavior but does not hide state.
Why Option C is wrong.
Abstraction hides implementation details.
Why Option D is wrong.
Inheritance is for code reuse.'),

(457,'OOPS','Basic',
'Which keyword in Java is used to inherit a class?',
'extends',
'super',
'this',
'final',
'A',
'Correct Answer: A.
extends keyword establishes inheritance between classes.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
super calls parent methods/constructors.
Why Option C is wrong.
this refers to current object.
Why Option D is wrong.
final restricts inheritance or modification.'),

(458,'OOPS','Basic',
'Which principle states a class should have only one reason to change?',
'Single Responsibility Principle',
'Open Closed Principle',
'Liskov Substitution Principle',
'Interface Segregation Principle',
'A',
'Correct Answer: A.
SRP focuses a class on one responsibility to reduce complexity.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
OCP is about extension without modification.
Why Option C is wrong.
LSP is about safe subclass substitution.
Why Option D is wrong.
ISP is about small, specific interfaces.'),

(459,'OOPS','Basic',
'Which principle ensures subclasses can replace base classes safely?',
'Liskov Substitution Principle',
'Single Responsibility Principle',
'Open Closed Principle',
'Dependency Inversion Principle',
'A',
'Correct Answer: A.
LSP ensures subclass objects can replace superclass objects without affecting correctness.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
SRP is unrelated to substitutability.
Why Option C is wrong.
OCP is about extension.
Why Option D is wrong.
DIP is about dependency on abstractions.'),

(460,'OOPS','Basic',
'Which principle recommends that classes should be open for extension but closed for modification?',
'Open Closed Principle',
'Single Responsibility Principle',
'Liskov Substitution Principle',
'Interface Segregation Principle',
'A',
'Correct Answer: A.
OCP allows adding new behavior without modifying existing code.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
SRP focuses on responsibility.
Why Option C is wrong.
LSP is about substitutability.
Why Option D is wrong.
ISP is about interface design.'),

(461,'OOPS','Basic',
'Which principle promotes depending on abstractions rather than concrete implementations?',
'Dependency Inversion Principle',
'Single Responsibility Principle',
'Open Closed Principle',
'Liskov Substitution Principle',
'A',
'Correct Answer: A.
DIP encourages high-level modules to depend on abstractions, reducing coupling.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
SRP is about responsibility.
Why Option C is wrong.
OCP is about extension.
Why Option D is wrong.
LSP is about substitutability.'),

(462,'OOPS','Basic',
'Which principle encourages creating smaller, specific interfaces instead of large, general ones?',
'Interface Segregation Principle',
'Single Responsibility Principle',
'Open Closed Principle',
'Liskov Substitution Principle',
'A',
'Correct Answer: A.
ISP prevents forcing classes to implement unused methods.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
SRP is about class responsibility.
Why Option C is wrong.
OCP is about extension.
Why Option D is wrong.
LSP is about substitutability.'),

(463,'OOPS','Basic',
'Which pattern notifies dependent objects automatically when state changes?',
'Observer',
'Factory',
'Singleton',
'Builder',
'A',
'Correct Answer: A.
Observer sends updates to subscribers when the subject’s state changes.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Factory creates objects.
Why Option C is wrong.
Singleton restricts instances.
Why Option D is wrong.
Builder constructs objects stepwise.'),

(464,'OOPS','Basic',
'Which pattern clones an object to create new instances without calling constructor?',
'Prototype',
'Factory',
'Singleton',
'Builder',
'A',
'Correct Answer: A.
Prototype allows cloning of existing objects to create new ones efficiently.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Factory creates objects using constructor.
Why Option C is wrong.
Singleton restricts instance.
Why Option D is wrong.
Builder constructs objects stepwise.'),

(465,'OOPS','Basic',
'Which pattern restricts object instantiation to a single instance?',
'Singleton',
'Factory',
'Prototype',
'Decorator',
'A',
'Correct Answer: A.
Singleton ensures only one instance exists and provides global access.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Factory allows multiple objects.
Why Option C is wrong.
Prototype clones objects.
Why Option D is wrong.
Decorator adds responsibilities dynamically.'),

(466,'OOPS','Basic',
'Which pattern allows adding responsibilities to objects dynamically?',
'Decorator',
'Proxy',
'Facade',
'Strategy',
'A',
'Correct Answer: A.
Decorator attaches behavior to objects at runtime without changing original code.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Proxy controls access.
Why Option C is wrong.
Facade simplifies interfaces.
Why Option D is wrong.
Strategy switches algorithms.'),

(467,'OOPS','Basic',
'Which pattern provides a placeholder to control access to another object?',
'Proxy',
'Facade',
'Decorator',
'Observer',
'A',
'Correct Answer: A.
Proxy controls access to another object and can add security or performance layers.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Facade simplifies interface, does not control access.
Why Option C is wrong.
Decorator adds behavior.
Why Option D is wrong.
Observer handles notifications.'),

(468,'OOPS','Basic',
'Which keyword prevents a method from being overridden?',
'final',
'abstract',
'static',
'private',
'A',
'Correct Answer: A.
final keyword prevents overriding of a method in subclasses.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
abstract methods must be implemented.
Why Option C is wrong.
static methods are hidden, not overridden.
Why Option D is wrong.
private methods are invisible to subclasses.'),

(469,'OOPS','Basic',
'Which feature allows redefining a parent class method in child class?',
'Overriding',
'Overloading',
'Polymorphism',
'Encapsulation',
'A',
'Correct Answer: A.
Overriding allows a subclass to provide specific implementation for a method.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Overloading is compile-time polymorphism.
Why Option C is wrong.
Polymorphism is behavior concept.
Why Option D is wrong.
Encapsulation hides data.'),

(470,'OOPS','Basic',
'Which feature allows multiple methods with same name but different parameters?',
'Overloading',
'Overriding',
'Polymorphism',
'Encapsulation',
'A',
'Correct Answer: A.
Overloading allows methods with same name but different signatures.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Overriding changes behavior.
Why Option C is wrong.
Polymorphism is behavior change concept.
Why Option D is wrong.
Encapsulation hides data.'),

(471,'OOPS','Basic',
'Which OOPS concept represents “is-a” relationship?',
'Inheritance',
'Aggregation',
'Composition',
'Association',
'A',
'Correct Answer: A.
Inheritance models an “is-a” relationship between classes.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Aggregation is “has-a”.
Why Option C is wrong.
Composition is strong “has-a”.
Why Option D is wrong.
Association is a general relationship.'),

(472,'OOPS','Basic',
'Which OOPS concept represents “has-a” relationship?',
'Aggregation',
'Composition',
'Inheritance',
'Polymorphism',
'A',
'Correct Answer: A.
Aggregation represents a weak “has-a” relationship between objects.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Composition is strong ownership.
Why Option C is wrong.
Inheritance is “is-a”.
Why Option D is wrong.
Polymorphism is about behavior.'),

(473,'OOPS','Basic',
'Which binding type decides method execution at runtime?',
'Dynamic binding',
'Static binding',
'Compile-time binding',
'Early binding',
'A',
'Correct Answer: A.
Dynamic binding resolves method calls at runtime based on object type.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Static binding resolves at compile time.
Why Option C is wrong.
Compile-time binding is static.
Why Option D is wrong.
Early binding is compile-time binding.'),

(474,'OOPS','Basic',
'Which design pattern constructs complex objects step by step?',
'Builder',
'Factory',
'Prototype',
'Singleton',
'A',
'Correct Answer: A.
Builder allows incremental construction of complex objects.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Factory creates object in single step.
Why Option C is wrong.
Prototype clones objects.
Why Option D is wrong.
Singleton restricts instances.'),

(475,'OOPS','Basic',
'Which concept hides implementation details and shows only functionality?',
'Abstraction',
'Encapsulation',
'Polymorphism',
'Inheritance',
'A',
'Correct Answer: A.
Abstraction exposes functionality while hiding implementation.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Encapsulation hides data, not necessarily implementation.
Why Option C is wrong.
Polymorphism is behavior change.
Why Option D is wrong.
Inheritance is reuse.'),

(476,'OOPS','Basic',
'Which OOPS feature protects object’s internal data from unauthorized access?',
'Encapsulation',
'Polymorphism',
'Abstraction',
'Inheritance',
'A',
'Correct Answer: A.
Encapsulation restricts access to object’s internal data using access modifiers.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Polymorphism is unrelated.
Why Option C is wrong.
Abstraction hides implementation.
Why Option D is wrong.
Inheritance enables reuse.'),

(477,'OOPS','Basic',
'Which principle allows extension without modifying existing code?',
'Open Closed Principle',
'Single Responsibility Principle',
'Liskov Substitution Principle',
'Interface Segregation Principle',
'A',
'Correct Answer: A.
OCP allows adding new functionality by extension.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
SRP is about responsibility.
Why Option C is wrong.
LSP is substitutability.
Why Option D is wrong.
ISP is interface design.'),

(478,'OOPS','Basic',
'Which pattern allows runtime selection of algorithms?',
'Strategy',
'Builder',
'Singleton',
'Proxy',
'A',
'Correct Answer: A.
Strategy pattern allows swapping algorithms at runtime without changing context code.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Builder constructs objects.
Why Option C is wrong.
Singleton restricts instance.
Why Option D is wrong.
Proxy controls access.'),

(479,'OOPS','Basic',
'Which pattern provides default behavior and allows steps to be overridden?',
'Template Method',
'Strategy',
'Facade',
'Decorator',
'A',
'Correct Answer: A.
Template Method defines skeleton and lets subclasses override specific steps.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Strategy changes algorithms dynamically.
Why Option C is wrong.
Facade simplifies interface.
Why Option D is wrong.
Decorator adds responsibilities dynamically.'),

(480,'OOPS','Basic',
'Which OOPS concept allows multiple objects to exist independently in a group?',
'Aggregation',
'Composition',
'Inheritance',
'Association',
'A',
'Correct Answer: A.
Aggregation allows weak ownership; objects can exist independently of the group.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Composition implies strong ownership.
Why Option C is wrong.
Inheritance is “is-a”.
Why Option D is wrong.
Association is general relationship.'),

(481,'OOPS','Basic',
'Which design pattern provides controlled access to an object?',
'Proxy',
'Facade',
'Decorator',
'Observer',
'A',
'Correct Answer: A.
Proxy acts as a surrogate controlling access to the real object.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Facade simplifies interfaces.
Why Option C is wrong.
Decorator adds behavior.
Why Option D is wrong.
Observer handles notifications.'),

(482,'OOPS','Basic',
'Which principle ensures each interface has specific purpose?',
'Interface Segregation Principle',
'Single Responsibility Principle',
'Open Closed Principle',
'Liskov Substitution Principle',
'A',
'Correct Answer: A.
ISP encourages focused interfaces to prevent forcing clients to implement unused methods.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
SRP is about class responsibility.
Why Option C is wrong.
OCP is about extension.
Why Option D is wrong.
LSP is substitutability.'),

(483,'OOPS','Basic',
'Which design pattern clones objects instead of creating new ones?',
'Prototype',
'Factory',
'Singleton',
'Builder',
'A',
'Correct Answer: A.
Prototype pattern creates new objects by copying existing ones.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Factory creates new objects.
Why Option C is wrong.
Singleton restricts instances.
Why Option D is wrong.
Builder constructs stepwise.'),

(484,'OOPS','Basic',
'Which pattern simplifies subsystem interfaces for clients?',
'Facade',
'Proxy',
'Strategy',
'Observer',
'A',
'Correct Answer: A.
Facade provides a simplified unified interface to a complex subsystem.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Proxy controls access.
Why Option C is wrong.
Strategy switches algorithms dynamically.
Why Option D is wrong.
Observer notifies objects.'),

(485,'OOPS','Basic',
'Which concept allows code reuse and hierarchical relationships?',
'Inheritance',
'Polymorphism',
'Encapsulation',
'Abstraction',
'A',
'Correct Answer: A.
Inheritance allows deriving new classes from existing ones for reuse.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Polymorphism is about behavior.
Why Option C is wrong.
Encapsulation hides data.
Why Option D is wrong.
Abstraction hides implementation.'),

(486,'OOPS','Basic',
'Which keyword is used in Java to refer to immediate parent class?',
'super',
'this',
'extends',
'final',
'A',
'Correct Answer: A.
super is used to access parent class members and constructors.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
this refers to current instance.
Why Option C is wrong.
extends declares inheritance.
Why Option D is wrong.
final prevents modification.'),

(487,'OOPS','Basic',
'Which pattern notifies dependent objects when state changes?',
'Observer',
'Factory',
'Singleton',
'Builder',
'A',
'Correct Answer: A.
Observer triggers automatic updates to dependents when subject changes.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Factory creates objects.
Why Option C is wrong.
Singleton restricts instance.
Why Option D is wrong.
Builder constructs objects.'),

(488,'OOPS','Basic',
'Which OOPS feature allows controlled access to class members?',
'Encapsulation',
'Polymorphism',
'Abstraction',
'Inheritance',
'A',
'Correct Answer: A.
Encapsulation uses access modifiers to protect internal data.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Polymorphism changes behavior.
Why Option C is wrong.
Abstraction hides implementation.
Why Option D is wrong.
Inheritance is reuse.'),

(489,'OOPS','Basic',
'Which pattern restricts a class to a single instance?',
'Singleton',
'Factory',
'Prototype',
'Builder',
'A',
'Correct Answer: A.
Singleton ensures only one object exists and provides global access.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Factory creates multiple objects.
Why Option C is wrong.
Prototype clones objects.
Why Option D is wrong.
Builder constructs stepwise.'),

(490,'OOPS','Basic',
'Which concept allows objects to communicate through well-defined interfaces?',
'Abstraction',
'Encapsulation',
'Polymorphism',
'Inheritance',
'A',
'Correct Answer: A.
Abstraction provides interface while hiding implementation.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Encapsulation hides data.
Why Option C is wrong.
Polymorphism is behavior change.
Why Option D is wrong.
Inheritance is reuse.'),

(491,'OOPS','Basic',
'Which principle focuses on dividing a class into smaller responsibilities?',
'Single Responsibility Principle',
'Open Closed Principle',
'Liskov Substitution Principle',
'Interface Segregation Principle',
'A',
'Correct Answer: A.
SRP ensures a class has only one reason to change, improving maintainability.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
OCP is about extension.
Why Option C is wrong.
LSP is about substitutability.
Why Option D is wrong.
ISP is about interface segregation.'),

(492,'OOPS','Basic',
'Which pattern hides complexity and provides a simple interface?',
'Facade',
'Proxy',
'Strategy',
'Observer',
'A',
'Correct Answer: A.
Facade simplifies interactions with complex subsystems.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Proxy controls access.
Why Option C is wrong.
Strategy selects algorithms.
Why Option D is wrong.
Observer handles notifications.'),

(493,'OOPS','Basic',
'Which concept allows multiple forms of a method or object?',
'Polymorphism',
'Encapsulation',
'Abstraction',
'Inheritance',
'A',
'Correct Answer: A.
Polymorphism allows objects or methods to take multiple forms.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Encapsulation hides data.
Why Option C is wrong.
Abstraction hides implementation.
Why Option D is wrong.
Inheritance is code reuse.'),

(494,'OOPS','Basic',
'Which pattern constructs objects step by step?',
'Builder',
'Factory',
'Prototype',
'Singleton',
'A',
'Correct Answer: A.
Builder allows incremental construction of complex objects.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Factory constructs in one step.
Why Option C is wrong.
Prototype clones objects.
Why Option D is wrong.
Singleton restricts instance.'),

(495,'OOPS','Basic',
'Which keyword in Java defines a constant?',
'final',
'static',
'const',
'abstract',
'A',
'Correct Answer: A.
final ensures the value cannot change after initialization.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
static defines class-level variable but not constant.
Why Option C is wrong.
const is invalid in Java.
Why Option D is wrong.
abstract is for abstract classes/methods.'),

(496,'OOPS','Basic',
'Which concept allows hiding internal details while showing functionality?',
'Abstraction',
'Encapsulation',
'Polymorphism',
'Inheritance',
'A',
'Correct Answer: A.
Abstraction hides internal details and exposes interface for use.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Encapsulation hides data, not behavior.
Why Option C is wrong.
Polymorphism changes behavior.
Why Option D is wrong.
Inheritance is reuse.'),

(497,'OOPS','Basic',
'Which feature allows method overloading in Java?',
'Polymorphism',
'Encapsulation',
'Abstraction',
'Inheritance',
'A',
'Correct Answer: A.
Compile-time polymorphism allows same method name with different parameters.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Encapsulation hides data.
Why Option C is wrong.
Abstraction hides implementation.
Why Option D is wrong.
Inheritance is reuse.'),

(498,'OOPS','Basic',
'Which keyword is used to prevent inheritance of a class?',
'final',
'abstract',
'static',
'public',
'A',
'Correct Answer: A.
final class cannot be extended.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
abstract allows extension.
Why Option C is wrong.
static does not restrict inheritance.
Why Option D is wrong.
public only sets visibility.'),

(499,'OOPS','Basic',
'Which OOPS concept allows code reuse across multiple classes?',
'Inheritance',
'Polymorphism',
'Encapsulation',
'Abstraction',
'A',
'Correct Answer: A.
Inheritance allows creating new classes from existing ones promoting reuse.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Polymorphism changes behavior.
Why Option C is wrong.
Encapsulation hides data.
Why Option D is wrong.
Abstraction hides implementation.'),

(500,'OOPS','Basic',
'Which pattern allows dynamically adding responsibilities to objects?',
'Decorator',
'Proxy',
'Facade',
'Observer',
'A',
'Correct Answer: A.
Decorator attaches additional behavior to objects without modifying existing code.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Proxy controls access.
Why Option C is wrong.
Facade simplifies interface.
Why Option D is wrong.
Observer handles notifications.');

(501,'OOPS','Basic',
'Which keyword in Java is used to declare a class that cannot be subclassed?',
'final',
'abstract',
'static',
'public',
'A',
'Correct Answer: A.
The final keyword prevents a class from being subclassed.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
abstract classes are meant to be subclassed.
Why Option C is wrong.
static cannot prevent inheritance.
Why Option D is wrong.
public only controls visibility.'),

(502,'OOPS','Basic',
'Which OOPS concept allows objects to have multiple forms?',
'Polymorphism',
'Encapsulation',
'Abstraction',
'Inheritance',
'A',
'Correct Answer: A.
Polymorphism allows objects or methods to take multiple forms depending on context.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Encapsulation protects data but does not change behavior.
Why Option C is wrong.
Abstraction hides implementation.
Why Option D is wrong.
Inheritance allows code reuse, not multiple forms.'),

(503,'OOPS','Basic',
'Which design pattern creates objects without specifying exact class?',
'Factory',
'Singleton',
'Builder',
'Decorator',
'A',
'Correct Answer: A.
Factory pattern abstracts object creation so client code does not depend on concrete classes.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Singleton restricts instance, not creation abstraction.
Why Option C is wrong.
Builder constructs complex objects stepwise.
Why Option D is wrong.
Decorator adds behavior to objects.'),

(504,'OOPS','Basic',
'Which principle states a class should have only one reason to change?',
'Single Responsibility Principle',
'Open Closed Principle',
'Liskov Substitution Principle',
'Interface Segregation Principle',
'A',
'Correct Answer: A.
SRP ensures each class focuses on a single responsibility, improving maintainability.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
OCP is about extension without modification.
Why Option C is wrong.
LSP is about safe substitution.
Why Option D is wrong.
ISP is about splitting interfaces.'),

(505,'OOPS','Basic',
'Which OOPS principle allows replacing a base class object with a derived class object?',
'Liskov Substitution Principle',
'Single Responsibility Principle',
'Open Closed Principle',
'Dependency Inversion Principle',
'A',
'Correct Answer: A.
LSP ensures derived classes can replace base classes safely without errors.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
SRP is about class responsibility.
Why Option C is wrong.
OCP focuses on extension.
Why Option D is wrong.
DIP is about abstraction dependency.'),

(506,'OOPS','Basic',
'Which principle ensures classes are open for extension but closed for modification?',
'Open Closed Principle',
'Single Responsibility Principle',
'Liskov Substitution Principle',
'Interface Segregation Principle',
'A',
'Correct Answer: A.
OCP allows adding new features without altering existing code.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
SRP focuses on responsibility.
Why Option C is wrong.
LSP ensures substitutability.
Why Option D is wrong.
ISP is about interface design.'),

(507,'OOPS','Basic',
'Which principle promotes depending on abstractions rather than concrete classes?',
'Dependency Inversion Principle',
'Single Responsibility Principle',
'Open Closed Principle',
'Liskov Substitution Principle',
'A',
'Correct Answer: A.
DIP reduces coupling by making high-level modules depend on abstractions.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
SRP is about single responsibility.
Why Option C is wrong.
OCP is about extension.
Why Option D is wrong.
LSP ensures substitutability.'),

(508,'OOPS','Basic',
'Which principle recommends creating smaller, specific interfaces?',
'Interface Segregation Principle',
'Single Responsibility Principle',
'Open Closed Principle',
'Liskov Substitution Principle',
'A',
'Correct Answer: A.
ISP prevents forcing classes to implement unused methods, improving modularity.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
SRP is about class focus.
Why Option C is wrong.
OCP is about extension.
Why Option D is wrong.
LSP ensures correct substitution.'),

(509,'OOPS','Basic',
'Which design pattern notifies dependent objects when a subject changes state?',
'Observer',
'Factory',
'Singleton',
'Builder',
'A',
'Correct Answer: A.
Observer updates subscribers automatically when the subject changes.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Factory creates objects.
Why Option C is wrong.
Singleton restricts instances.
Why Option D is wrong.
Builder constructs objects stepwise.'),

(510,'OOPS','Basic',
'Which pattern allows creating new objects by copying existing objects?',
'Prototype',
'Factory',
'Singleton',
'Builder',
'A',
'Correct Answer: A.
Prototype creates objects by cloning, avoiding constructor calls.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Factory creates objects normally.
Why Option C is wrong.
Singleton restricts instance.
Why Option D is wrong.
Builder constructs objects incrementally.'),

(511,'OOPS','Basic',
'Which pattern restricts a class to a single instance?',
'Singleton',
'Factory',
'Prototype',
'Builder',
'A',
'Correct Answer: A.
Singleton ensures only one instance exists and provides global access.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Factory creates multiple objects.
Why Option C is wrong.
Prototype clones objects.
Why Option D is wrong.
Builder constructs stepwise.'),

(512,'OOPS','Basic',
'Which pattern allows adding responsibilities to objects dynamically?',
'Decorator',
'Proxy',
'Facade',
'Strategy',
'A',
'Correct Answer: A.
Decorator adds new behavior to objects at runtime without modifying their code.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Proxy controls access.
Why Option C is wrong.
Facade simplifies interface.
Why Option D is wrong.
Strategy switches algorithms dynamically.'),

(513,'OOPS','Basic',
'Which pattern provides a surrogate or placeholder to control access to an object?',
'Proxy',
'Facade',
'Decorator',
'Observer',
'A',
'Correct Answer: A.
Proxy controls access to the real object, adding security or functionality layers.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Facade simplifies interface but does not control access.
Why Option C is wrong.
Decorator adds behavior.
Why Option D is wrong.
Observer handles notifications.'),

(514,'OOPS','Basic',
'Which keyword prevents a method from being overridden in Java?',
'final',
'abstract',
'static',
'private',
'A',
'Correct Answer: A.
final prevents a method from being overridden by subclasses.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
abstract must be implemented in subclasses.
Why Option C is wrong.
static methods are hidden, not overridden.
Why Option D is wrong.
private methods are invisible to subclasses.'),

(515,'OOPS','Basic',
'Which feature allows redefining a method from parent class in a child class?',
'Overriding',
'Overloading',
'Polymorphism',
'Encapsulation',
'A',
'Correct Answer: A.
Overriding provides a specific implementation in the subclass for an inherited method.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Overloading is compile-time method variation.
Why Option C is wrong.
Polymorphism is a concept of behavior flexibility.
Why Option D is wrong.
Encapsulation hides data.'),

(516,'OOPS','Basic',
'Which feature allows multiple methods with same name but different parameters?',
'Overloading',
'Overriding',
'Polymorphism',
'Encapsulation',
'A',
'Correct Answer: A.
Overloading allows methods with same name but different signatures.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Overriding changes behavior at runtime.
Why Option C is wrong.
Polymorphism is a concept.
Why Option D is wrong.
Encapsulation hides data.'),

(517,'OOPS','Basic',
'Which OOPS concept represents an “is-a” relationship?',
'Inheritance',
'Aggregation',
'Composition',
'Association',
'A',
'Correct Answer: A.
Inheritance models “is-a” relationship between classes.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Aggregation is “has-a” relationship.
Why Option C is wrong.
Composition is strong “has-a”.
Why Option D is wrong.
Association is general relationship.'),

(518,'OOPS','Basic',
'Which OOPS concept represents a weak “has-a” relationship?',
'Aggregation',
'Composition',
'Inheritance',
'Polymorphism',
'A',
'Correct Answer: A.
Aggregation allows objects to be related without strong ownership.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Composition is strong ownership.
Why Option C is wrong.
Inheritance is “is-a”.
Why Option D is wrong.
Polymorphism changes behavior.'),

(519,'OOPS','Basic',
'Which binding type decides method execution at runtime?',
'Dynamic binding',
'Static binding',
'Compile-time binding',
'Early binding',
'A',
'Correct Answer: A.
Dynamic binding resolves method calls during execution based on object type.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Static binding resolves at compile time.
Why Option C is wrong.
Compile-time binding is static.
Why Option D is wrong.
Early binding is compile-time.'),

(520,'OOPS','Basic',
'Which pattern builds complex objects step by step?',
'Builder',
'Factory',
'Prototype',
'Singleton',
'A',
'Correct Answer: A.
Builder allows incremental construction of complex objects.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Factory creates objects in single step.
Why Option C is wrong.
Prototype clones objects.
Why Option D is wrong.
Singleton restricts instances.'),

(521,'OOPS','Basic',
'Which concept shows only essential details and hides implementation?',
'Abstraction',
'Encapsulation',
'Polymorphism',
'Inheritance',
'A',
'Correct Answer: A.
Abstraction provides interface while hiding internal details.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Encapsulation hides data.
Why Option C is wrong.
Polymorphism changes behavior.
Why Option D is wrong.
Inheritance is reuse.''),

(522,'OOPS','Basic',
'Which feature protects an object’s internal data from unauthorized access?',
'Encapsulation',
'Polymorphism',
'Abstraction',
'Inheritance',
'A',
'Correct Answer: A.
Encapsulation controls access to internal data using access modifiers.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Polymorphism is unrelated.
Why Option C is wrong.
Abstraction hides implementation.
Why Option D is wrong.
Inheritance enables reuse.'),

(523,'OOPS','Basic',
'Which principle allows extension without modifying existing code?',
'Open Closed Principle',
'Single Responsibility Principle',
'Liskov Substitution Principle',
'Interface Segregation Principle',
'A',
'Correct Answer: A.
OCP enables adding new functionality without altering existing code.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
SRP is about responsibility.
Why Option C is wrong.
LSP ensures safe substitution.
Why Option D is wrong.
ISP is interface segregation.'),

(524,'OOPS','Basic',
'Which pattern allows swapping algorithms at runtime?',
'Strategy',
'Builder',
'Singleton',
'Proxy',
'A',
'Correct Answer: A.
Strategy allows dynamic selection of algorithm without changing context.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Builder constructs objects stepwise.
Why Option C is wrong.
Singleton restricts instance.
Why Option D is wrong.
Proxy controls access.'),

(525,'OOPS','Basic',
'Which pattern defines a template and lets subclasses override steps?',
'Template Method',
'Strategy',
'Facade',
'Decorator',
'A',
'Correct Answer: A.
Template Method defines skeleton of algorithm; subclasses implement specifics.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Strategy changes algorithm dynamically.
Why Option C is wrong.
Facade simplifies interface.
Why Option D is wrong.
Decorator adds behavior.'),

(526,'OOPS','Basic',
'Which concept allows objects to exist independently but grouped?',
'Aggregation',
'Composition',
'Inheritance',
'Association',
'A',
'Correct Answer: A.
Aggregation represents weak ownership; objects can exist independently.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Composition is strong ownership.
Why Option C is wrong.
Inheritance is “is-a”.
Why Option D is wrong.
Association is general link.'),

(527,'OOPS','Basic',
'Which pattern provides controlled access to another object?',
'Proxy',
'Facade',
'Decorator',
'Observer',
'A',
'Correct Answer: A.
Proxy acts as surrogate controlling access and adding features.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Facade simplifies interface.
Why Option C is wrong.
Decorator adds behavior.
Why Option D is wrong.
Observer notifies dependents.'),

(528,'OOPS','Basic',
'Which principle ensures focused interfaces for clients?',
'Interface Segregation Principle',
'Single Responsibility Principle',
'Open Closed Principle',
'Liskov Substitution Principle',
'A',
'Correct Answer: A.
ISP prevents forcing classes to implement unused methods.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
SRP is about class responsibility.
Why Option C is wrong.
OCP is about extension.
Why Option D is wrong.
LSP ensures substitutability.'),

(529,'OOPS','Basic',
'Which pattern clones objects to create new instances?',
'Prototype',
'Factory',
'Singleton',
'Builder',
'A',
'Correct Answer: A.
Prototype copies existing objects to generate new instances efficiently.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Factory creates new objects normally.
Why Option C is wrong.
Singleton restricts instances.
Why Option D is wrong.
Builder constructs stepwise.'),

(530,'OOPS','Basic',
'Which pattern simplifies complex subsystems for clients?',
'Facade',
'Proxy',
'Strategy',
'Observer',
'A',
'Correct Answer: A.
Facade provides a unified simple interface to complex subsystem.
Why Option A is wrong.
Option A is correct.
Why Option B is wrong.
Proxy controls access.
Why Option C is wrong.
Strategy switches algorithms.
Why Option D is wrong.
Observer handles notifications.');
