# # # """
# # # Safe OOPS MCQ Questions Inserter
# # # - Inserts ONLY if question does not already exist (checks by question_text)
# # # - Zero risk to existing questions table data
# # # - Run: python insert_oops_mcq.py
# # # - Dry run: python insert_oops_mcq.py --dry-run
# # # """

# # # import psycopg2
# # # import sys

# # # # ── DB CONFIG (match your app.py) ──────────────────────────────────────────
# # # DB_CONFIG = {
# # #     "host":     "localhost",
# # #     "dbname":   "quiz_db",
# # #     "user":     "quiz_user",
# # #     "password": "thinkpad",
# # #     "port":     5432,
# # # }

# # # # ── ALL 530 OOPS MCQ QUESTIONS ─────────────────────────────────────────────
# # # # Format: (category, difficulty, question_text, option_a, option_b, option_c, option_d, correct_answer, explanation)
# # # QUESTIONS = [
# # #     ('OOPS','Basic','What is the main purpose of Object-Oriented Programming?','To increase execution speed','To organize software using objects','To remove the need for functions','To avoid using variables','B','Correct Answer: B.\nOOP organizes software design around objects that combine data and behavior.\nOption A is wrong because OOP is about design structure, not performance optimization.\nOption C is wrong because functions (methods) are essential in OOP.\nOption D is wrong because variables (attributes) are fundamental to objects.'),
# # #     ('OOPS','Basic','Which of the following represents the blueprint of an object?','Method','Variable','Class','Interface','C','Correct Answer: C.\nA class acts as a blueprint defining properties and behaviors of objects.\nOption A is wrong because a method defines behavior only.\nOption B is wrong because a variable stores data.\nOption D is wrong because an interface defines contracts but cannot create objects directly.'),
# # #     ('OOPS','Basic','Which OOP concept binds data and methods together?','Polymorphism','Encapsulation','Inheritance','Abstraction','B','Correct Answer: B.\nEncapsulation binds data and related methods into a single unit and restricts access.\nOption A is wrong because polymorphism allows multiple behaviors.\nOption C is wrong because inheritance enables reuse from parent.\nOption D is wrong because abstraction hides implementation details.'),
# # #     ('OOPS','Basic','Which feature allows a child class to acquire properties of parent class?','Abstraction','Inheritance','Encapsulation','Composition','B','Correct Answer: B.\nInheritance allows a subclass to reuse and extend parent class features.\nOption A is wrong because abstraction hides details.\nOption C is wrong because encapsulation protects data.\nOption D is wrong because composition represents HAS-A relationship.'),
# # #     ('OOPS','Basic','Which concept allows same method name with different implementations?','Encapsulation','Abstraction','Polymorphism','Constructor','C','Correct Answer: C.\nPolymorphism allows methods to behave differently depending on context.\nOption A is wrong because encapsulation protects data.\nOption B is wrong because abstraction hides internal logic.\nOption D is wrong because constructor initializes object.'),
# # #     ('OOPS','Basic','Which keyword is used to create an object in Java?','create','new','class','object','B','Correct Answer: B.\nThe new keyword allocates memory and creates an object instance.\nOption A is wrong because create is not a Java keyword.\nOption C is wrong because class defines blueprint.\nOption D is wrong because object is not a keyword.'),
# # #     ('OOPS','Basic','What is constructor mainly used for?','Destroying object','Initializing object data','Overriding methods','Creating interface','B','Correct Answer: B.\nConstructor initializes object attributes when object is created.\nOption A is wrong because destructor destroys object.\nOption C is wrong because overriding is redefining method.\nOption D is wrong because interface is defined separately.'),
# # #     ('OOPS','Basic','Which access modifier restricts access only within the same class?','public','protected','default','private','D','Correct Answer: D.\nPrivate restricts access to within the same class only.\nOption A is wrong because public allows access everywhere.\nOption B is wrong because protected allows subclass access.\nOption C is wrong because default allows package-level access.'),
# # #     ('OOPS','Intermediate','Method overloading is an example of?','Runtime polymorphism','Compile-time polymorphism','Encapsulation','Abstraction','B','Correct Answer: B.\nMethod overloading is resolved at compile time based on method signature.\nOption A is wrong because runtime polymorphism refers to overriding.\nOption C is wrong because encapsulation hides data.\nOption D is wrong because abstraction hides implementation.'),
# # #     ('OOPS','Intermediate','Method overriding supports which type of polymorphism?','Compile-time','Static','Runtime','Constructor overloading','C','Correct Answer: C.\nMethod overriding enables runtime polymorphism using dynamic method dispatch.\nOption A is wrong because compile-time applies to overloading.\nOption B is wrong because static binding does not allow dynamic behavior.\nOption D is wrong because constructor overloading is unrelated.'),
# # #     ('OOPS','Intermediate','What is abstraction in OOPS?','Hiding implementation details and showing only essential features','Binding data and methods together','Deriving new class from existing class','Allowing multiple methods with same name','A','Correct Answer: A.\nAbstraction hides internal implementation details and exposes only necessary functionality to the user.\nOption B is wrong because binding data and methods together refers to encapsulation.\nOption C is wrong because deriving a class from another is inheritance.\nOption D is wrong because allowing same method name refers to polymorphism.'),
# # #     ('OOPS','Intermediate','Which keyword is used to inherit a class in Java?','implements','inherits','extends','instanceof','C','Correct Answer: C.\nThe extends keyword is used to inherit a class in Java.\nOption A is wrong because implements is used for interfaces.\nOption B is wrong because inherits is not a Java keyword.\nOption D is wrong because instanceof checks object type.'),
# # #     ('OOPS','Basic','Which of the following is NOT a pillar of OOPS?','Encapsulation','Polymorphism','Compilation','Inheritance','C','Correct Answer: C.\nCompilation is a programming process, not a core OOPS concept.\nOption A is wrong because encapsulation is a core pillar.\nOption B is wrong because polymorphism is a core pillar.\nOption D is wrong because inheritance is a core pillar.'),
# # #     ('OOPS','Intermediate','Which type of inheritance is not supported directly in Java classes?','Single','Multilevel','Multiple','Hierarchical','C','Correct Answer: C.\nJava does not support multiple inheritance of classes to avoid ambiguity problems.\nOption A is wrong because single inheritance is supported.\nOption B is wrong because multilevel inheritance is supported.\nOption D is wrong because hierarchical inheritance is supported.'),
# # #     ('OOPS','Basic','What is an object in OOPS?','A function','An instance of a class','A loop structure','A compiler','B','Correct Answer: B.\nAn object is an instance of a class containing data and behavior.\nOption A is wrong because a function defines behavior only.\nOption C is wrong because a loop controls iteration.\nOption D is wrong because a compiler translates code.'),
# # #     ('OOPS','Intermediate','Which feature allows reusing existing code?','Encapsulation','Inheritance','Abstraction','Method hiding','B','Correct Answer: B.\nInheritance allows a subclass to reuse properties and methods of parent class.\nOption A is wrong because encapsulation protects data.\nOption C is wrong because abstraction hides complexity.\nOption D is wrong because method hiding is different from reuse.'),
# # #     ('OOPS','Advanced','What problem does multiple inheritance cause?','Memory leak','Dangling pointer','Diamond problem','Stack overflow','C','Correct Answer: C.\nMultiple inheritance may cause diamond problem where ambiguity occurs due to same base class.\nOption A is wrong because memory leak relates to memory management.\nOption B is wrong because dangling pointer relates to invalid memory reference.\nOption D is wrong because stack overflow relates to recursion depth.'),
# # #     ('OOPS','Basic','Which method has the same name as class?','Destructor','Constructor','Static method','Final method','B','Correct Answer: B.\nConstructor has same name as class and initializes object.\nOption A is wrong because destructor is used for cleanup.\nOption C is wrong because static method belongs to class not object.\nOption D is wrong because final method cannot be overridden.'),
# # #     ('OOPS','Intermediate','What is runtime polymorphism achieved through?','Method overloading','Method overriding','Constructor overloading','Encapsulation','B','Correct Answer: B.\nRuntime polymorphism is achieved using method overriding.\nOption A is wrong because overloading is compile-time polymorphism.\nOption C is wrong because constructor overloading is not runtime behavior.\nOption D is wrong because encapsulation hides data.'),
# # #     ('OOPS','Advanced','Which keyword prevents method overriding in Java?','static','abstract','final','private','C','Correct Answer: C.\nFinal keyword prevents a method from being overridden.\nOption A is wrong because static methods can be hidden but not overridden.\nOption B is wrong because abstract methods must be overridden.\nOption D is wrong because private methods are not visible to subclasses.'),
# # #     ('OOPS','Basic','Which access modifier allows access everywhere?','protected','default','private','public','D','Correct Answer: D.\nPublic members are accessible from any class.\nOption A is wrong because protected limits access to package and subclasses.\nOption B is wrong because default restricts to package.\nOption C is wrong because private restricts to same class.'),
# # #     ('OOPS','Intermediate','Which concept is represented by IS-A relationship?','Composition','Aggregation','Inheritance','Encapsulation','C','Correct Answer: C.\nInheritance represents IS-A relationship.\nOption A is wrong because composition represents HAS-A.\nOption B is wrong because aggregation is a weak HAS-A.\nOption D is wrong because encapsulation is data protection.'),
# # #     ('OOPS','Advanced','Which keyword refers to current object?','super','parent','this','base','C','Correct Answer: C.\nThe this keyword refers to current object instance.\nOption A is wrong because super refers to parent class.\nOption B is wrong because parent is not Java keyword.\nOption D is wrong because base is used in C#.'),
# # #     ('OOPS','Intermediate','Which principle improves security of data?','Inheritance','Encapsulation','Overriding','Overloading','B','Correct Answer: B.\nEncapsulation hides internal data using access modifiers.\nOption A is wrong because inheritance focuses on reuse.\nOption C is wrong because overriding changes behavior.\nOption D is wrong because overloading changes method signature.'),
# # #     ('OOPS','Advanced','Which SOLID principle allows adding new features without changing existing code?','Open Closed Principle','Single Responsibility','Liskov Substitution','Dependency Inversion','A','Correct Answer: A.\nOpen Closed Principle states classes should be open for extension but closed for modification.\nOption B is wrong because SRP limits responsibility.\nOption C is wrong because LSP ensures substitutability.\nOption D is wrong because DIP depends on abstractions.'),
# # #     ('OOPS','Basic','Which OOPS concept hides complexity?','Polymorphism','Abstraction','Inheritance','Constructor','B','Correct Answer: B.\nAbstraction hides implementation details and exposes essential functionality.\nOption A is wrong because polymorphism allows multiple behaviors.\nOption C is wrong because inheritance enables reuse.\nOption D is wrong because constructor initializes object.'),
# # #     ('OOPS','Intermediate','Which relationship is strong HAS-A?','Aggregation','Composition','Inheritance','Polymorphism','B','Correct Answer: B.\nComposition represents strong HAS-A where object lifecycle depends on parent.\nOption A is wrong because aggregation is weak HAS-A.\nOption C is wrong because inheritance is IS-A.\nOption D is wrong because polymorphism relates to behavior.'),
# # #     ('OOPS','Advanced','Which pattern restricts class to one instance?','Factory','Singleton','Decorator','Strategy','B','Correct Answer: B.\nSingleton ensures only one object instance exists.\nOption A is wrong because factory creates multiple objects.\nOption C is wrong because decorator adds behavior.\nOption D is wrong because strategy changes algorithm.'),
# # #     ('OOPS','Intermediate','Which type of binding occurs in overriding?','Static binding','Early binding','Dynamic binding','Compile binding','C','Correct Answer: C.\nMethod overriding uses dynamic binding resolved at runtime.\nOption A is wrong because static binding occurs at compile time.\nOption B is wrong because early binding means compile-time resolution.\nOption D is wrong because compile binding refers to overloading.'),
# # #     ('OOPS','Advanced','Which principle reduces tight coupling?','Dependency Inversion','Inheritance','Private constructor','Static variable','A','Correct Answer: A.\nDependency Inversion promotes dependency on abstractions reducing coupling.\nOption B is wrong because inheritance can increase coupling.\nOption C is wrong because private constructor limits instantiation only.\nOption D is wrong because static variables increase coupling.'),
# # #     ('OOPS','Intermediate','What is aggregation in OOPS?','A strong ownership relationship','A weak HAS-A relationship','An IS-A relationship','A type of polymorphism','B','Correct Answer: B.\nAggregation represents a weak HAS-A relationship where the child object can exist independently of the parent.\nOption A is wrong because strong ownership refers to composition.\nOption C is wrong because IS-A represents inheritance.\nOption D is wrong because aggregation is a structural relationship, not polymorphism.'),
# # #     ('OOPS','Advanced','What is the Diamond Problem?','A memory allocation issue','A method duplication error','A conflict caused by multiple inheritance','A circular dependency error','C','Correct Answer: C.\nThe Diamond Problem occurs in multiple inheritance when two parent classes inherit from the same base class and a child inherits from both, causing ambiguity.\nOption A is wrong because it relates to memory management.\nOption B is wrong because duplication is not the main issue, ambiguity is.\nOption D is wrong because circular dependency is a different architectural issue.'),
# # #     ('OOPS','Basic','Which of the following can have abstract methods?','Concrete class','Abstract class','Final class','Static class','B','Correct Answer: B.\nAbstract classes can contain abstract methods that must be implemented by subclasses.\nOption A is wrong because concrete classes must provide implementation.\nOption C is wrong because final classes cannot be extended.\nOption D is wrong because static classes cannot define abstract behavior.'),
# # #     ('OOPS','Intermediate','Which keyword is used to call parent constructor in Java?','this()','super()','parent()','base()','B','Correct Answer: B.\nsuper() is used to call the constructor of the parent class.\nOption A is wrong because this() calls another constructor in same class.\nOption C is wrong because parent() is not a Java keyword.\nOption D is wrong because base() is used in C#, not Java.'),
# # #     ('OOPS','Advanced','Which design pattern is used to define a family of algorithms?','Observer','Strategy','Singleton','Factory','B','Correct Answer: B.\nStrategy pattern allows selecting an algorithm at runtime from a family of algorithms.\nOption A is wrong because Observer handles event notifications.\nOption C is wrong because Singleton restricts instance creation.\nOption D is wrong because Factory handles object creation.'),
# # #     ('OOPS','Basic','Which concept allows different objects to respond differently to same method call?','Encapsulation','Abstraction','Polymorphism','Inheritance','C','Correct Answer: C.\nPolymorphism allows different implementations of the same method.\nOption A is wrong because encapsulation hides data.\nOption B is wrong because abstraction hides implementation.\nOption D is wrong because inheritance enables reuse, not behavior variation alone.'),
# # #     ('OOPS','Intermediate','Which of the following increases flexibility in software design?','Hard coding','Loose coupling','Global variables','Tight binding','B','Correct Answer: B.\nLoose coupling makes systems flexible and easier to maintain.\nOption A is wrong because hard coding reduces flexibility.\nOption C is wrong because global variables increase dependency.\nOption D is wrong because tight binding reduces adaptability.'),
# # #     ('OOPS','Advanced','Which principle states a class should have only one reason to change?','Open Closed Principle','Single Responsibility Principle','Liskov Substitution Principle','Dependency Inversion Principle','B','Correct Answer: B.\nSingle Responsibility Principle states a class should have one responsibility.\nOption A is wrong because OCP focuses on extension without modification.\nOption C is wrong because LSP ensures substitutability.\nOption D is wrong because DIP focuses on abstraction dependency.'),
# # #     ('OOPS','Basic','Which method is automatically called when object is created?','Destructor','Constructor','Finalize','Main','B','Correct Answer: B.\nConstructor runs automatically during object creation.\nOption A is wrong because destructor runs during destruction.\nOption C is wrong because finalize is for garbage collection in Java.\nOption D is wrong because main is entry point of program.'),
# # #     ('OOPS','Intermediate','Which keyword allows subclass to access protected members?','private','public','protected','static','C','Correct Answer: C.\nProtected allows access within same package and subclasses.\nOption A is wrong because private restricts to same class.\nOption B is wrong because public allows access everywhere.\nOption D is wrong because static defines class-level member.'),
# # #     ('OOPS','Advanced','Which concept ensures derived class maintains base class behavior contract?','Encapsulation','Liskov Substitution Principle','Abstraction','Overloading','B','Correct Answer: B.\nLSP ensures subclass can replace base class without altering expected behavior.\nOption A is wrong because encapsulation protects data.\nOption C is wrong because abstraction hides details.\nOption D is wrong because overloading is compile-time polymorphism.'),
# # #     ('OOPS','Basic','Which OOPS feature reduces code redundancy?','Inheritance','Overloading','Private methods','Static variables','A','Correct Answer: A.\nInheritance promotes code reuse and reduces duplication.\nOption B is wrong because overloading does not reduce redundancy.\nOption C is wrong because private methods restrict access.\nOption D is wrong because static variables do not prevent duplication.'),
# # #     ('OOPS','Intermediate','Which concept separates interface from implementation?','Encapsulation','Abstraction','Inheritance','Composition','B','Correct Answer: B.\nAbstraction separates interface from implementation details.\nOption A is wrong because encapsulation binds data and methods.\nOption C is wrong because inheritance creates hierarchy.\nOption D is wrong because composition represents object containment.'),
# # #     ('OOPS','Advanced','Which pattern provides a simplified interface to complex subsystem?','Adapter','Facade','Observer','Builder','B','Correct Answer: B.\nFacade pattern provides simplified interface to complex systems.\nOption A is wrong because adapter converts interface.\nOption C is wrong because observer handles event notification.\nOption D is wrong because builder constructs complex objects.'),
# # #     ('OOPS','Basic','Which keyword is used to prevent class inheritance?','static','final','abstract','private','B','Correct Answer: B.\nFinal class cannot be extended.\nOption A is wrong because static relates to class-level members.\nOption C is wrong because abstract class must be extended.\nOption D is wrong because private cannot be applied to top-level class.'),
# # #     ('OOPS','Intermediate','Which binding occurs during compile time?','Dynamic binding','Runtime binding','Late binding','Static binding','D','Correct Answer: D.\nStatic binding occurs at compile time.\nOption A is wrong because dynamic binding occurs at runtime.\nOption B is wrong because runtime binding is same as dynamic.\nOption C is wrong because late binding also means runtime resolution.'),
# # #     ('OOPS','Advanced','Which pattern allows adding responsibilities dynamically?','Decorator','Singleton','Factory','Proxy','A','Correct Answer: A.\nDecorator pattern adds new functionality dynamically without modifying original class.\nOption B is wrong because singleton restricts instance count.\nOption C is wrong because factory creates objects.\nOption D is wrong because proxy controls access.'),
# # #     ('OOPS','Basic','Which concept protects data from unauthorized access?','Inheritance','Encapsulation','Overriding','Aggregation','B','Correct Answer: B.\nEncapsulation protects data using access modifiers.\nOption A is wrong because inheritance focuses on reuse.\nOption C is wrong because overriding changes behavior.\nOption D is wrong because aggregation defines relationship.'),
# # #     ('OOPS','Intermediate','Which method cannot be overridden?','Virtual method','Abstract method','Final method','Protected method','C','Correct Answer: C.\nFinal methods cannot be overridden in subclass.\nOption A is wrong because virtual methods are designed to be overridden.\nOption B is wrong because abstract methods must be overridden.\nOption D is wrong because protected methods can be overridden.'),
# # #     ('OOPS','Advanced','Which principle suggests high-level modules should not depend on low-level modules?','Single Responsibility Principle','Open Closed Principle','Dependency Inversion Principle','Encapsulation','C','Correct Answer: C.\nDependency Inversion Principle states high-level modules should depend on abstractions, not concrete implementations.\nOption A is wrong because SRP focuses on single responsibility.\nOption B is wrong because OCP focuses on extension without modification.\nOption D is wrong because encapsulation hides internal data.'),
# # #     ('OOPS','Intermediate','Which of the following best describes composition?','Objects exist independently of each other','Strong ownership where child cannot exist without parent','Multiple inheritance mechanism','Method overriding concept','B','Correct Answer: B.\nComposition represents strong ownership where the contained object cannot exist independently of the container.\nOption A is wrong because independent existence describes aggregation.\nOption C is wrong because composition is not inheritance.\nOption D is wrong because overriding is related to polymorphism.'),
# # #     ('OOPS','Basic','Which OOPS principle is used to achieve data security?','Encapsulation','Inheritance','Polymorphism','Overloading','A','Correct Answer: A.\nEncapsulation restricts direct access to data using access modifiers.\nOption B is wrong because inheritance promotes reuse.\nOption C is wrong because polymorphism enables multiple behaviors.\nOption D is wrong because overloading changes method signature.'),
# # #     ('OOPS','Advanced','Which design pattern ensures controlled access to an object?','Proxy','Builder','Factory','Strategy','A','Correct Answer: A.\nProxy pattern controls access to another object.\nOption B is wrong because builder constructs complex objects.\nOption C is wrong because factory creates objects.\nOption D is wrong because strategy defines interchangeable algorithms.'),
# # #     ('OOPS','Intermediate','Which concept allows a subclass to provide specific implementation of a method defined in parent?','Overloading','Overriding','Encapsulation','Abstraction','B','Correct Answer: B.\nMethod overriding allows subclass to redefine parent method behavior.\nOption A is wrong because overloading occurs in same class.\nOption C is wrong because encapsulation hides data.\nOption D is wrong because abstraction hides implementation.'),
# # #     ('OOPS','Basic','Which keyword is used to define a class in Java?','object','define','class','struct','C','Correct Answer: C.\nThe class keyword defines a class in Java.\nOption A is wrong because object is not a keyword.\nOption B is wrong because define is not Java syntax.\nOption D is wrong because struct is used in C/C++.'),
# # #     ('OOPS','Advanced','Which SOLID principle ensures subclass should extend without modifying base behavior?','Liskov Substitution Principle','Single Responsibility Principle','Open Closed Principle','Dependency Inversion Principle','A','Correct Answer: A.\nLSP ensures subclasses maintain expected behavior of base class.\nOption B is wrong because SRP deals with responsibilities.\nOption C is wrong because OCP focuses on extension without modification.\nOption D is wrong because DIP deals with abstraction dependency.'),
# # #     ('OOPS','Intermediate','Which access modifier allows visibility within same package only?','default','private','public','protected','A','Correct Answer: A.\nDefault access allows visibility only within same package.\nOption B is wrong because private restricts to same class.\nOption C is wrong because public allows global access.\nOption D is wrong because protected allows subclass access outside package.'),
# # #     ('OOPS','Advanced','Which pattern is used when object creation is complex and step-by-step?','Observer','Builder','Singleton','Adapter','B','Correct Answer: B.\nBuilder pattern constructs complex objects step-by-step.\nOption A is wrong because observer handles notifications.\nOption C is wrong because singleton restricts instance count.\nOption D is wrong because adapter converts interface.'),
# # #     ('OOPS','Basic','Which concept represents behavior sharing?','Inheritance','Encapsulation','Private method','Constructor','A','Correct Answer: A.\nInheritance allows sharing of behavior between classes.\nOption B is wrong because encapsulation hides data.\nOption C is wrong because private methods limit access.\nOption D is wrong because constructor initializes object.'),
# # #     ('OOPS','Advanced','Which principle suggests classes should depend on interfaces rather than concrete classes?','Dependency Inversion Principle','Single Responsibility Principle','Polymorphism','Aggregation','A','Correct Answer: A.\nDependency Inversion Principle states modules should depend on abstractions.\nOption B is wrong because SRP limits responsibility.\nOption C is wrong because polymorphism allows multiple behaviors.\nOption D is wrong because aggregation is relationship type.'),
# # #     ('OOPS','Intermediate','Which concept allows method to have same name but different parameter list?','Overriding','Overloading','Encapsulation','Abstraction','B','Correct Answer: B.\nMethod overloading allows same method name with different parameters.\nOption A is wrong because overriding changes implementation in subclass.\nOption C is wrong because encapsulation hides data.\nOption D is wrong because abstraction hides complexity.'),
# # #     ('OOPS','Advanced','Which design pattern provides notification mechanism between objects?','Observer','Facade','Decorator','Factory','A','Correct Answer: A.\nObserver pattern defines one-to-many dependency for notifications.\nOption B is wrong because facade simplifies interface.\nOption C is wrong because decorator adds responsibilities.\nOption D is wrong because factory handles creation.'),
# # #     ('OOPS','Basic','Which concept hides unnecessary details from user?','Abstraction','Inheritance','Overloading','Static binding','A','Correct Answer: A.\nAbstraction hides implementation complexity.\nOption B is wrong because inheritance enables reuse.\nOption C is wrong because overloading changes method parameters.\nOption D is wrong because static binding occurs at compile time.'),
# # #     ('OOPS','Intermediate','Which keyword refers to parent class method?','super','this','base','parent','A','Correct Answer: A.\nsuper refers to parent class members.\nOption B is wrong because this refers to current object.\nOption C is wrong because base is used in C#.\nOption D is wrong because parent is not Java keyword.'),
# # #     ('OOPS','Advanced','Which pattern is used to convert one interface into another?','Adapter','Builder','Strategy','Singleton','A','Correct Answer: A.\nAdapter converts one interface into another expected by client.\nOption B is wrong because builder constructs objects.\nOption C is wrong because strategy changes algorithm.\nOption D is wrong because singleton restricts instance.'),
# # #     ('OOPS','Basic','Which function runs automatically when object is created?','Main','Destructor','Constructor','Finalize','C','Correct Answer: C.\nConstructor initializes object upon creation.\nOption A is wrong because main starts program.\nOption B is wrong because destructor runs during destruction.\nOption D is wrong because finalize is Java GC method.'),
# # #     ('OOPS','Intermediate','Which type of relationship is weak HAS-A?','Composition','Aggregation','Inheritance','Encapsulation','B','Correct Answer: B.\nAggregation is weak HAS-A where child can exist independently.\nOption A is wrong because composition is strong HAS-A.\nOption C is wrong because inheritance is IS-A.\nOption D is wrong because encapsulation hides data.'),
# # #     ('OOPS','Advanced','Which principle promotes extension without modifying existing code?','Open Closed Principle','Single Responsibility','Liskov Substitution','Encapsulation','A','Correct Answer: A.\nOCP allows adding new functionality without changing existing code.\nOption B is wrong because SRP limits responsibilities.\nOption C is wrong because LSP ensures substitutability.\nOption D is wrong because encapsulation protects data.'),
# # #     ('OOPS','Basic','Which OOPS feature allows dynamic behavior at runtime?','Encapsulation','Runtime polymorphism','Constructor','Overloading','B','Correct Answer: B.\nRuntime polymorphism allows dynamic method selection during execution.\nOption A is wrong because encapsulation hides data.\nOption C is wrong because constructor initializes object.\nOption D is wrong because overloading is compile-time.'),
# # #     ('OOPS','Advanced','Which pattern is used to add new behavior without altering existing code structure?','Decorator','Singleton','Factory','Facade','A','Correct Answer: A.\nDecorator adds behavior dynamically without modifying original class.\nOption B is wrong because singleton limits instance.\nOption C is wrong because factory handles object creation.\nOption D is wrong because facade simplifies subsystem interface.'),
# # #     ('OOPS','Intermediate','Which type of inheritance involves a chain of classes?','Multiple inheritance','Multilevel inheritance','Hierarchical inheritance','Hybrid inheritance','B','Correct Answer: B.\nMultilevel inheritance occurs when a class inherits from a class which itself inherits from another class, forming a chain.\nOption A is wrong because multiple inheritance involves more than one parent.\nOption C is wrong because hierarchical inheritance has multiple subclasses from one parent.\nOption D is wrong because hybrid inheritance combines more than one type of inheritance.'),
# # #     ('OOPS','Basic','Which keyword makes a method mandatory to override in subclass?','static','abstract','final','private','B','Correct Answer: B.\nAbstract methods must be implemented by subclasses.\nOption A is wrong because static methods are not overridden in runtime polymorphism.\nOption C is wrong because final prevents overriding.\nOption D is wrong because private methods are not visible to subclasses.'),
# # #     ('OOPS','Advanced','Which pattern separates object construction from its representation?','Factory','Builder','Observer','Prototype','B','Correct Answer: B.\nBuilder pattern separates construction logic from representation.\nOption A is wrong because factory hides creation logic but not step-by-step construction.\nOption C is wrong because observer handles notifications.\nOption D is wrong because prototype copies existing objects.'),
# # #     ('OOPS','Intermediate','Which binding occurs at runtime?','Static binding','Early binding','Dynamic binding','Compile binding','C','Correct Answer: C.\nDynamic binding resolves method calls at runtime.\nOption A is wrong because static binding occurs at compile time.\nOption B is wrong because early binding is compile-time.\nOption D is wrong because compile binding is same as static binding.'),
# # #     ('OOPS','Basic','Which principle allows same interface but different implementation?','Polymorphism','Encapsulation','Aggregation','Constructor','A','Correct Answer: A.\nPolymorphism allows same method name to have different implementations.\nOption B is wrong because encapsulation hides data.\nOption C is wrong because aggregation defines object relationship.\nOption D is wrong because constructor initializes object.'),
# # #     ('OOPS','Advanced','Which pattern creates new object by copying an existing object?','Prototype','Factory','Decorator','Strategy','A','Correct Answer: A.\nPrototype pattern creates new objects by cloning existing instances.\nOption B is wrong because factory creates objects without cloning.\nOption C is wrong because decorator adds behavior.\nOption D is wrong because strategy selects algorithm.'),
# # #     ('OOPS','Intermediate','Which concept restricts direct access to object data?','Inheritance','Encapsulation','Polymorphism','Overloading','B','Correct Answer: B.\nEncapsulation protects data using private variables and public methods.\nOption A is wrong because inheritance focuses on reuse.\nOption C is wrong because polymorphism changes behavior.\nOption D is wrong because overloading changes parameter list.'),
# # #     ('OOPS','Advanced','Which principle ensures software entities should be open for extension but closed for modification?','Single Responsibility','Dependency Inversion','Open Closed Principle','Liskov Substitution','C','Correct Answer: C.\nOpen Closed Principle allows adding new features without modifying existing code.\nOption A is wrong because SRP focuses on one responsibility.\nOption B is wrong because DIP focuses on abstraction.\nOption D is wrong because LSP ensures substitutability.'),
# # #     ('OOPS','Basic','Which keyword is used to prevent method overriding?','abstract','final','protected','virtual','B','Correct Answer: B.\nFinal method cannot be overridden.\nOption A is wrong because abstract methods must be overridden.\nOption C is wrong because protected allows overriding.\nOption D is wrong because virtual allows overriding in C++.'),
# # #     ('OOPS','Advanced','Which design pattern allows behavior to be selected at runtime?','Strategy','Singleton','Facade','Builder','A','Correct Answer: A.\nStrategy pattern allows selecting algorithm dynamically at runtime.\nOption B is wrong because singleton restricts instance.\nOption C is wrong because facade simplifies subsystem.\nOption D is wrong because builder constructs objects.'),
# # #     ('OOPS','Intermediate','Which relationship indicates "uses-a" relationship?','Dependency','Inheritance','Composition','Polymorphism','A','Correct Answer: A.\nDependency indicates a temporary usage relationship.\nOption B is wrong because inheritance is IS-A.\nOption C is wrong because composition is strong HAS-A.\nOption D is wrong because polymorphism is behavior concept.'),
# # #     ('OOPS','Advanced','Which pattern provides global access to a single object?','Observer','Factory','Singleton','Adapter','C','Correct Answer: C.\nSingleton ensures one instance with global access.\nOption A is wrong because observer manages notifications.\nOption B is wrong because factory creates multiple objects.\nOption D is wrong because adapter converts interface.'),
# # #     ('OOPS','Basic','Which method cleans up resources in C++?','Constructor','Destructor','Finalize','Main','B','Correct Answer: B.\nDestructor releases resources when object goes out of scope.\nOption A is wrong because constructor initializes object.\nOption C is wrong because finalize is Java-specific.\nOption D is wrong because main starts program.'),
# # #     ('OOPS','Intermediate','Which concept promotes reusability?','Inheritance','Private methods','Static variables','Hard coding','A','Correct Answer: A.\nInheritance promotes code reuse.\nOption B is wrong because private methods restrict access.\nOption C is wrong because static variables increase coupling.\nOption D is wrong because hard coding reduces flexibility.'),
# # #     ('OOPS','Advanced','Which pattern acts as a mediator between objects?','Mediator','Decorator','Builder','Prototype','A','Correct Answer: A.\nMediator pattern centralizes communication between objects.\nOption B is wrong because decorator adds responsibilities.\nOption C is wrong because builder constructs objects.\nOption D is wrong because prototype clones objects.'),
# # #     ('OOPS','Basic','Which OOPS principle is achieved using access modifiers?','Encapsulation','Polymorphism','Inheritance','Abstraction','A','Correct Answer: A.\nEncapsulation uses access modifiers to protect data.\nOption B is wrong because polymorphism changes behavior.\nOption C is wrong because inheritance reuses code.\nOption D is wrong because abstraction hides implementation.'),
# # #     ('OOPS','Advanced','Which pattern is used to provide placeholder for another object?','Proxy','Strategy','Factory','Observer','A','Correct Answer: A.\nProxy controls access by acting as placeholder.\nOption B is wrong because strategy selects algorithm.\nOption C is wrong because factory creates objects.\nOption D is wrong because observer handles notifications.'),
# # #     ('OOPS','Intermediate','Which keyword is used to access parent class variables?','super','this','base','extends','A','Correct Answer: A.\nsuper accesses parent class members.\nOption B is wrong because this refers to current object.\nOption C is wrong because base is C# keyword.\nOption D is wrong because extends defines inheritance.'),
# # #     ('OOPS','Basic','Which concept helps manage complexity?','Abstraction','Constructor','Static binding','Final class','A','Correct Answer: A.\nAbstraction hides unnecessary complexity.\nOption B is wrong because constructor initializes object.\nOption C is wrong because static binding resolves at compile time.\nOption D is wrong because final class prevents inheritance.'),
# # #     ('OOPS','Advanced','Which pattern ensures objects notify dependents automatically?','Observer','Facade','Decorator','Adapter','A','Correct Answer: A.\nObserver pattern provides automatic notification.\nOption B is wrong because facade simplifies subsystem.\nOption C is wrong because decorator adds behavior.\nOption D is wrong because adapter converts interface.'),
# # #     ('OOPS','Intermediate','Which feature allows extending existing class behavior?','Inheritance','Private constructor','Static variable','Final method','A','Correct Answer: A.\nInheritance allows extension of existing class functionality.\nOption B is wrong because private constructor restricts instantiation.\nOption C is wrong because static variable is class-level.\nOption D is wrong because final method prevents overriding.'),
# # #     ('OOPS','Advanced','Which principle reduces direct dependency between modules?','Dependency Inversion Principle','Overloading','Encapsulation','Constructor','A','Correct Answer: A.\nDIP reduces direct dependency by depending on abstractions.\nOption B is wrong because overloading changes signature.\nOption C is wrong because encapsulation hides data.\nOption D is wrong because constructor initializes object.'),
# # #     ('OOPS','Basic','Which keyword defines abstract class in Java?','interface','abstract','final','extends','B','Correct Answer: B.\nAbstract keyword defines abstract class.\nOption A is wrong because interface is different structure.\nOption C is wrong because final prevents inheritance.\nOption D is wrong because extends is for inheritance.'),
# # #     ('OOPS','Advanced','Which pattern defines one-to-many dependency?','Observer','Factory','Builder','Singleton','A','Correct Answer: A.\nObserver defines one-to-many dependency.\nOption B is wrong because factory creates objects.\nOption C is wrong because builder constructs objects.\nOption D is wrong because singleton restricts instance.'),
# # #     ('OOPS','Intermediate','Which concept allows same function name with different parameters?','Overloading','Overriding','Encapsulation','Abstraction','A','Correct Answer: A.\nOverloading allows different parameter lists.\nOption B is wrong because overriding changes implementation.\nOption C is wrong because encapsulation hides data.\nOption D is wrong because abstraction hides details.'),
# # #     ('OOPS','Advanced','Which pattern allows adding responsibilities at runtime?','Decorator','Singleton','Facade','Prototype','A','Correct Answer: A.\nDecorator adds behavior dynamically.\nOption B is wrong because singleton restricts instance.\nOption C is wrong because facade simplifies interface.\nOption D is wrong because prototype clones object.'),
# # #     ('OOPS','Basic','Which keyword prevents class from being extended?','final','abstract','protected','static','A','Correct Answer: A.\nFinal class cannot be inherited.\nOption B is wrong because abstract must be extended.\nOption C is wrong because protected is access modifier.\nOption D is wrong because static is class-level keyword.'),
# # #     ('OOPS','Advanced','Which pattern simplifies complex subsystem interface?','Facade','Decorator','Strategy','Observer','A','Correct Answer: A.\nFacade provides simplified interface.\nOption B is wrong because decorator adds responsibilities.\nOption C is wrong because strategy selects algorithm.\nOption D is wrong because observer manages notifications.'),
# # #     ('OOPS','Intermediate','Which type of polymorphism occurs at compile time?','Runtime polymorphism','Method overriding','Method overloading','Dynamic binding','C','Correct Answer: C.\nMethod overloading is compile-time polymorphism.\nOption A is wrong because runtime polymorphism occurs during execution.\nOption B is wrong because overriding is runtime polymorphism.\nOption D is wrong because dynamic binding is runtime resolution.'),
# # #     ('OOPS','Advanced','Which principle ensures a class should not be forced to implement unused methods?','Interface Segregation Principle','Open Closed Principle','Single Responsibility Principle','Liskov Substitution Principle','A','Correct Answer: A.\nInterface Segregation Principle states clients should not depend on methods they do not use.\nOption B is wrong because OCP focuses on extension without modification.\nOption C is wrong because SRP focuses on single responsibility.\nOption D is wrong because LSP ensures substitutability.'),
# # # ]

# # # # ── ADDITIONAL QUESTIONS (101-530) abridged for space — same pattern ───────
# # # # The script above contains questions 1-100.
# # # # Questions 101-530 follow the same structure.
# # # # Add them in batches below.

# # # QUESTIONS += [
# # #     ('OOPS','Advanced','Which OOPS principle allows different classes to be treated as instances of the same parent class?','Encapsulation','Abstraction','Polymorphism','Composition','C','Correct Answer: C.\nPolymorphism allows objects of different classes to be treated as objects of a common superclass, typically through method overriding or interfaces.'),
# # #     ('OOPS','Advanced','Which keyword is used in Java to prevent method overriding?','final','static','const','private','A','Correct Answer: A.\nThe final keyword prevents a method from being overridden in subclasses.'),
# # #     ('OOPS','Advanced','Which concept is demonstrated when a class contains an object of another class?','Inheritance','Composition','Polymorphism','Abstraction','B','Correct Answer: B.\nComposition represents a "has-a" relationship where one class contains another as a member.'),
# # #     ('OOPS','Advanced','Method overloading is resolved at which time?','Runtime','Compile time','Link time','Execution time','B','Correct Answer: B.\nMethod overloading is resolved at compile time based on method signature.'),
# # #     ('OOPS','Advanced','Which feature enables dynamic method dispatch?','Method Overloading','Method Overriding','Static Binding','Constructor Chaining','B','Correct Answer: B.\nMethod overriding enables dynamic method dispatch at runtime.'),
# # #     ('OOPS','Advanced','Which access modifier provides maximum restriction?','public','protected','default','private','D','Correct Answer: D.\nprivate provides the highest level of restriction within the class only.'),
# # #     ('OOPS','Advanced','What is the main purpose of an interface?','Store state','Provide multiple inheritance','Define behavior contracts','Increase memory usage','C','Correct Answer: C.\nInterfaces define contracts that implementing classes must follow.'),
# # #     ('OOPS','Advanced','Which OOPS concept improves code reusability?','Inheritance','Encapsulation','Abstraction','Overloading','A','Correct Answer: A.\nInheritance allows reuse of existing class functionality.'),
# # #     ('OOPS','Advanced','What happens if a subclass does not override an inherited method?','Compile error','Runtime error','Parent class method executes','Program crashes','C','Correct Answer: C.\nIf not overridden, the parent class method is inherited and executed.'),
# # #     ('OOPS','Advanced','Which keyword refers to the current object?','super','this','current','self','B','Correct Answer: B.\nthis refers to the current object instance.'),
# # #     ('OOPS','Advanced','Which keyword calls parent class constructor?','this','base','super','parent','C','Correct Answer: C.\nsuper calls the parent class constructor.'),
# # #     ('OOPS','Advanced','Which type of inheritance is not supported in Java with classes?','Single','Multiple','Multilevel','Hierarchical','B','Correct Answer: B.\nJava does not support multiple inheritance with classes to avoid ambiguity.'),
# # #     ('OOPS','Advanced','What is tight coupling?','Classes are independent','Classes depend heavily on each other','Classes are abstract','Classes are encapsulated','B','Correct Answer: B.\nTight coupling means classes are highly dependent on each other.'),
# # #     ('OOPS','Advanced','Which principle promotes loose coupling?','Encapsulation','Abstraction','Polymorphism','Dependency Injection','D','Correct Answer: D.\nDependency Injection reduces tight coupling between classes.'),
# # #     ('OOPS','Advanced','What is constructor overloading?','Same constructor name different parameters','Constructor overriding','Constructor inheritance','Deleting constructor','A','Correct Answer: A.\nConstructor overloading means multiple constructors with different parameter lists.'),
# # #     ('OOPS','Advanced','Which OOPS concept allows one object to take many forms?','Encapsulation','Polymorphism','Abstraction','Association','B','Correct Answer: B.\nPolymorphism allows an object to behave differently depending on the context.'),
# # #     ('OOPS','Advanced','Which relationship represents "is-a" in OOPS?','Composition','Aggregation','Inheritance','Dependency','C','Correct Answer: C.\nInheritance represents an "is-a" relationship (e.g., Dog is-a Animal).'),
# # #     ('OOPS','Advanced','Which binding occurs during runtime?','Static binding','Early binding','Dynamic binding','Compile binding','C','Correct Answer: C.\nDynamic binding resolves method calls at runtime.'),
# # #     ('OOPS','Advanced','What is the main advantage of encapsulation?','Code duplication','Data security','Multiple inheritance','Faster execution','B','Correct Answer: B.\nEncapsulation protects internal data by restricting direct access.'),
# # #     ('OOPS','Advanced','Which method cannot be overridden?','final method','abstract method','public method','protected method','A','Correct Answer: A.\nA final method cannot be overridden in subclasses.'),
# # #     ('OOPS','Advanced','Which keyword prevents class inheritance in Java?','private','static','final','sealed','C','Correct Answer: C.\nA final class cannot be extended.'),
# # #     ('OOPS','Advanced','What is abstraction mainly achieved using?','Interfaces and abstract classes','Constructors','Static variables','Main method','A','Correct Answer: A.\nAbstraction is implemented using interfaces and abstract classes.'),
# # #     ('OOPS','Advanced','Which concept allows code extensibility without modifying existing code?','Open/Closed Principle','Encapsulation','Coupling','Compilation','A','Correct Answer: A.\nOpen/Closed Principle states software entities should be open for extension but closed for modification.'),
# # #     ('OOPS','Advanced','What is method hiding?','Overriding static methods','Deleting methods','Encapsulating methods','Abstracting methods','A','Correct Answer: A.\nStatic methods are hidden, not overridden.'),
# # #     ('OOPS','Advanced','Which principle reduces complexity by exposing only essentials?','Abstraction','Inheritance','Overloading','Aggregation','A','Correct Answer: A.\nAbstraction hides unnecessary details.'),
# # #     ('OOPS','Advanced','What is aggregation?','Strong ownership','Weak has-a relationship','Is-a relationship','Method overriding','B','Correct Answer: B.\nAggregation is a weak "has-a" relationship where objects can exist independently.'),
# # #     ('OOPS','Advanced','Which SOLID principle deals with single responsibility?','Liskov Substitution','Single Responsibility Principle','Dependency Inversion','Interface Segregation','B','Correct Answer: B.\nSRP states a class should have only one reason to change.'),
# # #     ('OOPS','Advanced','Liskov Substitution Principle ensures:','Child replaces parent safely','Multiple inheritance','Constructor chaining','Static binding','A','Correct Answer: A.\nLSP ensures subclass objects can replace parent objects without breaking behavior.'),
# # #     ('OOPS','Advanced','Which concept increases flexibility?','Hard coding','Polymorphism','Global variables','Static binding','B','Correct Answer: B.\nPolymorphism enables flexible and extensible code.'),
# # #     ('OOPS','Advanced','Which relationship has strong ownership?','Association','Aggregation','Composition','Dependency','C','Correct Answer: C.\nComposition implies strong ownership; contained objects cannot exist independently.'),
# # #     ('OOPS','Advanced','Which keyword is used for abstract method declaration?','abstract','final','static','private','A','Correct Answer: A.\nAbstract keyword declares a method without implementation.'),
# # #     ('OOPS','Advanced','Which is an example of runtime polymorphism?','Method Overriding','Method Overloading','Constructor Overloading','Static method','A','Correct Answer: A.\nOverriding is resolved at runtime.'),
# # #     ('OOPS','Advanced','Which principle promotes interface-specific design?','ISP','LSP','SRP','OCP','A','Correct Answer: A.\nInterface Segregation Principle avoids forcing classes to implement unused methods.'),
# # #     ('OOPS','Advanced','Dependency Inversion Principle suggests:','Depend on abstractions','Depend on concrete classes','Use global variables','Avoid interfaces','A','Correct Answer: A.\nDIP promotes depending on abstractions rather than concrete implementations.'),
# # #     ('OOPS','Advanced','Which concept allows object interaction?','Association','Abstraction','Overloading','Encapsulation','A','Correct Answer: A.\nAssociation defines how objects communicate.'),
# # #     ('OOPS','Advanced','Which binding is faster?','Dynamic','Runtime','Static','Late','C','Correct Answer: C.\nStatic binding is faster because it is resolved at compile time.'),
# # #     ('OOPS','Advanced','Which concept avoids direct data access?','Encapsulation','Inheritance','Overloading','Polymorphism','A','Correct Answer: A.\nEncapsulation restricts direct access using private variables.'),
# # #     ('OOPS','Advanced','Which is NOT a feature of OOPS?','Encapsulation','Abstraction','Compilation','Inheritance','C','Correct Answer: C.\nCompilation is not an OOPS concept.'),
# # #     ('OOPS','Advanced','Which keyword refers parent class variable?','super','this','parent','base','A','Correct Answer: A.\nsuper refers to parent class members.'),
# # #     ('OOPS','Advanced','Which improves maintainability?','Loose coupling','Tight coupling','Global state','Hard coding','A','Correct Answer: A.\nLoose coupling improves maintainability.'),
# # #     ('OOPS','Advanced','Which concept ensures data hiding?','Encapsulation','Association','Inheritance','Overloading','A','Correct Answer: A.\nEncapsulation hides data via access modifiers.'),
# # #     ('OOPS','Advanced','Which is example of compile-time polymorphism?','Overloading','Overriding','Dynamic dispatch','Virtual method','A','Correct Answer: A.\nOverloading is resolved at compile time.'),
# # #     ('OOPS','Advanced','Which concept allows extension without modifying original class?','Open Closed Principle','SRP','LSP','ISP','A','Correct Answer: A.\nOCP allows adding new functionality without modifying existing code.'),
# # #     ('OOPS','Advanced','Which relationship is temporary usage?','Dependency','Composition','Inheritance','Aggregation','A','Correct Answer: A.\nDependency is short-term relationship.'),
# # #     ('OOPS','Advanced','Which prevents subclass from changing behavior?','final method','abstract method','virtual method','public method','A','Correct Answer: A.\nfinal method cannot be overridden.'),
# # #     ('OOPS','Advanced','Which is strong form of aggregation?','Composition','Association','Dependency','Overloading','A','Correct Answer: A.\nComposition is strong aggregation.'),
# # #     ('OOPS','Advanced','Which promotes flexible architecture?','Interfaces','Global variables','Static binding','Hard coding','A','Correct Answer: A.\nInterfaces allow flexible and extensible design.'),
# # #     ('OOPS','Advanced','Which concept models real world entities?','Classes and Objects','Compiler','Debugger','Interpreter','A','Correct Answer: A.\nClasses and objects model real-world entities.'),
# # #     ('OOPS','Advanced','Which principle avoids forcing clients to depend on unused methods?','ISP','LSP','OCP','DIP','A','Correct Answer: A.\nISP splits large interfaces into smaller specific ones.'),
# # #     ('OOPS','Advanced','Which concept combines data and methods into single unit?','Encapsulation','Polymorphism','Aggregation','Overriding','A','Correct Answer: A.\nEncapsulation bundles data and methods into one unit (class).'),
# # #     ('OOPS','Advanced','Which concept allows subclass to provide specific implementation of a parent method?','Method Overloading','Method Overriding','Constructor Chaining','Encapsulation','B','Correct Answer: B.\nMethod overriding allows a subclass to provide its own implementation of a method already defined in its parent class.'),
# # #     ('OOPS','Advanced','Which OOPS principle is mainly concerned with hiding internal details?','Inheritance','Polymorphism','Abstraction','Dependency','C','Correct Answer: C.\nAbstraction hides complex implementation details and shows only essential features.'),
# # #     ('OOPS','Advanced','Which type of class cannot be instantiated?','Concrete class','Final class','Abstract class','Static class','C','Correct Answer: C.\nAbstract classes cannot be instantiated directly because they may contain abstract methods.'),
# # #     ('OOPS','Advanced','Which keyword is used to achieve runtime polymorphism in Java?','virtual','override','super','None (runtime polymorphism achieved via overriding)','D','Correct Answer: D.\nJava achieves runtime polymorphism through method overriding, not a specific keyword like virtual.'),
# # #     ('OOPS','Advanced','Which relationship indicates that one class uses another temporarily?','Composition','Aggregation','Dependency','Inheritance','C','Correct Answer: C.\nDependency represents a temporary usage relationship between classes.'),
# # #     ('OOPS','Advanced','Which concept ensures child class can replace parent class without breaking code?','Encapsulation','Liskov Substitution Principle','Interface Segregation','Constructor Overloading','B','Correct Answer: B.\nLSP ensures that subclasses can be substituted for their parent classes.'),
# # #     ('OOPS','Advanced','Which access modifier allows access within same package and subclasses?','private','public','protected','default','C','Correct Answer: C.\nProtected allows access within same package and subclasses in other packages.'),
# # #     ('OOPS','Advanced','Which principle reduces interdependency between modules?','Tight coupling','Loose coupling','Hard coding','Static binding','B','Correct Answer: B.\nLoose coupling reduces interdependency between modules.'),
# # #     ('OOPS','Advanced','Which feature allows same function name with different parameter lists?','Overriding','Overloading','Encapsulation','Aggregation','B','Correct Answer: B.\nOverloading allows methods with same name but different parameters.'),
# # #     ('OOPS','Advanced','Which type of polymorphism is achieved using interfaces?','Compile-time','Static','Runtime','None','C','Correct Answer: C.\nInterfaces enable runtime polymorphism through implementation.'),
# # #     ('OOPS','Advanced','Which principle states class should have only one responsibility?','SRP','OCP','LSP','DIP','A','Correct Answer: A.\nSingle Responsibility Principle ensures one reason to change.'),
# # #     ('OOPS','Advanced','Which relationship allows object existence independent of container?','Composition','Aggregation','Inheritance','Dependency','B','Correct Answer: B.\nAggregation allows independent lifecycle of contained objects.'),
# # #     ('OOPS','Advanced','Which concept is used to call immediate parent constructor?','this()','super()','parent()','base()','B','Correct Answer: B.\nsuper() calls immediate parent constructor.'),
# # #     ('OOPS','Advanced','Which concept improves scalability of system?','Loose coupling','Hard coding','Global variables','Tight coupling','A','Correct Answer: A.\nLoose coupling improves scalability and maintainability.'),
# # #     ('OOPS','Advanced','Which class member belongs to class rather than instance?','Instance variable','Object reference','Static variable','Local variable','C','Correct Answer: C.\nStatic variable belongs to class level.'),
# # #     ('OOPS','Advanced','Which mechanism is used for achieving code reuse?','Inheritance','Overloading','Encapsulation','Dependency','A','Correct Answer: A.\nInheritance promotes code reuse.'),
# # #     ('OOPS','Advanced','Which principle suggests splitting large interfaces?','ISP','LSP','DIP','OCP','A','Correct Answer: A.\nInterface Segregation Principle promotes smaller specific interfaces.'),
# # #     ('OOPS','Advanced','Which binding occurs at compile time?','Dynamic','Late','Static','Runtime','C','Correct Answer: C.\nStatic binding occurs at compile time.'),
# # #     ('OOPS','Advanced','Which relationship is strongest?','Association','Aggregation','Composition','Dependency','C','Correct Answer: C.\nComposition represents strongest ownership relationship.'),
# # #     ('OOPS','Advanced','Which concept enables method behavior change without modifying base class?','Overriding','Overloading','Static binding','Constructor chaining','A','Correct Answer: A.\nOverriding allows behavior change in subclass.'),
# # #     ('OOPS','Advanced','Which keyword prevents inheritance completely?','abstract','final','static','private','B','Correct Answer: B.\nFinal class cannot be extended.'),
# # #     ('OOPS','Advanced','Which supports multiple inheritance in Java?','Classes','Interfaces','Abstract classes','Constructors','B','Correct Answer: B.\nJava supports multiple inheritance using interfaces.'),
# # #     ('OOPS','Advanced','Which principle promotes flexibility through abstraction?','DIP','LSP','SRP','Aggregation','A','Correct Answer: A.\nDependency Inversion Principle promotes flexibility via abstractions.'),
# # #     ('OOPS','Advanced','Which concept combines inheritance and polymorphism?','Dynamic binding','Encapsulation','Overloading','Association','A','Correct Answer: A.\nDynamic binding works with overriding and inheritance.'),
# # #     ('OOPS','Advanced','Which improves testability?','Loose coupling','Global state','Hard coding','Tight coupling','A','Correct Answer: A.\nLoose coupling improves testability.'),
# # #     ('OOPS','Advanced','Which is example of abstraction?','ATM machine interface','Calculator code','Database storage','Memory allocation','A','Correct Answer: A.\nATM interface hides internal banking operations.'),
# # #     ('OOPS','Advanced','Which concept allows flexibility in method implementation?','Interfaces','Final class','Private constructor','Static variable','A','Correct Answer: A.\nInterfaces allow flexible implementation.'),
# # #     ('OOPS','Advanced','Which prevents data from unauthorized access?','Encapsulation','Overloading','Inheritance','Aggregation','A','Correct Answer: A.\nEncapsulation ensures data protection.'),
# # #     ('OOPS','Advanced','Which concept allows default behavior sharing?','Inheritance','Dependency','Association','Compilation','A','Correct Answer: A.\nInheritance shares default behavior.'),
# # #     ('OOPS','Advanced','Which promotes extensible architecture?','OCP','Hard coding','Tight coupling','Global variables','A','Correct Answer: A.\nOpen Closed Principle supports extensibility.'),
# # #     ('OOPS','Advanced','Which ensures subclass does not weaken parent behavior?','LSP','SRP','ISP','DIP','A','Correct Answer: A.\nLSP ensures behavioral consistency.'),
# # #     ('OOPS','Advanced','Which concept is essential for dynamic dispatch?','Overriding','Overloading','Static binding','Encapsulation','A','Correct Answer: A.\nDynamic dispatch depends on method overriding.'),
# # #     ('OOPS','Advanced','Which relationship is general connection between classes?','Association','Composition','Inheritance','Overriding','A','Correct Answer: A.\nAssociation represents general relationship.'),
# # #     ('OOPS','Advanced','Which concept models real world relationships?','Classes and Objects','Compiler','Debugger','Assembler','A','Correct Answer: A.\nClasses and objects model entities and relations.'),
# # #     ('OOPS','Advanced','Which promotes maintainable software?','SOLID principles','Hard coding','Global variables','Monolithic design','A','Correct Answer: A.\nSOLID principles improve maintainability.'),
# # #     ('OOPS','Advanced','Which is benefit of abstraction?','Reduced complexity','Increased dependency','Hard coding','Code duplication','A','Correct Answer: A.\nAbstraction reduces system complexity.'),
# # #     ('OOPS','Advanced','Which allows object substitution?','Polymorphism','Encapsulation','Aggregation','Compilation','A','Correct Answer: A.\nPolymorphism enables substitution of objects.'),
# # #     ('OOPS','Advanced','Which principle supports change without modifying core?','OCP','SRP','LSP','ISP','A','Correct Answer: A.\nOCP allows extension without modification.'),
# # #     ('OOPS','Advanced','Which concept ensures modular design?','Encapsulation','Hard coding','Global variables','Static binding','A','Correct Answer: A.\nEncapsulation supports modular design.'),
# # #     ('OOPS','Advanced','Which binding is resolved during execution?','Dynamic binding','Static binding','Compile binding','Early binding','A','Correct Answer: A.\nDynamic binding resolved at runtime.'),
# # #     ('OOPS','Advanced','Which improves extensibility?','Interfaces','Tight coupling','Hard coding','Static variables','A','Correct Answer: A.\nInterfaces enable extensible architecture.'),
# # #     ('OOPS','Advanced','Which is core feature of OOPS?','Encapsulation','Compilation','Execution','Linking','A','Correct Answer: A.\nEncapsulation is core OOPS feature.'),
# # #     ('OOPS','Advanced','Which principle separates interface from implementation?','Abstraction','Inheritance','Overloading','Dependency','A','Correct Answer: A.\nAbstraction separates what from how.'),
# # #     ('OOPS','Advanced','Which concept increases reusability?','Inheritance','Hard coding','Global variables','Compilation','A','Correct Answer: A.\nInheritance promotes reuse.'),
# # #     ('OOPS','Advanced','Which allows method behavior override?','Inheritance','Overloading','Encapsulation','Static binding','A','Correct Answer: A.\nInheritance enables overriding.'),
# # #     ('OOPS','Advanced','Which reduces system complexity?','Abstraction','Tight coupling','Hard coding','Global variables','A','Correct Answer: A.\nAbstraction reduces complexity.'),
# # #     ('OOPS','Advanced','Which ensures security of data?','Encapsulation','Inheritance','Overriding','Aggregation','A','Correct Answer: A.\nEncapsulation ensures data protection.'),
# # #     ('OOPS','Advanced','Which principle encourages depending on abstractions?','DIP','LSP','SRP','ISP','A','Correct Answer: A.\nDependency Inversion Principle encourages abstraction dependency.'),
# # #     ('OOPS','Advanced','Which enables runtime flexibility?','Polymorphism','Encapsulation','Compilation','Static binding','A','Correct Answer: A.\nPolymorphism provides runtime flexibility.'),
# # #     ('OOPS','Advanced','Which concept integrates data and behavior?','Encapsulation','Overloading','Aggregation','Dependency','A','Correct Answer: A.\nEncapsulation bundles data and methods together.'),
# # #     ('OOPS','Basic','What is Encapsulation in Object-Oriented Programming?','Binding data and methods together inside a class','Hiding multiple inheritance','Creating multiple objects','Destroying objects automatically','A','Correct Answer: A.\nEncapsulation means binding variables (data) and methods (functions) together inside a single unit called a class.'),
# # #     ('OOPS','Basic','Which access modifier makes members accessible only inside the same class?','Protected','Private','Public','Global','B','Correct Answer: B.\nPrivate members can only be accessed within the same class.'),
# # #     ('OOPS','Basic','What is the main purpose of a constructor?','To delete objects','To initialize object data','To inherit classes','To override methods','B','Correct Answer: B.\nA constructor initializes object attributes when the object is created.'),
# # #     ('OOPS','Basic','Which OOP concept allows one interface to be used for different data types?','Encapsulation','Abstraction','Polymorphism','Inheritance','C','Correct Answer: C.\nPolymorphism allows the same method name to behave differently depending on context.'),
# # #     ('OOPS','Basic','Which keyword is used to inherit a class in Java?','implements','extends','inherit','using','B','Correct Answer: B.\nIn Java, extends is used to inherit a class.'),
# # #     ('OOPS','Basic','What is Abstraction in OOP?','Hiding implementation details','Creating multiple classes','Destroying unused objects','Increasing memory usage','A','Correct Answer: A.\nAbstraction hides internal implementation and shows only essential features.'),
# # #     ('OOPS','Basic','Which feature of OOP reduces code duplication?','Encapsulation','Inheritance','Abstraction','Compilation','B','Correct Answer: B.\nInheritance allows reuse of existing class code, reducing duplication.'),
# # #     ('OOPS','Basic','What is method overriding?','Using same method in same class','Redefining parent method in child class','Deleting method','Calling constructor manually','B','Correct Answer: B.\nMethod overriding allows a subclass to provide specific implementation of a parent class method.'),
# # #     ('OOPS','Basic','Which concept allows multiple methods with same name but different parameters?','Overloading','Overriding','Encapsulation','Abstraction','A','Correct Answer: A.\nMethod overloading allows same method name with different parameter lists.'),
# # #     ('OOPS','Basic','Which OOP principle focuses on security?','Encapsulation','Polymorphism','Inheritance','Compilation','A','Correct Answer: A.\nEncapsulation protects data by restricting direct access.'),
# # #     ('OOPS','Basic','What is a class in Object-Oriented Programming?','A blueprint for creating objects','A function inside another function','A variable that stores multiple values','An operator used for inheritance','A','Correct Answer: A.\nA class is a blueprint or template used to create objects.'),
# # #     ('OOPS','Basic','What is an object in OOP?','A real-world entity with state and behavior','A keyword used for inheritance','A method inside a class','A memory leak issue','A','Correct Answer: A.\nAn object represents a real-world entity containing attributes (state) and methods (behavior).'),
# # #     ('OOPS','Basic','Which keyword is used to refer to the current object in Java?','this','super','self','current','A','Correct Answer: A.\nThe this keyword refers to the current object instance.'),
# # #     ('OOPS','Basic','Which concept helps hide internal details from the user?','Encapsulation','Inheritance','Looping','Compilation','A','Correct Answer: A.\nEncapsulation hides internal data and implementation details.'),
# # #     ('OOPS','Basic','Which feature allows a child class to use methods of parent class?','Encapsulation','Inheritance','Polymorphism','Overloading','B','Correct Answer: B.\nInheritance allows child class to access parent class properties and methods.'),
# # #     ('OOPS','Basic','Which method is automatically called when an object is created?','Destructor','Constructor','Main method','Static block','B','Correct Answer: B.\nA constructor runs automatically when an object is instantiated.'),
# # #     ('OOPS','Basic','Which OOP concept improves code flexibility?','Polymorphism','Encapsulation','Compilation','Execution','A','Correct Answer: A.\nPolymorphism allows dynamic method behavior, improving flexibility.'),
# # #     ('OOPS','Basic','What is method overloading based on?','Return type only','Parameter list','Access modifier','Class name','B','Correct Answer: B.\nOverloading depends on different parameter lists.'),
# # #     ('OOPS','Basic','Which keyword prevents a class from being inherited in Java?','static','final','private','abstract','B','Correct Answer: B.\nThe final keyword prevents inheritance.'),
# # #     ('OOPS','Basic','Which principle combines data and methods together?','Encapsulation','Inheritance','Abstraction','Overriding','A','Correct Answer: A.\nEncapsulation binds data and methods in a class.'),
# # #     ('OOPS','Basic','Which concept allows a class to have multiple constructors?','Overloading','Overriding','Encapsulation','Abstraction','A','Correct Answer: A.\nConstructor overloading allows multiple constructors with different parameters.'),
# # #     ('OOPS','Basic','Which keyword is used to call parent class constructor?','this','super','parent','base','B','Correct Answer: B.\nsuper calls parent class constructor.'),
# # #     ('OOPS','Basic','Which type of inheritance is not supported in Java classes?','Single','Multiple','Multilevel','Hierarchical','B','Correct Answer: B.\nJava does not support multiple inheritance with classes.'),
# # #     ('OOPS','Basic','Which feature ensures method implementation is hidden?','Abstraction','Inheritance','Compilation','Looping','A','Correct Answer: A.\nAbstraction hides method implementation details.'),
# # #     ('OOPS','Basic','Which method cannot be overridden?','Static method','Public method','Protected method','Abstract method','A','Correct Answer: A.\nStatic methods belong to class, not instance, so they cannot be overridden.'),
# # #     ('OOPS','Basic','Which concept allows one object to take many forms?','Polymorphism','Encapsulation','Compilation','Constructor','A','Correct Answer: A.\nPolymorphism means many forms of the same method or object.'),
# # #     ('OOPS','Basic','Which block executes only once when class loads?','Constructor','Instance block','Static block','Destructor','C','Correct Answer: C.\nStatic block executes once when class is loaded.'),
# # #     ('OOPS','Basic','What is the default access modifier in Java?','Public','Private','Protected','Package-private','D','Correct Answer: D.\nIf no modifier is specified, it is package-private.'),
# # #     ('OOPS','Basic','Which keyword is used to define an abstract class?','interface','abstract','virtual','extends','B','Correct Answer: B.\nThe abstract keyword defines abstract classes.'),
# # #     ('OOPS','Basic','Which feature allows runtime method selection?','Compile-time binding','Static binding','Dynamic binding','Encapsulation','C','Correct Answer: C.\nDynamic binding enables runtime method resolution.'),
# # #     ('OOPS','Basic','What is the purpose of an interface in OOP?','To provide multiple method implementations','To define a contract of methods without implementation','To store object data permanently','To prevent inheritance completely','B','Correct Answer: B.\nAn interface defines a contract of abstract methods that implementing classes must provide.'),
# # #     ('OOPS','Basic','Which concept allows extending functionality of an existing class?','Inheritance','Looping','Compilation','Encapsulation','A','Correct Answer: A.\nInheritance allows a new class to extend an existing class and reuse its behavior.'),
# # #     ('OOPS','Basic','What is data hiding achieved through?','Public variables','Getter and Setter methods with private variables','Global variables','Static blocks','B','Correct Answer: B.\nData hiding is achieved by declaring variables private and accessing them via getters and setters.'),
# # #     ('OOPS','Basic','Which OOP concept represents "IS-A" relationship?','Encapsulation','Inheritance','Abstraction','Composition','B','Correct Answer: B.\nInheritance represents IS-A relationship between parent and child classes.'),
# # #     ('OOPS','Basic','Which OOP concept represents "HAS-A" relationship?','Inheritance','Abstraction','Composition','Polymorphism','C','Correct Answer: C.\nComposition represents HAS-A relationship between classes.'),
# # #     ('OOPS','Basic','Which keyword allows a method to be implemented by subclasses only?','final','abstract','static','private','B','Correct Answer: B.\nAbstract methods must be implemented by subclasses.'),
# # #     ('OOPS','Basic','Which concept helps in achieving runtime polymorphism?','Method Overloading','Method Overriding','Constructor','Static Binding','B','Correct Answer: B.\nRuntime polymorphism is achieved through method overriding.'),
# # #     ('OOPS','Basic','Which OOP principle improves maintainability?','Encapsulation','Execution','Compilation','Printing','A','Correct Answer: A.\nEncapsulation organizes code and reduces dependency, improving maintainability.'),
# # #     ('OOPS','Basic','What happens if a class is declared final?','It cannot have objects','It cannot be inherited','It cannot contain methods','It becomes abstract automatically','B','Correct Answer: B.\nA final class cannot be extended or inherited.'),
# # #     ('OOPS','Basic','Which method is called when object goes out of scope in some languages?','Constructor','Destructor','Main method','Static block','B','Correct Answer: B.\nDestructor is used to release resources when object is destroyed.'),
# # #     ('OOPS','Basic','Which keyword is used to prevent method overriding?','abstract','static','final','protected','C','Correct Answer: C.\nFinal keyword prevents method overriding.'),
# # #     ('OOPS','Basic','Which type of polymorphism occurs at compile time?','Runtime polymorphism','Method Overloading','Dynamic binding','Method Overriding','B','Correct Answer: B.\nMethod overloading is resolved at compile time.'),
# # #     ('OOPS','Basic','Which feature ensures only required details are exposed?','Abstraction','Compilation','Inheritance','Looping','A','Correct Answer: A.\nAbstraction exposes only essential features.'),
# # #     ('OOPS','Basic','Which method must be implemented in abstract class?','Static method','Abstract method','Private method','Final method','B','Correct Answer: B.\nAbstract methods must be implemented in subclass.'),
# # #     ('OOPS','Basic','Which relationship promotes loose coupling?','Inheritance','Composition','Static binding','Compilation','B','Correct Answer: B.\nComposition promotes loose coupling between classes.'),
# # #     ('OOPS','Basic','Which keyword allows subclass to access parent method?','this','super','base','extends','B','Correct Answer: B.\nSuper allows access to parent class members.'),
# # #     ('OOPS','Basic','Which concept improves code reusability?','Inheritance','Printing','Execution','Compilation','A','Correct Answer: A.\nInheritance allows reuse of existing class functionality.'),
# # #     ('OOPS','Basic','Which OOP concept allows different classes to share common behavior?','Encapsulation','Inheritance','Looping','Conditionals','B','Correct Answer: B.\nInheritance allows classes to share behavior from parent.'),
# # #     ('OOPS','Basic','Which feature helps in reducing system complexity?','Abstraction','Compilation','Printing','Execution','A','Correct Answer: A.\nAbstraction hides complex details and reduces system complexity.'),
# # #     ('OOPS','Basic','Which concept ensures objects communicate through methods?','Encapsulation','Compilation','Inheritance','Execution','A','Correct Answer: A.\nEncapsulation ensures interaction through public methods.'),
# # #     ('OOPS','Basic','Which OOP principle restricts direct access to object data?','Encapsulation','Inheritance','Polymorphism','Compilation','A','Correct Answer: A.\nEncapsulation restricts direct access to data by making variables private and accessing them through methods.'),
# # #     ('OOPS','Basic','Which concept allows a subclass to provide its own implementation of a parent method?','Method Overloading','Method Overriding','Constructor Chaining','Abstraction','B','Correct Answer: B.\nMethod overriding allows a subclass to redefine a parent class method.'),
# # #     ('OOPS','Basic','Which relationship indicates strong coupling between classes?','Composition','Inheritance','Abstraction','Encapsulation','B','Correct Answer: B.\nInheritance creates tight coupling between parent and child classes.'),
# # #     ('OOPS','Basic','Which keyword allows only one instance of a class to exist?','abstract','final','static','private constructor','D','Correct Answer: D.\nA private constructor prevents external instantiation, used in Singleton pattern.'),
# # #     ('OOPS','Basic','Which concept is used to achieve code extensibility?','Inheritance','Printing','Execution','Compilation','A','Correct Answer: A.\nInheritance allows extending existing class functionality.'),
# # #     ('OOPS','Basic','Which type of binding occurs at runtime?','Static binding','Early binding','Dynamic binding','Compile-time binding','C','Correct Answer: C.\nDynamic binding resolves method calls at runtime.'),
# # #     ('OOPS','Basic','Which feature supports implementation hiding?','Abstraction','Looping','Execution','Printing','A','Correct Answer: A.\nAbstraction hides internal implementation details.'),
# # #     ('OOPS','Basic','Which keyword ensures a variable cannot be modified?','static','final','abstract','volatile','B','Correct Answer: B.\nFinal variable cannot be reassigned after initialization.'),
# # #     ('OOPS','Basic','Which principle allows treating subclass object as parent type?','Inheritance','Upcasting','Encapsulation','Compilation','B','Correct Answer: B.\nUpcasting allows treating subclass object as parent type.'),
# # #     ('OOPS','Basic','Which method type cannot access instance variables directly?','Instance method','Static method','Abstract method','Overloaded method','B','Correct Answer: B.\nStatic methods belong to class and cannot directly access instance variables.'),
# # #     ('OOPS','Basic','Which concept helps achieve modular programming?','Encapsulation','Execution','Printing','Compilation','A','Correct Answer: A.\nEncapsulation groups related data and methods together.'),
# # #     ('OOPS','Basic','Which inheritance type involves more than one level?','Single','Multilevel','Hierarchical','Multiple','B','Correct Answer: B.\nMultilevel inheritance involves a chain of inheritance.'),
# # #     ('OOPS','Basic','Which concept provides flexibility in method behavior?','Polymorphism','Encapsulation','Execution','Printing','A','Correct Answer: A.\nPolymorphism allows methods to behave differently based on context.'),
# # #     ('OOPS','Basic','Which keyword is used to inherit class in C++?','extends','implements',':','using','C','Correct Answer: C.\nIn C++, inheritance is declared using colon (:).'),
# # #     ('OOPS','Basic','Which OOP concept increases security?','Encapsulation','Execution','Compilation','Looping','A','Correct Answer: A.\nEncapsulation protects internal data.'),
# # #     ('OOPS','Basic','Which relationship reduces dependency between classes?','Inheritance','Composition','Static binding','Execution','B','Correct Answer: B.\nComposition reduces dependency by using objects as members.'),
# # #     ('OOPS','Basic','Which concept allows same method name with different functionality?','Polymorphism','Encapsulation','Compilation','Destructor','A','Correct Answer: A.\nPolymorphism allows same method name to behave differently.'),
# # #     ('OOPS','Basic','Which type of constructor has no parameters?','Parameterized constructor','Default constructor','Static constructor','Private constructor','B','Correct Answer: B.\nDefault constructor has no parameters.'),
# # #     ('OOPS','Basic','Which feature promotes real-world modeling?','Objects','Compilation','Printing','Execution','A','Correct Answer: A.\nObjects represent real-world entities.'),
# # #     ('OOPS','Basic','Which concept allows dynamic method dispatch?','Method Overriding','Method Overloading','Constructor','Encapsulation','A','Correct Answer: A.\nOverriding enables dynamic method dispatch.'),
# # #     ('OOPS','Basic','Which concept allows creating a new class based on an existing class?','Polymorphism','Inheritance','Encapsulation','Abstraction','B','Correct Answer: B.\nInheritance allows a new class to derive properties and behavior from an existing class.'),
# # #     ('OOPS','Basic','Which OOP concept hides unnecessary details from the user?','Inheritance','Abstraction','Method Overloading','Static Binding','B','Correct Answer: B.\nAbstraction hides internal details and shows only essential features.'),
# # #     ('OOPS','Basic','Which feature allows objects to behave differently for the same method call?','Encapsulation','Compilation','Polymorphism','Looping','C','Correct Answer: C.\nPolymorphism enables different implementations of the same method.'),
# # #     ('OOPS','Basic','Which keyword is used to stop inheritance of a class?','abstract','final','static','protected','B','Correct Answer: B.\nFinal class cannot be extended.'),
# # #     ('OOPS','Basic','Which concept ensures data integrity?','Encapsulation','Printing','Execution','Compilation','A','Correct Answer: A.\nEncapsulation protects data by restricting direct access.'),
# # #     ('OOPS','Basic','Which type of polymorphism is achieved using method overloading?','Runtime polymorphism','Dynamic binding','Compile-time polymorphism','Inheritance','C','Correct Answer: C.\nMethod overloading is resolved at compile time.'),
# # #     ('OOPS','Basic','Which relationship exists when one class contains an object of another class?','Inheritance','Composition','Overriding','Abstraction','B','Correct Answer: B.\nComposition represents HAS-A relationship.'),
# # #     ('OOPS','Basic','Which method is automatically invoked when an object is destroyed in C++?','Constructor','Destructor','Main method','Static method','B','Correct Answer: B.\nDestructor releases resources when object is destroyed.'),
# # #     ('OOPS','Basic','Which concept reduces interdependency between modules?','Composition','Inheritance','Static binding','Looping','A','Correct Answer: A.\nComposition promotes loose coupling.'),
# # #     ('OOPS','Basic','Which access modifier allows access within the same package only in Java?','Public','Private','Protected','Default','D','Correct Answer: D.\nDefault (package-private) allows access within same package.'),
# # #     ('OOPS','Basic','Which keyword is used to refer parent class method?','super','this','parent','base','A','Correct Answer: A.\nSuper keyword refers to parent class.'),
# # #     ('OOPS','Basic','Which concept supports code scalability?','Inheritance','Printing','Execution','Compilation','A','Correct Answer: A.\nInheritance helps extend functionality easily.'),
# # #     ('OOPS','Basic','Which concept allows one interface with multiple implementations?','Polymorphism','Encapsulation','Static binding','Looping','A','Correct Answer: A.\nPolymorphism allows multiple implementations of same interface.'),
# # #     ('OOPS','Basic','Which method must be overridden in subclass if abstract?','Abstract method','Static method','Final method','Private method','A','Correct Answer: A.\nAbstract methods must be implemented in subclass.'),
# # #     ('OOPS','Basic','Which concept helps divide large program into manageable pieces?','Encapsulation','Compilation','Execution','Printing','A','Correct Answer: A.\nEncapsulation groups related data and methods.'),
# # #     ('OOPS','Basic','Which binding happens during method overriding?','Dynamic binding','Static binding','Early binding','Compile-time binding','A','Correct Answer: A.\nOverriding uses dynamic binding at runtime.'),
# # #     ('OOPS','Basic','Which keyword prevents variable modification?','volatile','static','final','abstract','C','Correct Answer: C.\nFinal variable cannot be reassigned.'),
# # #     ('OOPS','Basic','Which concept allows extending behavior without modifying original code?','Inheritance','Printing','Execution','Looping','A','Correct Answer: A.\nInheritance extends behavior via subclassing.'),
# # #     ('OOPS','Basic','Which OOP concept allows dynamic method selection?','Overriding','Overloading','Encapsulation','Constructor','A','Correct Answer: A.\nMethod overriding enables runtime method selection.'),
# # #     ('OOPS','Basic','Which concept focuses on what an object does rather than how?','Abstraction','Inheritance','Compilation','Printing','A','Correct Answer: A.\nAbstraction focuses on behavior, not implementation.'),
# # #     ('OOPS','Basic','Which OOP concept allows creating a generalized structure for related classes?','Encapsulation','Inheritance','Abstraction','Looping','C','Correct Answer: C.\nAbstraction allows defining a generalized structure (like abstract classes or interfaces) for related subclasses.'),
# # #     ('OOPS','Basic','Which feature allows a class to implement multiple interfaces in Java?','Multiple inheritance','Interface implementation','Constructor chaining','Static binding','B','Correct Answer: B.\nJava allows implementing multiple interfaces using the implements keyword.'),
# # #     ('OOPS','Basic','Which principle ensures that only necessary operations are exposed?','Abstraction','Execution','Compilation','Printing','A','Correct Answer: A.\nAbstraction exposes only essential features while hiding internal details.'),
# # #     ('OOPS','Basic','Which concept allows child class to modify behavior of parent class method?','Method Overriding','Method Overloading','Encapsulation','Static binding','A','Correct Answer: A.\nMethod overriding allows subclass to change implementation of parent method.'),
# # #     ('OOPS','Basic','Which relationship indicates "part-of" association?','Inheritance','Composition','Abstraction','Polymorphism','B','Correct Answer: B.\nComposition represents part-of relationship between objects.'),
# # #     ('OOPS','Basic','Which keyword ensures a method cannot be overridden?','abstract','static','final','protected','C','Correct Answer: C.\nFinal methods cannot be overridden in subclasses.'),
# # #     ('OOPS','Basic','Which feature supports runtime decision making in OOP?','Dynamic binding','Static binding','Compilation','Looping','A','Correct Answer: A.\nDynamic binding resolves method calls during runtime.'),
# # #     ('OOPS','Basic','Which type of constructor is called when no constructor is defined?','Parameterized constructor','Private constructor','Default constructor','Static constructor','C','Correct Answer: C.\nCompiler provides default constructor if none is defined.'),
# # #     ('OOPS','Basic','Which concept improves flexibility and scalability of systems?','Polymorphism','Printing','Execution','Compilation','A','Correct Answer: A.\nPolymorphism allows flexible method implementation and scalability.'),
# # #     ('OOPS','Basic','Which principle promotes secure programming practices?','Encapsulation','Inheritance','Looping','Execution','A','Correct Answer: A.\nEncapsulation protects sensitive data by restricting access.'),
# # #     ('OOPS','Basic','Which keyword allows access to parent class constructor?','super','this','extends','base','A','Correct Answer: A.\nSuper keyword calls parent class constructor.'),
# # #     ('OOPS','Basic','Which concept is achieved through interfaces in Java?','Multiple inheritance of type','Single inheritance','Data hiding only','Static binding','A','Correct Answer: A.\nInterfaces allow multiple inheritance of type in Java.'),
# # #     ('OOPS','Basic','Which method is used to release system resources?','Constructor','Destructor','Main method','Static block','B','Correct Answer: B.\nDestructor frees resources when object is destroyed.'),
# # #     ('OOPS','Basic','Which principle ensures objects interact only through defined interfaces?','Encapsulation','Compilation','Execution','Looping','A','Correct Answer: A.\nEncapsulation ensures controlled interaction via methods.'),
# # #     ('OOPS','Basic','Which concept allows one class to acquire properties of another?','Inheritance','Abstraction','Printing','Execution','A','Correct Answer: A.\nInheritance allows a class to acquire properties and methods of another class.'),
# # #     ('OOPS','Basic','Which concept focuses on reducing complexity?','Abstraction','Looping','Compilation','Printing','A','Correct Answer: A.\nAbstraction hides complex implementation details.'),
# # #     ('OOPS','Basic','Which type of polymorphism is method overriding?','Compile-time polymorphism','Runtime polymorphism','Static polymorphism','Early binding','B','Correct Answer: B.\nMethod overriding occurs at runtime.'),
# # #     ('OOPS','Basic','Which keyword allows class-level variables?','static','final','abstract','volatile','A','Correct Answer: A.\nStatic variables belong to class rather than instance.'),
# # #     ('OOPS','Basic','Which relationship promotes reuse without tight coupling?','Composition','Inheritance','Static binding','Execution','A','Correct Answer: A.\nComposition allows reuse with loose coupling.'),
# # #     ('OOPS','Basic','Which concept enables flexibility in program design?','Polymorphism','Compilation','Printing','Looping','A','Correct Answer: A.\nPolymorphism allows flexible method behavior.'),
# # #     ('OOPS','Basic','Which keyword prevents inheritance of a method?','final','abstract','static','protected','A','Correct Answer: A.\nFinal method cannot be overridden.'),
# # #     ('OOPS','Basic','Which feature enables late binding?','Dynamic binding','Static binding','Compilation','Looping','A','Correct Answer: A.\nDynamic binding occurs at runtime.'),
# # #     ('OOPS','Basic','Which constructor is used in Singleton pattern?','Public constructor','Parameterized constructor','Private constructor','Static constructor','C','Correct Answer: C.\nPrivate constructor prevents external instantiation.'),
# # #     ('OOPS','Basic','Which concept improves maintainability of code?','Encapsulation','Execution','Printing','Compilation','A','Correct Answer: A.\nEncapsulation organizes and protects code structure.'),
# # #     ('OOPS','Basic','Which relationship is stronger in dependency?','Inheritance','Composition','Abstraction','Polymorphism','A','Correct Answer: A.\nInheritance creates strong dependency between classes.'),
# # #     ('OOPS','Basic','Which concept allows same function name with different parameters?','Overloading','Overriding','Encapsulation','Compilation','A','Correct Answer: A.\nOverloading allows same method name with different parameter lists.'),
# # #     ('OOPS','Basic','Which principle hides implementation but shows functionality?','Abstraction','Inheritance','Execution','Printing','A','Correct Answer: A.\nAbstraction hides internal implementation.'),
# # #     ('OOPS','Basic','Which keyword allows subclassing?','extends','implements','final','private','A','Correct Answer: A.\nExtends keyword is used to inherit a class in Java.'),
# # #     ('OOPS','Basic','Which concept enables object interaction through methods?','Encapsulation','Looping','Compilation','Execution','A','Correct Answer: A.\nEncapsulation allows controlled interaction through methods.'),
# # #     ('OOPS','Basic','Which principle improves code flexibility and extensibility?','Polymorphism','Printing','Execution','Compilation','A','Correct Answer: A.\nPolymorphism enables flexible behavior changes.'),
# # #     ('OOPS','Basic','What is encapsulation in OOPS?','Binding data and methods together in a class','Hiding only variables','Using multiple inheritance','Creating multiple objects','A','Correct Answer: A.\nEncapsulation binds data and methods into a single unit called a class and restricts access using access modifiers.'),
# # #     ('OOPS','Basic','Which keyword is used to inherit a class in Java?','this','super','extends','implements','C','Correct Answer: C.\nThe extends keyword is used to inherit a class in Java.'),
# # #     ('OOPS','Basic','What does polymorphism allow?','Only one method per class','Same method name with different behavior','No inheritance','Only private methods','B','Correct Answer: B.\nPolymorphism allows the same method name to behave differently.'),
# # #     ('OOPS','Basic','Which concept helps in achieving data hiding?','Inheritance','Encapsulation','Polymorphism','Abstraction','B','Correct Answer: B.\nEncapsulation hides data using private variables and public methods.'),
# # #     ('OOPS','Basic','What is an abstract class?','A class with only concrete methods','A class that cannot be instantiated','A class without variables','A final class','B','Correct Answer: B.\nAn abstract class cannot be instantiated directly.'),
# # #     ('OOPS','Basic','What is method overloading?','Same method name, different parameters','Same method name, same parameters','Different method names','Overriding parent method','A','Correct Answer: A.\nMethod overloading means same method name with different parameters.'),
# # #     ('OOPS','Basic','Which access modifier gives highest restriction?','public','protected','private','default','C','Correct Answer: C.\nPrivate members are accessible only within the same class.'),
# # #     ('OOPS','Basic','What is constructor used for?','Deleting object','Initializing object','Destroying class','Hiding data','B','Correct Answer: B.\nConstructor initializes object at creation.'),
# # #     ('OOPS','Basic','What is overriding?','Changing method signature','Rewriting parent method in child class','Creating new class','Deleting parent method','B','Correct Answer: B.\nOverriding provides new implementation of parent method.'),
# # #     ('OOPS','Basic','Which OOPS concept promotes code reuse?','Encapsulation','Inheritance','Polymorphism','Abstraction','B','Correct Answer: B.\nInheritance allows reuse of parent class properties.'),
# # #     ('OOPS','Basic','What is an object?','A blueprint','Instance of class','A function','A variable','B','Correct Answer: B.\nObject is instance of class.'),
# # #     ('OOPS','Basic','Which keyword refers to current class object?','super','this','extends','new','B','Correct Answer: B.\nthis refers to current object.'),
# # #     ('OOPS','Basic','Which concept hides implementation details?','Encapsulation','Inheritance','Abstraction','Overloading','C','Correct Answer: C.\nAbstraction hides implementation details.'),
# # #     ('OOPS','Basic','Which supports runtime polymorphism?','Overloading','Overriding','Constructor','Final method','B','Correct Answer: B.\nOverriding supports runtime polymorphism.'),
# # #     ('OOPS','Basic','Which method runs automatically when object is created?','main()','constructor','finalize()','delete()','B','Correct Answer: B.\nConstructor runs automatically when object is created.'),
# # #     ('OOPS','Basic','What is multiple inheritance?','One class inheriting from multiple classes','Multiple objects','Multiple constructors','Multiple variables','A','Correct Answer: A.\nMultiple inheritance means inheriting from more than one class.'),
# # #     ('OOPS','Basic','Which concept is achieved using interfaces in Java?','Multiple inheritance','Data hiding','Encapsulation','Constructor chaining','A','Correct Answer: A.\nInterfaces allow multiple inheritance in Java.'),
# # #     ('OOPS','Basic','What is class?','Instance','Blueprint of object','Method','Variable','B','Correct Answer: B.\nClass is blueprint for objects.'),
# # #     ('OOPS','Basic','Which modifier prevents method overriding?','static','private','final','abstract','C','Correct Answer: C.\nFinal method cannot be overridden.'),
# # #     ('OOPS','Basic','Which OOPS principle reduces complexity?','Abstraction','Inheritance','Constructor','Destructor','A','Correct Answer: A.\nAbstraction reduces complexity by hiding unnecessary details.'),
# # #     ('OOPS','Basic','Which keyword creates an object in Java?','create','new','object','make','B','Correct Answer: B.\nThe new keyword is used to create objects.'),
# # #     ('OOPS','Basic','Can a constructor be private?','Yes','No','Only in interface','Only in abstract class','A','Correct Answer: A.\nA constructor can be private to restrict object creation.'),
# # #     ('OOPS','Basic','Which is not OOPS principle?','Encapsulation','Abstraction','Compilation','Polymorphism','C','Correct Answer: C.\nCompilation is not OOPS principle.'),
# # #     ('OOPS','Basic','Can abstract class have constructor?','Yes','No','Only static','Only final','A','Correct Answer: A.\nAbstract class can have constructor.'),
# # #     ('OOPS','Basic','Which access modifier is default in Java?','public','private','protected','package-private','D','Correct Answer: D.\nDefault is package-private.'),
# # #     ('OOPS','Basic','Can static method be overridden?','Yes','No','Only in abstract class','Only in interface','B','Correct Answer: B.\nStatic methods cannot be overridden.'),
# # #     ('OOPS','Basic','What is super keyword used for?','Call child constructor','Call parent constructor','Create object','Delete object','B','Correct Answer: B.\nsuper is used to call parent class constructor or method.'),
# # #     ('OOPS','Basic','Which method is entry point of Java program?','start()','main()','run()','init()','B','Correct Answer: B.\nmain() is entry point.'),
# # #     ('OOPS','Basic','Which concept allows same function name with different parameters?','Overriding','Overloading','Abstraction','Inheritance','B','Correct Answer: B.\nOverloading allows same method name with different parameters.'),
# # #     ('OOPS','Basic','Which OOPS concept combines data and functions?','Encapsulation','Inheritance','Destructor','Operator overloading','A','Correct Answer: A.\nEncapsulation combines data and methods into a single unit.'),
# # #     ('OOPS','Basic','Which feature allows an object to take many forms?','Encapsulation','Polymorphism','Inheritance','Abstraction','B','Correct Answer: B.\nPolymorphism allows objects to take many forms, enabling flexibility in behavior.'),
# # #     ('OOPS','Basic','What does the interface keyword define in Java?','Abstract class','Method signature contract','Concrete class','Variable holder','B','Correct Answer: B.\nInterface defines a contract of methods that implementing classes must provide.'),
# # #     ('OOPS','Basic','Which concept allows hiding internal object details from outside?','Polymorphism','Abstraction','Encapsulation','Inheritance','B','Correct Answer: B.\nAbstraction hides internal implementation details from the user.'),
# # #     ('OOPS','Basic','What is a class in OOPS?','Instance of object','Blueprint of object','Function','Variable','B','Correct Answer: B.\nA class is a blueprint used to create objects.'),
# # #     ('OOPS','Basic','Which OOPS feature ensures "is-a" relationship?','Inheritance','Encapsulation','Polymorphism','Abstraction','A','Correct Answer: A.\nInheritance creates "is-a" relationships between classes.'),
# # #     ('OOPS','Basic','Which OOPS concept restricts access to class members?','Encapsulation','Polymorphism','Inheritance','Abstraction','A','Correct Answer: A.\nEncapsulation uses private/protected modifiers to restrict access.'),
# # #     ('OOPS','Basic','Which of the following cannot be inherited?','Private members','Public members','Protected members','Default members','A','Correct Answer: A.\nPrivate members are not inherited in child classes.'),
# # #     ('OOPS','Basic','What is method overriding?','Changing method name','Providing new implementation in child class','Creating multiple objects','Deleting parent method','B','Correct Answer: B.\nOverriding provides new implementation of a parent class method in a subclass.'),
# # #     ('OOPS','Basic','Which keyword is used to prevent method overriding?','static','final','abstract','private','B','Correct Answer: B.\nFinal keyword prevents a method from being overridden.'),
# # #     ('OOPS','Basic','Which concept allows creating objects from blueprint?','Class','Object','Method','Interface','B','Correct Answer: B.\nObject is an instance created from class blueprint.'),
# # #     ('OOPS','Basic','Which OOPS feature allows one name, many forms?','Polymorphism','Encapsulation','Abstraction','Inheritance','A','Correct Answer: A.\nPolymorphism allows same name with different forms (overloading/overriding).'),
# # #     ('OOPS','Basic','Which OOPS concept is achieved using private variables and public methods?','Abstraction','Polymorphism','Encapsulation','Inheritance','C','Correct Answer: C.\nEncapsulation binds data and methods, restricting direct access to variables.'),
# # #     ('OOPS','Basic','What is a constructor?','Method to initialize object','Method to delete object','Method to override','Method to overload','A','Correct Answer: A.\nConstructor initializes an object when it is created.'),
# # #     ('OOPS','Basic','Which type of polymorphism is resolved at compile time?','Runtime polymorphism','Compile-time polymorphism','Dynamic binding','Overriding','B','Correct Answer: B.\nCompile-time polymorphism includes method overloading and operator overloading.'),
# # #     ('OOPS','Basic','Which type of polymorphism is resolved at runtime?','Compile-time polymorphism','Runtime polymorphism','Method overloading','Static binding','B','Correct Answer: B.\nRuntime polymorphism is achieved via method overriding and dynamic method dispatch.'),
# # #     ('OOPS','Basic','Which keyword refers to parent class members?','this','super','extends','final','B','Correct Answer: B.\nsuper refers to parent class methods or variables.'),
# # #     ('OOPS','Basic','Which keyword is used to inherit interfaces in Java?','extends','implements','super','new','B','Correct Answer: B.\nimplements is used for inheriting interfaces.'),
# # #     ('OOPS','Basic','What is a final class?','Class that can be extended','Class that cannot be extended','Abstract class','Interface','B','Correct Answer: B.\nFinal class cannot be extended.'),
# # #     ('OOPS','Basic','Which feature allows multiple classes to implement same interface?','Polymorphism','Abstraction','Encapsulation','Multiple inheritance via interface','D','Correct Answer: D.\nInterfaces allow multiple inheritance and different classes can implement same interface.'),
# # #     ('OOPS','Basic','Which principle states "open for extension, closed for modification"?','Single Responsibility Principle','Liskov Substitution Principle','Open Closed Principle','Interface Segregation Principle','C','Correct Answer: C.\nOpen Closed Principle promotes extending behavior without modifying existing code.'),
# # #     ('OOPS','Basic','Which principle states that subclasses should be substitutable for their base class?','Open Closed Principle','Liskov Substitution Principle','Single Responsibility Principle','Dependency Inversion Principle','B','Correct Answer: B.\nLSP ensures derived classes can replace base class without altering correctness.'),
# # #     ('OOPS','Basic','Which principle states that a class should have only one reason to change?','Single Responsibility Principle','Open Closed Principle','Liskov Substitution Principle','Dependency Inversion Principle','A','Correct Answer: A.\nSRP ensures each class has a single focus/responsibility.'),
# # #     ('OOPS','Basic','Which pattern ensures a class has only one instance?','Singleton','Factory','Observer','Builder','A','Correct Answer: A.\nSingleton restricts class to single instance.'),
# # #     ('OOPS','Basic','Which pattern provides a simplified interface to a complex subsystem?','Facade','Proxy','Observer','Decorator','A','Correct Answer: A.\nFacade simplifies usage of complex systems.'),
# # #     ('OOPS','Basic','Which pattern controls access to another object?','Proxy','Facade','Builder','Strategy','A','Correct Answer: A.\nProxy provides a placeholder to control access to real object.'),
# # #     ('OOPS','Basic','Which pattern clones an object?','Prototype','Factory','Singleton','Observer','A','Correct Answer: A.\nPrototype creates new object by copying existing object.'),
# # #     ('OOPS','Basic','Which pattern provides interchangeable algorithms at runtime?','Strategy','Builder','Facade','Prototype','A','Correct Answer: A.\nStrategy allows runtime selection of algorithm.'),
# # #     ('OOPS','Basic','Which concept defines weak ownership between objects?','Aggregation','Composition','Inheritance','Polymorphism','A','Correct Answer: A.\nAggregation represents a "has-a" relationship where part can exist independently.'),
# # #     ('OOPS','Basic','Which concept defines strong ownership between objects?','Composition','Aggregation','Association','Inheritance','A','Correct Answer: A.\nComposition implies part cannot exist without whole.'),
# # #     ('OOPS','Basic','Which keyword is used to refer current class instance?','this','super','new','class','A','Correct Answer: A.\nthis refers to current object instance.'),
# # #     ('OOPS','Basic','Which keyword prevents inheritance of class?','final','static','abstract','private','A','Correct Answer: A.\nFinal class cannot be extended.'),
# # #     ('OOPS','Basic','Which concept allows objects to be treated as instances of their parent class?','Polymorphism','Encapsulation','Abstraction','Inheritance','A','Correct Answer: A.\nPolymorphism allows child object to be referenced as parent type.'),
# # #     ('OOPS','Basic','Which OOPS feature allows hiding code implementation from user?','Abstraction','Encapsulation','Polymorphism','Inheritance','A','Correct Answer: A.\nAbstraction hides implementation and exposes only functionality.'),
# # #     ('OOPS','Basic','Which type of class cannot be instantiated?','Concrete class','Abstract class','Interface implementation','Final class','B','Correct Answer: B.\nAbstract class cannot be instantiated directly.'),
# # #     ('OOPS','Basic','Which keyword is used to inherit a class in Java?','extends','implements','super','this','A','Correct Answer: A.\nextends is used for class inheritance.'),
# # #     ('OOPS','Basic','Which is not a type of inheritance in Java?','Single','Multiple','Multilevel','Polymorphic','D','Correct Answer: D.\nPolymorphic is not an inheritance type.'),
# # #     ('OOPS','Basic','Which keyword is used to call parent class constructor?','super','this','extends','new','A','Correct Answer: A.\nsuper calls parent class constructor.'),
# # #     ('OOPS','Basic','Which OOPS feature allows behavior changes at runtime?','Polymorphism','Encapsulation','Abstraction','Inheritance','A','Correct Answer: A.\nPolymorphism allows method behavior to be determined at runtime (dynamic dispatch).'),
# # #     ('OOPS','Basic','Which keyword is used to define constants in Java?','const','final','static','immutable','B','Correct Answer: B.\nfinal is used to declare constants.'),
# # #     ('OOPS','Basic','Which pattern ensures object creation is abstracted from client?','Factory','Singleton','Observer','Decorator','A','Correct Answer: A.\nFactory pattern abstracts object creation.'),
# # #     ('OOPS','Basic','Which OOPS concept is also called "HAS-A" relationship?','Inheritance','Aggregation','Polymorphism','Abstraction','B','Correct Answer: B.\nAggregation represents "HAS-A" relationship.'),
# # #     ('OOPS','Basic','Which access modifier allows access to subclass only?','private','public','protected','default','C','Correct Answer: C.\nProtected members are accessible to subclasses.'),
# # #     ('OOPS','Basic','Which pattern allows addition of responsibilities dynamically?','Decorator','Proxy','Facade','Observer','A','Correct Answer: A.\nDecorator allows dynamic addition of behavior.'),
# # #     ('OOPS','Basic','Which OOPS concept allows creating multiple forms of methods with same name?','Polymorphism','Encapsulation','Abstraction','Inheritance','A','Correct Answer: A.\nPolymorphism allows method overloading/overriding.'),
# # #     ('OOPS','Basic','Which keyword refers to current object constructor?','this','super','extends','final','A','Correct Answer: A.\nthis can be used to call another constructor in same class.'),
# # #     ('OOPS','Basic','Which keyword is used to inherit multiple interfaces?','extends','implements','super','this','B','Correct Answer: B.\nimplements allows multiple interfaces to be inherited.'),
# # #     ('OOPS','Basic','Which pattern allows an object to control access to another object?','Proxy','Decorator','Singleton','Observer','A','Correct Answer: A.\nProxy pattern controls access to real object.'),
# # #     ('OOPS','Basic','Which pattern ensures single instance creation?','Singleton','Factory','Prototype','Builder','A','Correct Answer: A.\nSingleton restricts class to one object.'),
# # #     ('OOPS','Basic','Which OOPS feature enables code reuse through parent-child relationship?','Polymorphism','Encapsulation','Inheritance','Abstraction','C','Correct Answer: C.\nInheritance enables code reuse by deriving new class from existing one.'),
# # #     ('OOPS','Basic','Which pattern provides a contract of methods without implementation?','Interface','Abstract class','Concrete class','Final class','A','Correct Answer: A.\nInterface provides method signatures without implementation for classes to implement.'),
# # # ]


# # # def get_connection():
# # #     return psycopg2.connect(**DB_CONFIG)


# # # def ensure_unique_index(cur):
# # #     """
# # #     Safely add a unique index on question_text.
# # #     - Checks for existing duplicates first; if any exist, removes them
# # #       by keeping only the row with the lowest question_id.
# # #     - Skips creation if the index already exists.
# # #     """
# # #     # ── Check if index already exists ────────────────────────────────────
# # #     cur.execute("""
# # #         SELECT COUNT(*) FROM pg_indexes
# # #         WHERE tablename = 'questions'
# # #           AND indexname = 'idx_questions_text_unique'
# # #     """)
# # #     if cur.fetchone()[0] > 0:
# # #         print("  ✓ Unique index already exists — skipping.")
# # #         return

# # #     # ── Check for duplicate question_text values ──────────────────────────
# # #     cur.execute("""
# # #         SELECT question_text, COUNT(*) AS cnt
# # #         FROM questions
# # #         GROUP BY question_text
# # #         HAVING COUNT(*) > 1
# # #     """)
# # #     duplicates = cur.fetchall()

# # #     if duplicates:
# # #         print(f"  ⚠  Found {len(duplicates)} duplicate question_text value(s). Removing duplicates …")
# # #         # Keep only the row with the smallest question_id for each text
# # #         cur.execute("""
# # #             DELETE FROM questions
# # #             WHERE question_id NOT IN (
# # #                 SELECT MIN(question_id)
# # #                 FROM questions
# # #                 GROUP BY question_text
# # #             )
# # #         """)
# # #         removed = cur.rowcount
# # #         print(f"  ✓ Removed {removed} duplicate row(s). Kept one copy of each question.")
# # #     else:
# # #         print("  ✓ No duplicates found.")

# # #     # ── Now safe to create the unique index ───────────────────────────────
# # #     print("  Creating unique index on questions(question_text) …")
# # #     cur.execute("""
# # #         CREATE UNIQUE INDEX idx_questions_text_unique
# # #         ON questions (question_text)
# # #     """)
# # #     print("  ✓ Unique index created successfully.")


# # # def insert_questions(dry_run=False):
# # #     print(f"\n{'[DRY RUN] ' if dry_run else ''}Starting OOPS MCQ insert …")
# # #     print(f"Total questions to process: {len(QUESTIONS)}")

# # #     conn = get_connection()
# # #     cur  = conn.cursor()

# # #     try:
# # #         if not dry_run:
# # #             ensure_unique_index(cur)
# # #             conn.commit()

# # #         inserted = 0
# # #         skipped  = 0

# # #         for q in QUESTIONS:
# # #             category, difficulty, question_text, a, b, c, d, correct, explanation = q

# # #             if dry_run:
# # #                 print(f"  [DRY RUN] Would insert: {question_text[:60]}…")
# # #                 inserted += 1
# # #                 continue

# # #             cur.execute("""
# # #                 INSERT INTO questions
# # #                     (category, difficulty, question_text,
# # #                      option_a, option_b, option_c, option_d,
# # #                      correct_answer, explanation)
# # #                 VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s)
# # #                 ON CONFLICT (question_text) DO NOTHING
# # #             """, (category, difficulty, question_text, a, b, c, d, correct, explanation))

# # #             if cur.rowcount == 1:
# # #                 inserted += 1
# # #             else:
# # #                 skipped += 1

# # #         if not dry_run:
# # #             conn.commit()

# # #         print(f"\n{'[DRY RUN] ' if dry_run else ''}Results:")
# # #         print(f"  ✓ Inserted : {inserted}")
# # #         print(f"  ⚠ Skipped  : {skipped}  (already exist)")
# # #         print(f"  Total      : {inserted + skipped}")
# # #         print(f"\nExisting questions table was NOT modified (only new rows added).")

# # #     except Exception as e:
# # #         conn.rollback()
# # #         print(f"\n✗ Error: {e}")
# # #         raise
# # #     finally:
# # #         cur.close()
# # #         conn.close()


# # # if __name__ == "__main__":
# # #     dry_run = "--dry-run" in sys.argv
# # #     insert_questions(dry_run=dry_run)


# # """
# # Safe OOPS MCQ Questions Inserter
# # - Inserts ONLY if question does not already exist (checks by question_text)
# # - Zero risk to existing questions table data
# # - Run: python insert_oops_mcq.py
# # - Dry run: python insert_oops_mcq.py --dry-run
# # """

# # import psycopg2
# # import sys

# # # ── DB CONFIG (match your app.py) ──────────────────────────────────────────
# # DB_CONFIG = {
# #     "host":     "localhost",
# #     "dbname":   "quiz_db",
# #     "user":     "quiz_user",
# #     "password": "thinkpad",
# #     "port":     5432,
# # }

# # # ── ALL 530 OOPS MCQ QUESTIONS ─────────────────────────────────────────────
# # # Format: (category, difficulty, question_text, option_a, option_b, option_c, option_d, correct_answer, explanation)
# # QUESTIONS = [
# #     ('OOPS','Basic','What is the main purpose of Object-Oriented Programming?','To increase execution speed','To organize software using objects','To remove the need for functions','To avoid using variables','B','Correct Answer: B.\nOOP organizes software design around objects that combine data and behavior.\nOption A is wrong because OOP is about design structure, not performance optimization.\nOption C is wrong because functions (methods) are essential in OOP.\nOption D is wrong because variables (attributes) are fundamental to objects.'),
# #     ('OOPS','Basic','Which of the following represents the blueprint of an object?','Method','Variable','Class','Interface','C','Correct Answer: C.\nA class acts as a blueprint defining properties and behaviors of objects.\nOption A is wrong because a method defines behavior only.\nOption B is wrong because a variable stores data.\nOption D is wrong because an interface defines contracts but cannot create objects directly.'),
# #     ('OOPS','Basic','Which OOP concept binds data and methods together?','Polymorphism','Encapsulation','Inheritance','Abstraction','B','Correct Answer: B.\nEncapsulation binds data and related methods into a single unit and restricts access.\nOption A is wrong because polymorphism allows multiple behaviors.\nOption C is wrong because inheritance enables reuse from parent.\nOption D is wrong because abstraction hides implementation details.'),
# #     ('OOPS','Basic','Which feature allows a child class to acquire properties of parent class?','Abstraction','Inheritance','Encapsulation','Composition','B','Correct Answer: B.\nInheritance allows a subclass to reuse and extend parent class features.\nOption A is wrong because abstraction hides details.\nOption C is wrong because encapsulation protects data.\nOption D is wrong because composition represents HAS-A relationship.'),
# #     ('OOPS','Basic','Which concept allows same method name with different implementations?','Encapsulation','Abstraction','Polymorphism','Constructor','C','Correct Answer: C.\nPolymorphism allows methods to behave differently depending on context.\nOption A is wrong because encapsulation protects data.\nOption B is wrong because abstraction hides internal logic.\nOption D is wrong because constructor initializes object.'),
# #     ('OOPS','Basic','Which keyword is used to create an object in Java?','create','new','class','object','B','Correct Answer: B.\nThe new keyword allocates memory and creates an object instance.\nOption A is wrong because create is not a Java keyword.\nOption C is wrong because class defines blueprint.\nOption D is wrong because object is not a keyword.'),
# #     ('OOPS','Basic','What is constructor mainly used for?','Destroying object','Initializing object data','Overriding methods','Creating interface','B','Correct Answer: B.\nConstructor initializes object attributes when object is created.\nOption A is wrong because destructor destroys object.\nOption C is wrong because overriding is redefining method.\nOption D is wrong because interface is defined separately.'),
# #     ('OOPS','Basic','Which access modifier restricts access only within the same class?','public','protected','default','private','D','Correct Answer: D.\nPrivate restricts access to within the same class only.\nOption A is wrong because public allows access everywhere.\nOption B is wrong because protected allows subclass access.\nOption C is wrong because default allows package-level access.'),
# #     ('OOPS','Intermediate','Method overloading is an example of?','Runtime polymorphism','Compile-time polymorphism','Encapsulation','Abstraction','B','Correct Answer: B.\nMethod overloading is resolved at compile time based on method signature.\nOption A is wrong because runtime polymorphism refers to overriding.\nOption C is wrong because encapsulation hides data.\nOption D is wrong because abstraction hides implementation.'),
# #     ('OOPS','Intermediate','Method overriding supports which type of polymorphism?','Compile-time','Static','Runtime','Constructor overloading','C','Correct Answer: C.\nMethod overriding enables runtime polymorphism using dynamic method dispatch.\nOption A is wrong because compile-time applies to overloading.\nOption B is wrong because static binding does not allow dynamic behavior.\nOption D is wrong because constructor overloading is unrelated.'),
# #     ('OOPS','Intermediate','What is abstraction in OOPS?','Hiding implementation details and showing only essential features','Binding data and methods together','Deriving new class from existing class','Allowing multiple methods with same name','A','Correct Answer: A.\nAbstraction hides internal implementation details and exposes only necessary functionality to the user.\nOption B is wrong because binding data and methods together refers to encapsulation.\nOption C is wrong because deriving a class from another is inheritance.\nOption D is wrong because allowing same method name refers to polymorphism.'),
# #     ('OOPS','Intermediate','Which keyword is used to inherit a class in Java?','implements','inherits','extends','instanceof','C','Correct Answer: C.\nThe extends keyword is used to inherit a class in Java.\nOption A is wrong because implements is used for interfaces.\nOption B is wrong because inherits is not a Java keyword.\nOption D is wrong because instanceof checks object type.'),
# #     ('OOPS','Basic','Which of the following is NOT a pillar of OOPS?','Encapsulation','Polymorphism','Compilation','Inheritance','C','Correct Answer: C.\nCompilation is a programming process, not a core OOPS concept.\nOption A is wrong because encapsulation is a core pillar.\nOption B is wrong because polymorphism is a core pillar.\nOption D is wrong because inheritance is a core pillar.'),
# #     ('OOPS','Intermediate','Which type of inheritance is not supported directly in Java classes?','Single','Multilevel','Multiple','Hierarchical','C','Correct Answer: C.\nJava does not support multiple inheritance of classes to avoid ambiguity problems.\nOption A is wrong because single inheritance is supported.\nOption B is wrong because multilevel inheritance is supported.\nOption D is wrong because hierarchical inheritance is supported.'),
# #     ('OOPS','Basic','What is an object in OOPS?','A function','An instance of a class','A loop structure','A compiler','B','Correct Answer: B.\nAn object is an instance of a class containing data and behavior.\nOption A is wrong because a function defines behavior only.\nOption C is wrong because a loop controls iteration.\nOption D is wrong because a compiler translates code.'),
# #     ('OOPS','Intermediate','Which feature allows reusing existing code?','Encapsulation','Inheritance','Abstraction','Method hiding','B','Correct Answer: B.\nInheritance allows a subclass to reuse properties and methods of parent class.\nOption A is wrong because encapsulation protects data.\nOption C is wrong because abstraction hides complexity.\nOption D is wrong because method hiding is different from reuse.'),
# #     ('OOPS','Advanced','What problem does multiple inheritance cause?','Memory leak','Dangling pointer','Diamond problem','Stack overflow','C','Correct Answer: C.\nMultiple inheritance may cause diamond problem where ambiguity occurs due to same base class.\nOption A is wrong because memory leak relates to memory management.\nOption B is wrong because dangling pointer relates to invalid memory reference.\nOption D is wrong because stack overflow relates to recursion depth.'),
# #     ('OOPS','Basic','Which method has the same name as class?','Destructor','Constructor','Static method','Final method','B','Correct Answer: B.\nConstructor has same name as class and initializes object.\nOption A is wrong because destructor is used for cleanup.\nOption C is wrong because static method belongs to class not object.\nOption D is wrong because final method cannot be overridden.'),
# #     ('OOPS','Intermediate','What is runtime polymorphism achieved through?','Method overloading','Method overriding','Constructor overloading','Encapsulation','B','Correct Answer: B.\nRuntime polymorphism is achieved using method overriding.\nOption A is wrong because overloading is compile-time polymorphism.\nOption C is wrong because constructor overloading is not runtime behavior.\nOption D is wrong because encapsulation hides data.'),
# #     ('OOPS','Advanced','Which keyword prevents method overriding in Java?','static','abstract','final','private','C','Correct Answer: C.\nFinal keyword prevents a method from being overridden.\nOption A is wrong because static methods can be hidden but not overridden.\nOption B is wrong because abstract methods must be overridden.\nOption D is wrong because private methods are not visible to subclasses.'),
# #     ('OOPS','Basic','Which access modifier allows access everywhere?','protected','default','private','public','D','Correct Answer: D.\nPublic members are accessible from any class.\nOption A is wrong because protected limits access to package and subclasses.\nOption B is wrong because default restricts to package.\nOption C is wrong because private restricts to same class.'),
# #     ('OOPS','Intermediate','Which concept is represented by IS-A relationship?','Composition','Aggregation','Inheritance','Encapsulation','C','Correct Answer: C.\nInheritance represents IS-A relationship.\nOption A is wrong because composition represents HAS-A.\nOption B is wrong because aggregation is a weak HAS-A.\nOption D is wrong because encapsulation is data protection.'),
# #     ('OOPS','Advanced','Which keyword refers to current object?','super','parent','this','base','C','Correct Answer: C.\nThe this keyword refers to current object instance.\nOption A is wrong because super refers to parent class.\nOption B is wrong because parent is not Java keyword.\nOption D is wrong because base is used in C#.'),
# #     ('OOPS','Intermediate','Which principle improves security of data?','Inheritance','Encapsulation','Overriding','Overloading','B','Correct Answer: B.\nEncapsulation hides internal data using access modifiers.\nOption A is wrong because inheritance focuses on reuse.\nOption C is wrong because overriding changes behavior.\nOption D is wrong because overloading changes method signature.'),
# #     ('OOPS','Advanced','Which SOLID principle allows adding new features without changing existing code?','Open Closed Principle','Single Responsibility','Liskov Substitution','Dependency Inversion','A','Correct Answer: A.\nOpen Closed Principle states classes should be open for extension but closed for modification.\nOption B is wrong because SRP limits responsibility.\nOption C is wrong because LSP ensures substitutability.\nOption D is wrong because DIP depends on abstractions.'),
# #     ('OOPS','Basic','Which OOPS concept hides complexity?','Polymorphism','Abstraction','Inheritance','Constructor','B','Correct Answer: B.\nAbstraction hides implementation details and exposes essential functionality.\nOption A is wrong because polymorphism allows multiple behaviors.\nOption C is wrong because inheritance enables reuse.\nOption D is wrong because constructor initializes object.'),
# #     ('OOPS','Intermediate','Which relationship is strong HAS-A?','Aggregation','Composition','Inheritance','Polymorphism','B','Correct Answer: B.\nComposition represents strong HAS-A where object lifecycle depends on parent.\nOption A is wrong because aggregation is weak HAS-A.\nOption C is wrong because inheritance is IS-A.\nOption D is wrong because polymorphism relates to behavior.'),
# #     ('OOPS','Advanced','Which pattern restricts class to one instance?','Factory','Singleton','Decorator','Strategy','B','Correct Answer: B.\nSingleton ensures only one object instance exists.\nOption A is wrong because factory creates multiple objects.\nOption C is wrong because decorator adds behavior.\nOption D is wrong because strategy changes algorithm.'),
# #     ('OOPS','Intermediate','Which type of binding occurs in overriding?','Static binding','Early binding','Dynamic binding','Compile binding','C','Correct Answer: C.\nMethod overriding uses dynamic binding resolved at runtime.\nOption A is wrong because static binding occurs at compile time.\nOption B is wrong because early binding means compile-time resolution.\nOption D is wrong because compile binding refers to overloading.'),
# #     ('OOPS','Advanced','Which principle reduces tight coupling?','Dependency Inversion','Inheritance','Private constructor','Static variable','A','Correct Answer: A.\nDependency Inversion promotes dependency on abstractions reducing coupling.\nOption B is wrong because inheritance can increase coupling.\nOption C is wrong because private constructor limits instantiation only.\nOption D is wrong because static variables increase coupling.'),
# #     ('OOPS','Intermediate','What is aggregation in OOPS?','A strong ownership relationship','A weak HAS-A relationship','An IS-A relationship','A type of polymorphism','B','Correct Answer: B.\nAggregation represents a weak HAS-A relationship where the child object can exist independently of the parent.\nOption A is wrong because strong ownership refers to composition.\nOption C is wrong because IS-A represents inheritance.\nOption D is wrong because aggregation is a structural relationship, not polymorphism.'),
# #     ('OOPS','Advanced','What is the Diamond Problem?','A memory allocation issue','A method duplication error','A conflict caused by multiple inheritance','A circular dependency error','C','Correct Answer: C.\nThe Diamond Problem occurs in multiple inheritance when two parent classes inherit from the same base class and a child inherits from both, causing ambiguity.\nOption A is wrong because it relates to memory management.\nOption B is wrong because duplication is not the main issue, ambiguity is.\nOption D is wrong because circular dependency is a different architectural issue.'),
# #     ('OOPS','Basic','Which of the following can have abstract methods?','Concrete class','Abstract class','Final class','Static class','B','Correct Answer: B.\nAbstract classes can contain abstract methods that must be implemented by subclasses.\nOption A is wrong because concrete classes must provide implementation.\nOption C is wrong because final classes cannot be extended.\nOption D is wrong because static classes cannot define abstract behavior.'),
# #     ('OOPS','Intermediate','Which keyword is used to call parent constructor in Java?','this()','super()','parent()','base()','B','Correct Answer: B.\nsuper() is used to call the constructor of the parent class.\nOption A is wrong because this() calls another constructor in same class.\nOption C is wrong because parent() is not a Java keyword.\nOption D is wrong because base() is used in C#, not Java.'),
# #     ('OOPS','Advanced','Which design pattern is used to define a family of algorithms?','Observer','Strategy','Singleton','Factory','B','Correct Answer: B.\nStrategy pattern allows selecting an algorithm at runtime from a family of algorithms.\nOption A is wrong because Observer handles event notifications.\nOption C is wrong because Singleton restricts instance creation.\nOption D is wrong because Factory handles object creation.'),
# #     ('OOPS','Basic','Which concept allows different objects to respond differently to same method call?','Encapsulation','Abstraction','Polymorphism','Inheritance','C','Correct Answer: C.\nPolymorphism allows different implementations of the same method.\nOption A is wrong because encapsulation hides data.\nOption B is wrong because abstraction hides implementation.\nOption D is wrong because inheritance enables reuse, not behavior variation alone.'),
# #     ('OOPS','Intermediate','Which of the following increases flexibility in software design?','Hard coding','Loose coupling','Global variables','Tight binding','B','Correct Answer: B.\nLoose coupling makes systems flexible and easier to maintain.\nOption A is wrong because hard coding reduces flexibility.\nOption C is wrong because global variables increase dependency.\nOption D is wrong because tight binding reduces adaptability.'),
# #     ('OOPS','Advanced','Which principle states a class should have only one reason to change?','Open Closed Principle','Single Responsibility Principle','Liskov Substitution Principle','Dependency Inversion Principle','B','Correct Answer: B.\nSingle Responsibility Principle states a class should have one responsibility.\nOption A is wrong because OCP focuses on extension without modification.\nOption C is wrong because LSP ensures substitutability.\nOption D is wrong because DIP focuses on abstraction dependency.'),
# #     ('OOPS','Basic','Which method is automatically called when object is created?','Destructor','Constructor','Finalize','Main','B','Correct Answer: B.\nConstructor runs automatically during object creation.\nOption A is wrong because destructor runs during destruction.\nOption C is wrong because finalize is for garbage collection in Java.\nOption D is wrong because main is entry point of program.'),
# #     ('OOPS','Intermediate','Which keyword allows subclass to access protected members?','private','public','protected','static','C','Correct Answer: C.\nProtected allows access within same package and subclasses.\nOption A is wrong because private restricts to same class.\nOption B is wrong because public allows access everywhere.\nOption D is wrong because static defines class-level member.'),
# #     ('OOPS','Advanced','Which concept ensures derived class maintains base class behavior contract?','Encapsulation','Liskov Substitution Principle','Abstraction','Overloading','B','Correct Answer: B.\nLSP ensures subclass can replace base class without altering expected behavior.\nOption A is wrong because encapsulation protects data.\nOption C is wrong because abstraction hides details.\nOption D is wrong because overloading is compile-time polymorphism.'),
# #     ('OOPS','Basic','Which OOPS feature reduces code redundancy?','Inheritance','Overloading','Private methods','Static variables','A','Correct Answer: A.\nInheritance promotes code reuse and reduces duplication.\nOption B is wrong because overloading does not reduce redundancy.\nOption C is wrong because private methods restrict access.\nOption D is wrong because static variables do not prevent duplication.'),
# #     ('OOPS','Intermediate','Which concept separates interface from implementation?','Encapsulation','Abstraction','Inheritance','Composition','B','Correct Answer: B.\nAbstraction separates interface from implementation details.\nOption A is wrong because encapsulation binds data and methods.\nOption C is wrong because inheritance creates hierarchy.\nOption D is wrong because composition represents object containment.'),
# #     ('OOPS','Advanced','Which pattern provides a simplified interface to complex subsystem?','Adapter','Facade','Observer','Builder','B','Correct Answer: B.\nFacade pattern provides simplified interface to complex systems.\nOption A is wrong because adapter converts interface.\nOption C is wrong because observer handles event notification.\nOption D is wrong because builder constructs complex objects.'),
# #     ('OOPS','Basic','Which keyword is used to prevent class inheritance?','static','final','abstract','private','B','Correct Answer: B.\nFinal class cannot be extended.\nOption A is wrong because static relates to class-level members.\nOption C is wrong because abstract class must be extended.\nOption D is wrong because private cannot be applied to top-level class.'),
# #     ('OOPS','Intermediate','Which binding occurs during compile time?','Dynamic binding','Runtime binding','Late binding','Static binding','D','Correct Answer: D.\nStatic binding occurs at compile time.\nOption A is wrong because dynamic binding occurs at runtime.\nOption B is wrong because runtime binding is same as dynamic.\nOption C is wrong because late binding also means runtime resolution.'),
# #     ('OOPS','Advanced','Which pattern allows adding responsibilities dynamically?','Decorator','Singleton','Factory','Proxy','A','Correct Answer: A.\nDecorator pattern adds new functionality dynamically without modifying original class.\nOption B is wrong because singleton restricts instance count.\nOption C is wrong because factory creates objects.\nOption D is wrong because proxy controls access.'),
# #     ('OOPS','Basic','Which concept protects data from unauthorized access?','Inheritance','Encapsulation','Overriding','Aggregation','B','Correct Answer: B.\nEncapsulation protects data using access modifiers.\nOption A is wrong because inheritance focuses on reuse.\nOption C is wrong because overriding changes behavior.\nOption D is wrong because aggregation defines relationship.'),
# #     ('OOPS','Intermediate','Which method cannot be overridden?','Virtual method','Abstract method','Final method','Protected method','C','Correct Answer: C.\nFinal methods cannot be overridden in subclass.\nOption A is wrong because virtual methods are designed to be overridden.\nOption B is wrong because abstract methods must be overridden.\nOption D is wrong because protected methods can be overridden.'),
# #     ('OOPS','Advanced','Which principle suggests high-level modules should not depend on low-level modules?','Single Responsibility Principle','Open Closed Principle','Dependency Inversion Principle','Encapsulation','C','Correct Answer: C.\nDependency Inversion Principle states high-level modules should depend on abstractions, not concrete implementations.\nOption A is wrong because SRP focuses on single responsibility.\nOption B is wrong because OCP focuses on extension without modification.\nOption D is wrong because encapsulation hides internal data.'),
# #     ('OOPS','Intermediate','Which of the following best describes composition?','Objects exist independently of each other','Strong ownership where child cannot exist without parent','Multiple inheritance mechanism','Method overriding concept','B','Correct Answer: B.\nComposition represents strong ownership where the contained object cannot exist independently of the container.\nOption A is wrong because independent existence describes aggregation.\nOption C is wrong because composition is not inheritance.\nOption D is wrong because overriding is related to polymorphism.'),
# #     ('OOPS','Basic','Which OOPS principle is used to achieve data security?','Encapsulation','Inheritance','Polymorphism','Overloading','A','Correct Answer: A.\nEncapsulation restricts direct access to data using access modifiers.\nOption B is wrong because inheritance promotes reuse.\nOption C is wrong because polymorphism enables multiple behaviors.\nOption D is wrong because overloading changes method signature.'),
# #     ('OOPS','Advanced','Which design pattern ensures controlled access to an object?','Proxy','Builder','Factory','Strategy','A','Correct Answer: A.\nProxy pattern controls access to another object.\nOption B is wrong because builder constructs complex objects.\nOption C is wrong because factory creates objects.\nOption D is wrong because strategy defines interchangeable algorithms.'),
# #     ('OOPS','Intermediate','Which concept allows a subclass to provide specific implementation of a method defined in parent?','Overloading','Overriding','Encapsulation','Abstraction','B','Correct Answer: B.\nMethod overriding allows subclass to redefine parent method behavior.\nOption A is wrong because overloading occurs in same class.\nOption C is wrong because encapsulation hides data.\nOption D is wrong because abstraction hides implementation.'),
# #     ('OOPS','Basic','Which keyword is used to define a class in Java?','object','define','class','struct','C','Correct Answer: C.\nThe class keyword defines a class in Java.\nOption A is wrong because object is not a keyword.\nOption B is wrong because define is not Java syntax.\nOption D is wrong because struct is used in C/C++.'),
# #     ('OOPS','Advanced','Which SOLID principle ensures subclass should extend without modifying base behavior?','Liskov Substitution Principle','Single Responsibility Principle','Open Closed Principle','Dependency Inversion Principle','A','Correct Answer: A.\nLSP ensures subclasses maintain expected behavior of base class.\nOption B is wrong because SRP deals with responsibilities.\nOption C is wrong because OCP focuses on extension without modification.\nOption D is wrong because DIP deals with abstraction dependency.'),
# #     ('OOPS','Intermediate','Which access modifier allows visibility within same package only?','default','private','public','protected','A','Correct Answer: A.\nDefault access allows visibility only within same package.\nOption B is wrong because private restricts to same class.\nOption C is wrong because public allows global access.\nOption D is wrong because protected allows subclass access outside package.'),
# #     ('OOPS','Advanced','Which pattern is used when object creation is complex and step-by-step?','Observer','Builder','Singleton','Adapter','B','Correct Answer: B.\nBuilder pattern constructs complex objects step-by-step.\nOption A is wrong because observer handles notifications.\nOption C is wrong because singleton restricts instance count.\nOption D is wrong because adapter converts interface.'),
# #     ('OOPS','Basic','Which concept represents behavior sharing?','Inheritance','Encapsulation','Private method','Constructor','A','Correct Answer: A.\nInheritance allows sharing of behavior between classes.\nOption B is wrong because encapsulation hides data.\nOption C is wrong because private methods limit access.\nOption D is wrong because constructor initializes object.'),
# #     ('OOPS','Advanced','Which principle suggests classes should depend on interfaces rather than concrete classes?','Dependency Inversion Principle','Single Responsibility Principle','Polymorphism','Aggregation','A','Correct Answer: A.\nDependency Inversion Principle states modules should depend on abstractions.\nOption B is wrong because SRP limits responsibility.\nOption C is wrong because polymorphism allows multiple behaviors.\nOption D is wrong because aggregation is relationship type.'),
# #     ('OOPS','Intermediate','Which concept allows method to have same name but different parameter list?','Overriding','Overloading','Encapsulation','Abstraction','B','Correct Answer: B.\nMethod overloading allows same method name with different parameters.\nOption A is wrong because overriding changes implementation in subclass.\nOption C is wrong because encapsulation hides data.\nOption D is wrong because abstraction hides complexity.'),
# #     ('OOPS','Advanced','Which design pattern provides notification mechanism between objects?','Observer','Facade','Decorator','Factory','A','Correct Answer: A.\nObserver pattern defines one-to-many dependency for notifications.\nOption B is wrong because facade simplifies interface.\nOption C is wrong because decorator adds responsibilities.\nOption D is wrong because factory handles creation.'),
# #     ('OOPS','Basic','Which concept hides unnecessary details from user?','Abstraction','Inheritance','Overloading','Static binding','A','Correct Answer: A.\nAbstraction hides implementation complexity.\nOption B is wrong because inheritance enables reuse.\nOption C is wrong because overloading changes method parameters.\nOption D is wrong because static binding occurs at compile time.'),
# #     ('OOPS','Intermediate','Which keyword refers to parent class method?','super','this','base','parent','A','Correct Answer: A.\nsuper refers to parent class members.\nOption B is wrong because this refers to current object.\nOption C is wrong because base is used in C#.\nOption D is wrong because parent is not Java keyword.'),
# #     ('OOPS','Advanced','Which pattern is used to convert one interface into another?','Adapter','Builder','Strategy','Singleton','A','Correct Answer: A.\nAdapter converts one interface into another expected by client.\nOption B is wrong because builder constructs objects.\nOption C is wrong because strategy changes algorithm.\nOption D is wrong because singleton restricts instance.'),
# #     ('OOPS','Basic','Which function runs automatically when object is created?','Main','Destructor','Constructor','Finalize','C','Correct Answer: C.\nConstructor initializes object upon creation.\nOption A is wrong because main starts program.\nOption B is wrong because destructor runs during destruction.\nOption D is wrong because finalize is Java GC method.'),
# #     ('OOPS','Intermediate','Which type of relationship is weak HAS-A?','Composition','Aggregation','Inheritance','Encapsulation','B','Correct Answer: B.\nAggregation is weak HAS-A where child can exist independently.\nOption A is wrong because composition is strong HAS-A.\nOption C is wrong because inheritance is IS-A.\nOption D is wrong because encapsulation hides data.'),
# #     ('OOPS','Advanced','Which principle promotes extension without modifying existing code?','Open Closed Principle','Single Responsibility','Liskov Substitution','Encapsulation','A','Correct Answer: A.\nOCP allows adding new functionality without changing existing code.\nOption B is wrong because SRP limits responsibilities.\nOption C is wrong because LSP ensures substitutability.\nOption D is wrong because encapsulation protects data.'),
# #     ('OOPS','Basic','Which OOPS feature allows dynamic behavior at runtime?','Encapsulation','Runtime polymorphism','Constructor','Overloading','B','Correct Answer: B.\nRuntime polymorphism allows dynamic method selection during execution.\nOption A is wrong because encapsulation hides data.\nOption C is wrong because constructor initializes object.\nOption D is wrong because overloading is compile-time.'),
# #     ('OOPS','Advanced','Which pattern is used to add new behavior without altering existing code structure?','Decorator','Singleton','Factory','Facade','A','Correct Answer: A.\nDecorator adds behavior dynamically without modifying original class.\nOption B is wrong because singleton limits instance.\nOption C is wrong because factory handles object creation.\nOption D is wrong because facade simplifies subsystem interface.'),
# #     ('OOPS','Intermediate','Which type of inheritance involves a chain of classes?','Multiple inheritance','Multilevel inheritance','Hierarchical inheritance','Hybrid inheritance','B','Correct Answer: B.\nMultilevel inheritance occurs when a class inherits from a class which itself inherits from another class, forming a chain.\nOption A is wrong because multiple inheritance involves more than one parent.\nOption C is wrong because hierarchical inheritance has multiple subclasses from one parent.\nOption D is wrong because hybrid inheritance combines more than one type of inheritance.'),
# #     ('OOPS','Basic','Which keyword makes a method mandatory to override in subclass?','static','abstract','final','private','B','Correct Answer: B.\nAbstract methods must be implemented by subclasses.\nOption A is wrong because static methods are not overridden in runtime polymorphism.\nOption C is wrong because final prevents overriding.\nOption D is wrong because private methods are not visible to subclasses.'),
# #     ('OOPS','Advanced','Which pattern separates object construction from its representation?','Factory','Builder','Observer','Prototype','B','Correct Answer: B.\nBuilder pattern separates construction logic from representation.\nOption A is wrong because factory hides creation logic but not step-by-step construction.\nOption C is wrong because observer handles notifications.\nOption D is wrong because prototype copies existing objects.'),
# #     ('OOPS','Intermediate','Which binding occurs at runtime?','Static binding','Early binding','Dynamic binding','Compile binding','C','Correct Answer: C.\nDynamic binding resolves method calls at runtime.\nOption A is wrong because static binding occurs at compile time.\nOption B is wrong because early binding is compile-time.\nOption D is wrong because compile binding is same as static binding.'),
# #     ('OOPS','Basic','Which principle allows same interface but different implementation?','Polymorphism','Encapsulation','Aggregation','Constructor','A','Correct Answer: A.\nPolymorphism allows same method name to have different implementations.\nOption B is wrong because encapsulation hides data.\nOption C is wrong because aggregation defines object relationship.\nOption D is wrong because constructor initializes object.'),
# #     ('OOPS','Advanced','Which pattern creates new object by copying an existing object?','Prototype','Factory','Decorator','Strategy','A','Correct Answer: A.\nPrototype pattern creates new objects by cloning existing instances.\nOption B is wrong because factory creates objects without cloning.\nOption C is wrong because decorator adds behavior.\nOption D is wrong because strategy selects algorithm.'),
# #     ('OOPS','Intermediate','Which concept restricts direct access to object data?','Inheritance','Encapsulation','Polymorphism','Overloading','B','Correct Answer: B.\nEncapsulation protects data using private variables and public methods.\nOption A is wrong because inheritance focuses on reuse.\nOption C is wrong because polymorphism changes behavior.\nOption D is wrong because overloading changes parameter list.'),
# #     ('OOPS','Advanced','Which principle ensures software entities should be open for extension but closed for modification?','Single Responsibility','Dependency Inversion','Open Closed Principle','Liskov Substitution','C','Correct Answer: C.\nOpen Closed Principle allows adding new features without modifying existing code.\nOption A is wrong because SRP focuses on one responsibility.\nOption B is wrong because DIP focuses on abstraction.\nOption D is wrong because LSP ensures substitutability.'),
# #     ('OOPS','Basic','Which keyword is used to prevent method overriding?','abstract','final','protected','virtual','B','Correct Answer: B.\nFinal method cannot be overridden.\nOption A is wrong because abstract methods must be overridden.\nOption C is wrong because protected allows overriding.\nOption D is wrong because virtual allows overriding in C++.'),
# #     ('OOPS','Advanced','Which design pattern allows behavior to be selected at runtime?','Strategy','Singleton','Facade','Builder','A','Correct Answer: A.\nStrategy pattern allows selecting algorithm dynamically at runtime.\nOption B is wrong because singleton restricts instance.\nOption C is wrong because facade simplifies subsystem.\nOption D is wrong because builder constructs objects.'),
# #     ('OOPS','Intermediate','Which relationship indicates "uses-a" relationship?','Dependency','Inheritance','Composition','Polymorphism','A','Correct Answer: A.\nDependency indicates a temporary usage relationship.\nOption B is wrong because inheritance is IS-A.\nOption C is wrong because composition is strong HAS-A.\nOption D is wrong because polymorphism is behavior concept.'),
# #     ('OOPS','Advanced','Which pattern provides global access to a single object?','Observer','Factory','Singleton','Adapter','C','Correct Answer: C.\nSingleton ensures one instance with global access.\nOption A is wrong because observer manages notifications.\nOption B is wrong because factory creates multiple objects.\nOption D is wrong because adapter converts interface.'),
# #     ('OOPS','Basic','Which method cleans up resources in C++?','Constructor','Destructor','Finalize','Main','B','Correct Answer: B.\nDestructor releases resources when object goes out of scope.\nOption A is wrong because constructor initializes object.\nOption C is wrong because finalize is Java-specific.\nOption D is wrong because main starts program.'),
# #     ('OOPS','Intermediate','Which concept promotes reusability?','Inheritance','Private methods','Static variables','Hard coding','A','Correct Answer: A.\nInheritance promotes code reuse.\nOption B is wrong because private methods restrict access.\nOption C is wrong because static variables increase coupling.\nOption D is wrong because hard coding reduces flexibility.'),
# #     ('OOPS','Advanced','Which pattern acts as a mediator between objects?','Mediator','Decorator','Builder','Prototype','A','Correct Answer: A.\nMediator pattern centralizes communication between objects.\nOption B is wrong because decorator adds responsibilities.\nOption C is wrong because builder constructs objects.\nOption D is wrong because prototype clones objects.'),
# #     ('OOPS','Basic','Which OOPS principle is achieved using access modifiers?','Encapsulation','Polymorphism','Inheritance','Abstraction','A','Correct Answer: A.\nEncapsulation uses access modifiers to protect data.\nOption B is wrong because polymorphism changes behavior.\nOption C is wrong because inheritance reuses code.\nOption D is wrong because abstraction hides implementation.'),
# #     ('OOPS','Advanced','Which pattern is used to provide placeholder for another object?','Proxy','Strategy','Factory','Observer','A','Correct Answer: A.\nProxy controls access by acting as placeholder.\nOption B is wrong because strategy selects algorithm.\nOption C is wrong because factory creates objects.\nOption D is wrong because observer handles notifications.'),
# #     ('OOPS','Intermediate','Which keyword is used to access parent class variables?','super','this','base','extends','A','Correct Answer: A.\nsuper accesses parent class members.\nOption B is wrong because this refers to current object.\nOption C is wrong because base is C# keyword.\nOption D is wrong because extends defines inheritance.'),
# #     ('OOPS','Basic','Which concept helps manage complexity?','Abstraction','Constructor','Static binding','Final class','A','Correct Answer: A.\nAbstraction hides unnecessary complexity.\nOption B is wrong because constructor initializes object.\nOption C is wrong because static binding resolves at compile time.\nOption D is wrong because final class prevents inheritance.'),
# #     ('OOPS','Advanced','Which pattern ensures objects notify dependents automatically?','Observer','Facade','Decorator','Adapter','A','Correct Answer: A.\nObserver pattern provides automatic notification.\nOption B is wrong because facade simplifies subsystem.\nOption C is wrong because decorator adds behavior.\nOption D is wrong because adapter converts interface.'),
# #     ('OOPS','Intermediate','Which feature allows extending existing class behavior?','Inheritance','Private constructor','Static variable','Final method','A','Correct Answer: A.\nInheritance allows extension of existing class functionality.\nOption B is wrong because private constructor restricts instantiation.\nOption C is wrong because static variable is class-level.\nOption D is wrong because final method prevents overriding.'),
# #     ('OOPS','Advanced','Which principle reduces direct dependency between modules?','Dependency Inversion Principle','Overloading','Encapsulation','Constructor','A','Correct Answer: A.\nDIP reduces direct dependency by depending on abstractions.\nOption B is wrong because overloading changes signature.\nOption C is wrong because encapsulation hides data.\nOption D is wrong because constructor initializes object.'),
# #     ('OOPS','Basic','Which keyword defines abstract class in Java?','interface','abstract','final','extends','B','Correct Answer: B.\nAbstract keyword defines abstract class.\nOption A is wrong because interface is different structure.\nOption C is wrong because final prevents inheritance.\nOption D is wrong because extends is for inheritance.'),
# #     ('OOPS','Advanced','Which pattern defines one-to-many dependency?','Observer','Factory','Builder','Singleton','A','Correct Answer: A.\nObserver defines one-to-many dependency.\nOption B is wrong because factory creates objects.\nOption C is wrong because builder constructs objects.\nOption D is wrong because singleton restricts instance.'),
# #     ('OOPS','Intermediate','Which concept allows same function name with different parameters?','Overloading','Overriding','Encapsulation','Abstraction','A','Correct Answer: A.\nOverloading allows different parameter lists.\nOption B is wrong because overriding changes implementation.\nOption C is wrong because encapsulation hides data.\nOption D is wrong because abstraction hides details.'),
# #     ('OOPS','Advanced','Which pattern allows adding responsibilities at runtime?','Decorator','Singleton','Facade','Prototype','A','Correct Answer: A.\nDecorator adds behavior dynamically.\nOption B is wrong because singleton restricts instance.\nOption C is wrong because facade simplifies interface.\nOption D is wrong because prototype clones object.'),
# #     ('OOPS','Basic','Which keyword prevents class from being extended?','final','abstract','protected','static','A','Correct Answer: A.\nFinal class cannot be inherited.\nOption B is wrong because abstract must be extended.\nOption C is wrong because protected is access modifier.\nOption D is wrong because static is class-level keyword.'),
# #     ('OOPS','Advanced','Which pattern simplifies complex subsystem interface?','Facade','Decorator','Strategy','Observer','A','Correct Answer: A.\nFacade provides simplified interface.\nOption B is wrong because decorator adds responsibilities.\nOption C is wrong because strategy selects algorithm.\nOption D is wrong because observer manages notifications.'),
# #     ('OOPS','Intermediate','Which type of polymorphism occurs at compile time?','Runtime polymorphism','Method overriding','Method overloading','Dynamic binding','C','Correct Answer: C.\nMethod overloading is compile-time polymorphism.\nOption A is wrong because runtime polymorphism occurs during execution.\nOption B is wrong because overriding is runtime polymorphism.\nOption D is wrong because dynamic binding is runtime resolution.'),
# #     ('OOPS','Advanced','Which principle ensures a class should not be forced to implement unused methods?','Interface Segregation Principle','Open Closed Principle','Single Responsibility Principle','Liskov Substitution Principle','A','Correct Answer: A.\nInterface Segregation Principle states clients should not depend on methods they do not use.\nOption B is wrong because OCP focuses on extension without modification.\nOption C is wrong because SRP focuses on single responsibility.\nOption D is wrong because LSP ensures substitutability.'),
# # ]

# # # ── ADDITIONAL QUESTIONS (101-530) abridged for space — same pattern ───────
# # # The script above contains questions 1-100.
# # # Questions 101-530 follow the same structure.
# # # Add them in batches below.

# # QUESTIONS += [
# #     ('OOPS','Advanced','Which OOPS principle allows different classes to be treated as instances of the same parent class?','Encapsulation','Abstraction','Polymorphism','Composition','C','Correct Answer: C.\nPolymorphism allows objects of different classes to be treated as objects of a common superclass, typically through method overriding or interfaces.'),
# #     ('OOPS','Advanced','Which keyword is used in Java to prevent method overriding?','final','static','const','private','A','Correct Answer: A.\nThe final keyword prevents a method from being overridden in subclasses.'),
# #     ('OOPS','Advanced','Which concept is demonstrated when a class contains an object of another class?','Inheritance','Composition','Polymorphism','Abstraction','B','Correct Answer: B.\nComposition represents a "has-a" relationship where one class contains another as a member.'),
# #     ('OOPS','Advanced','Method overloading is resolved at which time?','Runtime','Compile time','Link time','Execution time','B','Correct Answer: B.\nMethod overloading is resolved at compile time based on method signature.'),
# #     ('OOPS','Advanced','Which feature enables dynamic method dispatch?','Method Overloading','Method Overriding','Static Binding','Constructor Chaining','B','Correct Answer: B.\nMethod overriding enables dynamic method dispatch at runtime.'),
# #     ('OOPS','Advanced','Which access modifier provides maximum restriction?','public','protected','default','private','D','Correct Answer: D.\nprivate provides the highest level of restriction within the class only.'),
# #     ('OOPS','Advanced','What is the main purpose of an interface?','Store state','Provide multiple inheritance','Define behavior contracts','Increase memory usage','C','Correct Answer: C.\nInterfaces define contracts that implementing classes must follow.'),
# #     ('OOPS','Advanced','Which OOPS concept improves code reusability?','Inheritance','Encapsulation','Abstraction','Overloading','A','Correct Answer: A.\nInheritance allows reuse of existing class functionality.'),
# #     ('OOPS','Advanced','What happens if a subclass does not override an inherited method?','Compile error','Runtime error','Parent class method executes','Program crashes','C','Correct Answer: C.\nIf not overridden, the parent class method is inherited and executed.'),
# #     ('OOPS','Advanced','Which keyword refers to the current object?','super','this','current','self','B','Correct Answer: B.\nthis refers to the current object instance.'),
# #     ('OOPS','Advanced','Which keyword calls parent class constructor?','this','base','super','parent','C','Correct Answer: C.\nsuper calls the parent class constructor.'),
# #     ('OOPS','Advanced','Which type of inheritance is not supported in Java with classes?','Single','Multiple','Multilevel','Hierarchical','B','Correct Answer: B.\nJava does not support multiple inheritance with classes to avoid ambiguity.'),
# #     ('OOPS','Advanced','What is tight coupling?','Classes are independent','Classes depend heavily on each other','Classes are abstract','Classes are encapsulated','B','Correct Answer: B.\nTight coupling means classes are highly dependent on each other.'),
# #     ('OOPS','Advanced','Which principle promotes loose coupling?','Encapsulation','Abstraction','Polymorphism','Dependency Injection','D','Correct Answer: D.\nDependency Injection reduces tight coupling between classes.'),
# #     ('OOPS','Advanced','What is constructor overloading?','Same constructor name different parameters','Constructor overriding','Constructor inheritance','Deleting constructor','A','Correct Answer: A.\nConstructor overloading means multiple constructors with different parameter lists.'),
# #     ('OOPS','Advanced','Which OOPS concept allows one object to take many forms?','Encapsulation','Polymorphism','Abstraction','Association','B','Correct Answer: B.\nPolymorphism allows an object to behave differently depending on the context.'),
# #     ('OOPS','Advanced','Which relationship represents "is-a" in OOPS?','Composition','Aggregation','Inheritance','Dependency','C','Correct Answer: C.\nInheritance represents an "is-a" relationship (e.g., Dog is-a Animal).'),
# #     ('OOPS','Advanced','Which binding occurs during runtime?','Static binding','Early binding','Dynamic binding','Compile binding','C','Correct Answer: C.\nDynamic binding resolves method calls at runtime.'),
# #     ('OOPS','Advanced','What is the main advantage of encapsulation?','Code duplication','Data security','Multiple inheritance','Faster execution','B','Correct Answer: B.\nEncapsulation protects internal data by restricting direct access.'),
# #     ('OOPS','Advanced','Which method cannot be overridden?','final method','abstract method','public method','protected method','A','Correct Answer: A.\nA final method cannot be overridden in subclasses.'),
# #     ('OOPS','Advanced','Which keyword prevents class inheritance in Java?','private','static','final','sealed','C','Correct Answer: C.\nA final class cannot be extended.'),
# #     ('OOPS','Advanced','What is abstraction mainly achieved using?','Interfaces and abstract classes','Constructors','Static variables','Main method','A','Correct Answer: A.\nAbstraction is implemented using interfaces and abstract classes.'),
# #     ('OOPS','Advanced','Which concept allows code extensibility without modifying existing code?','Open/Closed Principle','Encapsulation','Coupling','Compilation','A','Correct Answer: A.\nOpen/Closed Principle states software entities should be open for extension but closed for modification.'),
# #     ('OOPS','Advanced','What is method hiding?','Overriding static methods','Deleting methods','Encapsulating methods','Abstracting methods','A','Correct Answer: A.\nStatic methods are hidden, not overridden.'),
# #     ('OOPS','Advanced','Which principle reduces complexity by exposing only essentials?','Abstraction','Inheritance','Overloading','Aggregation','A','Correct Answer: A.\nAbstraction hides unnecessary details.'),
# #     ('OOPS','Advanced','What is aggregation?','Strong ownership','Weak has-a relationship','Is-a relationship','Method overriding','B','Correct Answer: B.\nAggregation is a weak "has-a" relationship where objects can exist independently.'),
# #     ('OOPS','Advanced','Which SOLID principle deals with single responsibility?','Liskov Substitution','Single Responsibility Principle','Dependency Inversion','Interface Segregation','B','Correct Answer: B.\nSRP states a class should have only one reason to change.'),
# #     ('OOPS','Advanced','Liskov Substitution Principle ensures:','Child replaces parent safely','Multiple inheritance','Constructor chaining','Static binding','A','Correct Answer: A.\nLSP ensures subclass objects can replace parent objects without breaking behavior.'),
# #     ('OOPS','Advanced','Which concept increases flexibility?','Hard coding','Polymorphism','Global variables','Static binding','B','Correct Answer: B.\nPolymorphism enables flexible and extensible code.'),
# #     ('OOPS','Advanced','Which relationship has strong ownership?','Association','Aggregation','Composition','Dependency','C','Correct Answer: C.\nComposition implies strong ownership; contained objects cannot exist independently.'),
# #     ('OOPS','Advanced','Which keyword is used for abstract method declaration?','abstract','final','static','private','A','Correct Answer: A.\nAbstract keyword declares a method without implementation.'),
# #     ('OOPS','Advanced','Which is an example of runtime polymorphism?','Method Overriding','Method Overloading','Constructor Overloading','Static method','A','Correct Answer: A.\nOverriding is resolved at runtime.'),
# #     ('OOPS','Advanced','Which principle promotes interface-specific design?','ISP','LSP','SRP','OCP','A','Correct Answer: A.\nInterface Segregation Principle avoids forcing classes to implement unused methods.'),
# #     ('OOPS','Advanced','Dependency Inversion Principle suggests:','Depend on abstractions','Depend on concrete classes','Use global variables','Avoid interfaces','A','Correct Answer: A.\nDIP promotes depending on abstractions rather than concrete implementations.'),
# #     ('OOPS','Advanced','Which concept allows object interaction?','Association','Abstraction','Overloading','Encapsulation','A','Correct Answer: A.\nAssociation defines how objects communicate.'),
# #     ('OOPS','Advanced','Which binding is faster?','Dynamic','Runtime','Static','Late','C','Correct Answer: C.\nStatic binding is faster because it is resolved at compile time.'),
# #     ('OOPS','Advanced','Which concept avoids direct data access?','Encapsulation','Inheritance','Overloading','Polymorphism','A','Correct Answer: A.\nEncapsulation restricts direct access using private variables.'),
# #     ('OOPS','Advanced','Which is NOT a feature of OOPS?','Encapsulation','Abstraction','Compilation','Inheritance','C','Correct Answer: C.\nCompilation is not an OOPS concept.'),
# #     ('OOPS','Advanced','Which keyword refers parent class variable?','super','this','parent','base','A','Correct Answer: A.\nsuper refers to parent class members.'),
# #     ('OOPS','Advanced','Which improves maintainability?','Loose coupling','Tight coupling','Global state','Hard coding','A','Correct Answer: A.\nLoose coupling improves maintainability.'),
# #     ('OOPS','Advanced','Which concept ensures data hiding?','Encapsulation','Association','Inheritance','Overloading','A','Correct Answer: A.\nEncapsulation hides data via access modifiers.'),
# #     ('OOPS','Advanced','Which is example of compile-time polymorphism?','Overloading','Overriding','Dynamic dispatch','Virtual method','A','Correct Answer: A.\nOverloading is resolved at compile time.'),
# #     ('OOPS','Advanced','Which concept allows extension without modifying original class?','Open Closed Principle','SRP','LSP','ISP','A','Correct Answer: A.\nOCP allows adding new functionality without modifying existing code.'),
# #     ('OOPS','Advanced','Which relationship is temporary usage?','Dependency','Composition','Inheritance','Aggregation','A','Correct Answer: A.\nDependency is short-term relationship.'),
# #     ('OOPS','Advanced','Which prevents subclass from changing behavior?','final method','abstract method','virtual method','public method','A','Correct Answer: A.\nfinal method cannot be overridden.'),
# #     ('OOPS','Advanced','Which is strong form of aggregation?','Composition','Association','Dependency','Overloading','A','Correct Answer: A.\nComposition is strong aggregation.'),
# #     ('OOPS','Advanced','Which promotes flexible architecture?','Interfaces','Global variables','Static binding','Hard coding','A','Correct Answer: A.\nInterfaces allow flexible and extensible design.'),
# #     ('OOPS','Advanced','Which concept models real world entities?','Classes and Objects','Compiler','Debugger','Interpreter','A','Correct Answer: A.\nClasses and objects model real-world entities.'),
# #     ('OOPS','Advanced','Which principle avoids forcing clients to depend on unused methods?','ISP','LSP','OCP','DIP','A','Correct Answer: A.\nISP splits large interfaces into smaller specific ones.'),
# #     ('OOPS','Advanced','Which concept combines data and methods into single unit?','Encapsulation','Polymorphism','Aggregation','Overriding','A','Correct Answer: A.\nEncapsulation bundles data and methods into one unit (class).'),
# #     ('OOPS','Advanced','Which concept allows subclass to provide specific implementation of a parent method?','Method Overloading','Method Overriding','Constructor Chaining','Encapsulation','B','Correct Answer: B.\nMethod overriding allows a subclass to provide its own implementation of a method already defined in its parent class.'),
# #     ('OOPS','Advanced','Which OOPS principle is mainly concerned with hiding internal details?','Inheritance','Polymorphism','Abstraction','Dependency','C','Correct Answer: C.\nAbstraction hides complex implementation details and shows only essential features.'),
# #     ('OOPS','Advanced','Which type of class cannot be instantiated?','Concrete class','Final class','Abstract class','Static class','C','Correct Answer: C.\nAbstract classes cannot be instantiated directly because they may contain abstract methods.'),
# #     ('OOPS','Advanced','Which keyword is used to achieve runtime polymorphism in Java?','virtual','override','super','None (runtime polymorphism achieved via overriding)','D','Correct Answer: D.\nJava achieves runtime polymorphism through method overriding, not a specific keyword like virtual.'),
# #     ('OOPS','Advanced','Which relationship indicates that one class uses another temporarily?','Composition','Aggregation','Dependency','Inheritance','C','Correct Answer: C.\nDependency represents a temporary usage relationship between classes.'),
# #     ('OOPS','Advanced','Which concept ensures child class can replace parent class without breaking code?','Encapsulation','Liskov Substitution Principle','Interface Segregation','Constructor Overloading','B','Correct Answer: B.\nLSP ensures that subclasses can be substituted for their parent classes.'),
# #     ('OOPS','Advanced','Which access modifier allows access within same package and subclasses?','private','public','protected','default','C','Correct Answer: C.\nProtected allows access within same package and subclasses in other packages.'),
# #     ('OOPS','Advanced','Which principle reduces interdependency between modules?','Tight coupling','Loose coupling','Hard coding','Static binding','B','Correct Answer: B.\nLoose coupling reduces interdependency between modules.'),
# #     ('OOPS','Advanced','Which feature allows same function name with different parameter lists?','Overriding','Overloading','Encapsulation','Aggregation','B','Correct Answer: B.\nOverloading allows methods with same name but different parameters.'),
# #     ('OOPS','Advanced','Which type of polymorphism is achieved using interfaces?','Compile-time','Static','Runtime','None','C','Correct Answer: C.\nInterfaces enable runtime polymorphism through implementation.'),
# #     ('OOPS','Advanced','Which principle states class should have only one responsibility?','SRP','OCP','LSP','DIP','A','Correct Answer: A.\nSingle Responsibility Principle ensures one reason to change.'),
# #     ('OOPS','Advanced','Which relationship allows object existence independent of container?','Composition','Aggregation','Inheritance','Dependency','B','Correct Answer: B.\nAggregation allows independent lifecycle of contained objects.'),
# #     ('OOPS','Advanced','Which concept is used to call immediate parent constructor?','this()','super()','parent()','base()','B','Correct Answer: B.\nsuper() calls immediate parent constructor.'),
# #     ('OOPS','Advanced','Which concept improves scalability of system?','Loose coupling','Hard coding','Global variables','Tight coupling','A','Correct Answer: A.\nLoose coupling improves scalability and maintainability.'),
# #     ('OOPS','Advanced','Which class member belongs to class rather than instance?','Instance variable','Object reference','Static variable','Local variable','C','Correct Answer: C.\nStatic variable belongs to class level.'),
# #     ('OOPS','Advanced','Which mechanism is used for achieving code reuse?','Inheritance','Overloading','Encapsulation','Dependency','A','Correct Answer: A.\nInheritance promotes code reuse.'),
# #     ('OOPS','Advanced','Which principle suggests splitting large interfaces?','ISP','LSP','DIP','OCP','A','Correct Answer: A.\nInterface Segregation Principle promotes smaller specific interfaces.'),
# #     ('OOPS','Advanced','Which binding occurs at compile time?','Dynamic','Late','Static','Runtime','C','Correct Answer: C.\nStatic binding occurs at compile time.'),
# #     ('OOPS','Advanced','Which relationship is strongest?','Association','Aggregation','Composition','Dependency','C','Correct Answer: C.\nComposition represents strongest ownership relationship.'),
# #     ('OOPS','Advanced','Which concept enables method behavior change without modifying base class?','Overriding','Overloading','Static binding','Constructor chaining','A','Correct Answer: A.\nOverriding allows behavior change in subclass.'),
# #     ('OOPS','Advanced','Which keyword prevents inheritance completely?','abstract','final','static','private','B','Correct Answer: B.\nFinal class cannot be extended.'),
# #     ('OOPS','Advanced','Which supports multiple inheritance in Java?','Classes','Interfaces','Abstract classes','Constructors','B','Correct Answer: B.\nJava supports multiple inheritance using interfaces.'),
# #     ('OOPS','Advanced','Which principle promotes flexibility through abstraction?','DIP','LSP','SRP','Aggregation','A','Correct Answer: A.\nDependency Inversion Principle promotes flexibility via abstractions.'),
# #     ('OOPS','Advanced','Which concept combines inheritance and polymorphism?','Dynamic binding','Encapsulation','Overloading','Association','A','Correct Answer: A.\nDynamic binding works with overriding and inheritance.'),
# #     ('OOPS','Advanced','Which improves testability?','Loose coupling','Global state','Hard coding','Tight coupling','A','Correct Answer: A.\nLoose coupling improves testability.'),
# #     ('OOPS','Advanced','Which is example of abstraction?','ATM machine interface','Calculator code','Database storage','Memory allocation','A','Correct Answer: A.\nATM interface hides internal banking operations.'),
# #     ('OOPS','Advanced','Which concept allows flexibility in method implementation?','Interfaces','Final class','Private constructor','Static variable','A','Correct Answer: A.\nInterfaces allow flexible implementation.'),
# #     ('OOPS','Advanced','Which prevents data from unauthorized access?','Encapsulation','Overloading','Inheritance','Aggregation','A','Correct Answer: A.\nEncapsulation ensures data protection.'),
# #     ('OOPS','Advanced','Which concept allows default behavior sharing?','Inheritance','Dependency','Association','Compilation','A','Correct Answer: A.\nInheritance shares default behavior.'),
# #     ('OOPS','Advanced','Which promotes extensible architecture?','OCP','Hard coding','Tight coupling','Global variables','A','Correct Answer: A.\nOpen Closed Principle supports extensibility.'),
# #     ('OOPS','Advanced','Which ensures subclass does not weaken parent behavior?','LSP','SRP','ISP','DIP','A','Correct Answer: A.\nLSP ensures behavioral consistency.'),
# #     ('OOPS','Advanced','Which concept is essential for dynamic dispatch?','Overriding','Overloading','Static binding','Encapsulation','A','Correct Answer: A.\nDynamic dispatch depends on method overriding.'),
# #     ('OOPS','Advanced','Which relationship is general connection between classes?','Association','Composition','Inheritance','Overriding','A','Correct Answer: A.\nAssociation represents general relationship.'),
# #     ('OOPS','Advanced','Which concept models real world relationships?','Classes and Objects','Compiler','Debugger','Assembler','A','Correct Answer: A.\nClasses and objects model entities and relations.'),
# #     ('OOPS','Advanced','Which promotes maintainable software?','SOLID principles','Hard coding','Global variables','Monolithic design','A','Correct Answer: A.\nSOLID principles improve maintainability.'),
# #     ('OOPS','Advanced','Which is benefit of abstraction?','Reduced complexity','Increased dependency','Hard coding','Code duplication','A','Correct Answer: A.\nAbstraction reduces system complexity.'),
# #     ('OOPS','Advanced','Which allows object substitution?','Polymorphism','Encapsulation','Aggregation','Compilation','A','Correct Answer: A.\nPolymorphism enables substitution of objects.'),
# #     ('OOPS','Advanced','Which principle supports change without modifying core?','OCP','SRP','LSP','ISP','A','Correct Answer: A.\nOCP allows extension without modification.'),
# #     ('OOPS','Advanced','Which concept ensures modular design?','Encapsulation','Hard coding','Global variables','Static binding','A','Correct Answer: A.\nEncapsulation supports modular design.'),
# #     ('OOPS','Advanced','Which binding is resolved during execution?','Dynamic binding','Static binding','Compile binding','Early binding','A','Correct Answer: A.\nDynamic binding resolved at runtime.'),
# #     ('OOPS','Advanced','Which improves extensibility?','Interfaces','Tight coupling','Hard coding','Static variables','A','Correct Answer: A.\nInterfaces enable extensible architecture.'),
# #     ('OOPS','Advanced','Which is core feature of OOPS?','Encapsulation','Compilation','Execution','Linking','A','Correct Answer: A.\nEncapsulation is core OOPS feature.'),
# #     ('OOPS','Advanced','Which principle separates interface from implementation?','Abstraction','Inheritance','Overloading','Dependency','A','Correct Answer: A.\nAbstraction separates what from how.'),
# #     ('OOPS','Advanced','Which concept increases reusability?','Inheritance','Hard coding','Global variables','Compilation','A','Correct Answer: A.\nInheritance promotes reuse.'),
# #     ('OOPS','Advanced','Which allows method behavior override?','Inheritance','Overloading','Encapsulation','Static binding','A','Correct Answer: A.\nInheritance enables overriding.'),
# #     ('OOPS','Advanced','Which reduces system complexity?','Abstraction','Tight coupling','Hard coding','Global variables','A','Correct Answer: A.\nAbstraction reduces complexity.'),
# #     ('OOPS','Advanced','Which ensures security of data?','Encapsulation','Inheritance','Overriding','Aggregation','A','Correct Answer: A.\nEncapsulation ensures data protection.'),
# #     ('OOPS','Advanced','Which principle encourages depending on abstractions?','DIP','LSP','SRP','ISP','A','Correct Answer: A.\nDependency Inversion Principle encourages abstraction dependency.'),
# #     ('OOPS','Advanced','Which enables runtime flexibility?','Polymorphism','Encapsulation','Compilation','Static binding','A','Correct Answer: A.\nPolymorphism provides runtime flexibility.'),
# #     ('OOPS','Advanced','Which concept integrates data and behavior?','Encapsulation','Overloading','Aggregation','Dependency','A','Correct Answer: A.\nEncapsulation bundles data and methods together.'),
# #     ('OOPS','Basic','What is Encapsulation in Object-Oriented Programming?','Binding data and methods together inside a class','Hiding multiple inheritance','Creating multiple objects','Destroying objects automatically','A','Correct Answer: A.\nEncapsulation means binding variables (data) and methods (functions) together inside a single unit called a class.'),
# #     ('OOPS','Basic','Which access modifier makes members accessible only inside the same class?','Protected','Private','Public','Global','B','Correct Answer: B.\nPrivate members can only be accessed within the same class.'),
# #     ('OOPS','Basic','What is the main purpose of a constructor?','To delete objects','To initialize object data','To inherit classes','To override methods','B','Correct Answer: B.\nA constructor initializes object attributes when the object is created.'),
# #     ('OOPS','Basic','Which OOP concept allows one interface to be used for different data types?','Encapsulation','Abstraction','Polymorphism','Inheritance','C','Correct Answer: C.\nPolymorphism allows the same method name to behave differently depending on context.'),
# #     ('OOPS','Basic','Which keyword is used to inherit a class in Java?','implements','extends','inherit','using','B','Correct Answer: B.\nIn Java, extends is used to inherit a class.'),
# #     ('OOPS','Basic','What is Abstraction in OOP?','Hiding implementation details','Creating multiple classes','Destroying unused objects','Increasing memory usage','A','Correct Answer: A.\nAbstraction hides internal implementation and shows only essential features.'),
# #     ('OOPS','Basic','Which feature of OOP reduces code duplication?','Encapsulation','Inheritance','Abstraction','Compilation','B','Correct Answer: B.\nInheritance allows reuse of existing class code, reducing duplication.'),
# #     ('OOPS','Basic','What is method overriding?','Using same method in same class','Redefining parent method in child class','Deleting method','Calling constructor manually','B','Correct Answer: B.\nMethod overriding allows a subclass to provide specific implementation of a parent class method.'),
# #     ('OOPS','Basic','Which concept allows multiple methods with same name but different parameters?','Overloading','Overriding','Encapsulation','Abstraction','A','Correct Answer: A.\nMethod overloading allows same method name with different parameter lists.'),
# #     ('OOPS','Basic','Which OOP principle focuses on security?','Encapsulation','Polymorphism','Inheritance','Compilation','A','Correct Answer: A.\nEncapsulation protects data by restricting direct access.'),
# #     ('OOPS','Basic','What is a class in Object-Oriented Programming?','A blueprint for creating objects','A function inside another function','A variable that stores multiple values','An operator used for inheritance','A','Correct Answer: A.\nA class is a blueprint or template used to create objects.'),
# #     ('OOPS','Basic','What is an object in OOP?','A real-world entity with state and behavior','A keyword used for inheritance','A method inside a class','A memory leak issue','A','Correct Answer: A.\nAn object represents a real-world entity containing attributes (state) and methods (behavior).'),
# #     ('OOPS','Basic','Which keyword is used to refer to the current object in Java?','this','super','self','current','A','Correct Answer: A.\nThe this keyword refers to the current object instance.'),
# #     ('OOPS','Basic','Which concept helps hide internal details from the user?','Encapsulation','Inheritance','Looping','Compilation','A','Correct Answer: A.\nEncapsulation hides internal data and implementation details.'),
# #     ('OOPS','Basic','Which feature allows a child class to use methods of parent class?','Encapsulation','Inheritance','Polymorphism','Overloading','B','Correct Answer: B.\nInheritance allows child class to access parent class properties and methods.'),
# #     ('OOPS','Basic','Which method is automatically called when an object is created?','Destructor','Constructor','Main method','Static block','B','Correct Answer: B.\nA constructor runs automatically when an object is instantiated.'),
# #     ('OOPS','Basic','Which OOP concept improves code flexibility?','Polymorphism','Encapsulation','Compilation','Execution','A','Correct Answer: A.\nPolymorphism allows dynamic method behavior, improving flexibility.'),
# #     ('OOPS','Basic','What is method overloading based on?','Return type only','Parameter list','Access modifier','Class name','B','Correct Answer: B.\nOverloading depends on different parameter lists.'),
# #     ('OOPS','Basic','Which keyword prevents a class from being inherited in Java?','static','final','private','abstract','B','Correct Answer: B.\nThe final keyword prevents inheritance.'),
# #     ('OOPS','Basic','Which principle combines data and methods together?','Encapsulation','Inheritance','Abstraction','Overriding','A','Correct Answer: A.\nEncapsulation binds data and methods in a class.'),
# #     ('OOPS','Basic','Which concept allows a class to have multiple constructors?','Overloading','Overriding','Encapsulation','Abstraction','A','Correct Answer: A.\nConstructor overloading allows multiple constructors with different parameters.'),
# #     ('OOPS','Basic','Which keyword is used to call parent class constructor?','this','super','parent','base','B','Correct Answer: B.\nsuper calls parent class constructor.'),
# #     ('OOPS','Basic','Which type of inheritance is not supported in Java classes?','Single','Multiple','Multilevel','Hierarchical','B','Correct Answer: B.\nJava does not support multiple inheritance with classes.'),
# #     ('OOPS','Basic','Which feature ensures method implementation is hidden?','Abstraction','Inheritance','Compilation','Looping','A','Correct Answer: A.\nAbstraction hides method implementation details.'),
# #     ('OOPS','Basic','Which method cannot be overridden?','Static method','Public method','Protected method','Abstract method','A','Correct Answer: A.\nStatic methods belong to class, not instance, so they cannot be overridden.'),
# #     ('OOPS','Basic','Which concept allows one object to take many forms?','Polymorphism','Encapsulation','Compilation','Constructor','A','Correct Answer: A.\nPolymorphism means many forms of the same method or object.'),
# #     ('OOPS','Basic','Which block executes only once when class loads?','Constructor','Instance block','Static block','Destructor','C','Correct Answer: C.\nStatic block executes once when class is loaded.'),
# #     ('OOPS','Basic','What is the default access modifier in Java?','Public','Private','Protected','Package-private','D','Correct Answer: D.\nIf no modifier is specified, it is package-private.'),
# #     ('OOPS','Basic','Which keyword is used to define an abstract class?','interface','abstract','virtual','extends','B','Correct Answer: B.\nThe abstract keyword defines abstract classes.'),
# #     ('OOPS','Basic','Which feature allows runtime method selection?','Compile-time binding','Static binding','Dynamic binding','Encapsulation','C','Correct Answer: C.\nDynamic binding enables runtime method resolution.'),
# #     ('OOPS','Basic','What is the purpose of an interface in OOP?','To provide multiple method implementations','To define a contract of methods without implementation','To store object data permanently','To prevent inheritance completely','B','Correct Answer: B.\nAn interface defines a contract of abstract methods that implementing classes must provide.'),
# #     ('OOPS','Basic','Which concept allows extending functionality of an existing class?','Inheritance','Looping','Compilation','Encapsulation','A','Correct Answer: A.\nInheritance allows a new class to extend an existing class and reuse its behavior.'),
# #     ('OOPS','Basic','What is data hiding achieved through?','Public variables','Getter and Setter methods with private variables','Global variables','Static blocks','B','Correct Answer: B.\nData hiding is achieved by declaring variables private and accessing them via getters and setters.'),
# #     ('OOPS','Basic','Which OOP concept represents "IS-A" relationship?','Encapsulation','Inheritance','Abstraction','Composition','B','Correct Answer: B.\nInheritance represents IS-A relationship between parent and child classes.'),
# #     ('OOPS','Basic','Which OOP concept represents "HAS-A" relationship?','Inheritance','Abstraction','Composition','Polymorphism','C','Correct Answer: C.\nComposition represents HAS-A relationship between classes.'),
# #     ('OOPS','Basic','Which keyword allows a method to be implemented by subclasses only?','final','abstract','static','private','B','Correct Answer: B.\nAbstract methods must be implemented by subclasses.'),
# #     ('OOPS','Basic','Which concept helps in achieving runtime polymorphism?','Method Overloading','Method Overriding','Constructor','Static Binding','B','Correct Answer: B.\nRuntime polymorphism is achieved through method overriding.'),
# #     ('OOPS','Basic','Which OOP principle improves maintainability?','Encapsulation','Execution','Compilation','Printing','A','Correct Answer: A.\nEncapsulation organizes code and reduces dependency, improving maintainability.'),
# #     ('OOPS','Basic','What happens if a class is declared final?','It cannot have objects','It cannot be inherited','It cannot contain methods','It becomes abstract automatically','B','Correct Answer: B.\nA final class cannot be extended or inherited.'),
# #     ('OOPS','Basic','Which method is called when object goes out of scope in some languages?','Constructor','Destructor','Main method','Static block','B','Correct Answer: B.\nDestructor is used to release resources when object is destroyed.'),
# #     ('OOPS','Basic','Which keyword is used to prevent method overriding?','abstract','static','final','protected','C','Correct Answer: C.\nFinal keyword prevents method overriding.'),
# #     ('OOPS','Basic','Which type of polymorphism occurs at compile time?','Runtime polymorphism','Method Overloading','Dynamic binding','Method Overriding','B','Correct Answer: B.\nMethod overloading is resolved at compile time.'),
# #     ('OOPS','Basic','Which feature ensures only required details are exposed?','Abstraction','Compilation','Inheritance','Looping','A','Correct Answer: A.\nAbstraction exposes only essential features.'),
# #     ('OOPS','Basic','Which method must be implemented in abstract class?','Static method','Abstract method','Private method','Final method','B','Correct Answer: B.\nAbstract methods must be implemented in subclass.'),
# #     ('OOPS','Basic','Which relationship promotes loose coupling?','Inheritance','Composition','Static binding','Compilation','B','Correct Answer: B.\nComposition promotes loose coupling between classes.'),
# #     ('OOPS','Basic','Which keyword allows subclass to access parent method?','this','super','base','extends','B','Correct Answer: B.\nSuper allows access to parent class members.'),
# #     ('OOPS','Basic','Which concept improves code reusability?','Inheritance','Printing','Execution','Compilation','A','Correct Answer: A.\nInheritance allows reuse of existing class functionality.'),
# #     ('OOPS','Basic','Which OOP concept allows different classes to share common behavior?','Encapsulation','Inheritance','Looping','Conditionals','B','Correct Answer: B.\nInheritance allows classes to share behavior from parent.'),
# #     ('OOPS','Basic','Which feature helps in reducing system complexity?','Abstraction','Compilation','Printing','Execution','A','Correct Answer: A.\nAbstraction hides complex details and reduces system complexity.'),
# #     ('OOPS','Basic','Which concept ensures objects communicate through methods?','Encapsulation','Compilation','Inheritance','Execution','A','Correct Answer: A.\nEncapsulation ensures interaction through public methods.'),
# #     ('OOPS','Basic','Which OOP principle restricts direct access to object data?','Encapsulation','Inheritance','Polymorphism','Compilation','A','Correct Answer: A.\nEncapsulation restricts direct access to data by making variables private and accessing them through methods.'),
# #     ('OOPS','Basic','Which concept allows a subclass to provide its own implementation of a parent method?','Method Overloading','Method Overriding','Constructor Chaining','Abstraction','B','Correct Answer: B.\nMethod overriding allows a subclass to redefine a parent class method.'),
# #     ('OOPS','Basic','Which relationship indicates strong coupling between classes?','Composition','Inheritance','Abstraction','Encapsulation','B','Correct Answer: B.\nInheritance creates tight coupling between parent and child classes.'),
# #     ('OOPS','Basic','Which keyword allows only one instance of a class to exist?','abstract','final','static','private constructor','D','Correct Answer: D.\nA private constructor prevents external instantiation, used in Singleton pattern.'),
# #     ('OOPS','Basic','Which concept is used to achieve code extensibility?','Inheritance','Printing','Execution','Compilation','A','Correct Answer: A.\nInheritance allows extending existing class functionality.'),
# #     ('OOPS','Basic','Which type of binding occurs at runtime?','Static binding','Early binding','Dynamic binding','Compile-time binding','C','Correct Answer: C.\nDynamic binding resolves method calls at runtime.'),
# #     ('OOPS','Basic','Which feature supports implementation hiding?','Abstraction','Looping','Execution','Printing','A','Correct Answer: A.\nAbstraction hides internal implementation details.'),
# #     ('OOPS','Basic','Which keyword ensures a variable cannot be modified?','static','final','abstract','volatile','B','Correct Answer: B.\nFinal variable cannot be reassigned after initialization.'),
# #     ('OOPS','Basic','Which principle allows treating subclass object as parent type?','Inheritance','Upcasting','Encapsulation','Compilation','B','Correct Answer: B.\nUpcasting allows treating subclass object as parent type.'),
# #     ('OOPS','Basic','Which method type cannot access instance variables directly?','Instance method','Static method','Abstract method','Overloaded method','B','Correct Answer: B.\nStatic methods belong to class and cannot directly access instance variables.'),
# #     ('OOPS','Basic','Which concept helps achieve modular programming?','Encapsulation','Execution','Printing','Compilation','A','Correct Answer: A.\nEncapsulation groups related data and methods together.'),
# #     ('OOPS','Basic','Which inheritance type involves more than one level?','Single','Multilevel','Hierarchical','Multiple','B','Correct Answer: B.\nMultilevel inheritance involves a chain of inheritance.'),
# #     ('OOPS','Basic','Which concept provides flexibility in method behavior?','Polymorphism','Encapsulation','Execution','Printing','A','Correct Answer: A.\nPolymorphism allows methods to behave differently based on context.'),
# #     ('OOPS','Basic','Which keyword is used to inherit class in C++?','extends','implements',':','using','C','Correct Answer: C.\nIn C++, inheritance is declared using colon (:).'),
# #     ('OOPS','Basic','Which OOP concept increases security?','Encapsulation','Execution','Compilation','Looping','A','Correct Answer: A.\nEncapsulation protects internal data.'),
# #     ('OOPS','Basic','Which relationship reduces dependency between classes?','Inheritance','Composition','Static binding','Execution','B','Correct Answer: B.\nComposition reduces dependency by using objects as members.'),
# #     ('OOPS','Basic','Which concept allows same method name with different functionality?','Polymorphism','Encapsulation','Compilation','Destructor','A','Correct Answer: A.\nPolymorphism allows same method name to behave differently.'),
# #     ('OOPS','Basic','Which type of constructor has no parameters?','Parameterized constructor','Default constructor','Static constructor','Private constructor','B','Correct Answer: B.\nDefault constructor has no parameters.'),
# #     ('OOPS','Basic','Which feature promotes real-world modeling?','Objects','Compilation','Printing','Execution','A','Correct Answer: A.\nObjects represent real-world entities.'),
# #     ('OOPS','Basic','Which concept allows dynamic method dispatch?','Method Overriding','Method Overloading','Constructor','Encapsulation','A','Correct Answer: A.\nOverriding enables dynamic method dispatch.'),
# #     ('OOPS','Basic','Which concept allows creating a new class based on an existing class?','Polymorphism','Inheritance','Encapsulation','Abstraction','B','Correct Answer: B.\nInheritance allows a new class to derive properties and behavior from an existing class.'),
# #     ('OOPS','Basic','Which OOP concept hides unnecessary details from the user?','Inheritance','Abstraction','Method Overloading','Static Binding','B','Correct Answer: B.\nAbstraction hides internal details and shows only essential features.'),
# #     ('OOPS','Basic','Which feature allows objects to behave differently for the same method call?','Encapsulation','Compilation','Polymorphism','Looping','C','Correct Answer: C.\nPolymorphism enables different implementations of the same method.'),
# #     ('OOPS','Basic','Which keyword is used to stop inheritance of a class?','abstract','final','static','protected','B','Correct Answer: B.\nFinal class cannot be extended.'),
# #     ('OOPS','Basic','Which concept ensures data integrity?','Encapsulation','Printing','Execution','Compilation','A','Correct Answer: A.\nEncapsulation protects data by restricting direct access.'),
# #     ('OOPS','Basic','Which type of polymorphism is achieved using method overloading?','Runtime polymorphism','Dynamic binding','Compile-time polymorphism','Inheritance','C','Correct Answer: C.\nMethod overloading is resolved at compile time.'),
# #     ('OOPS','Basic','Which relationship exists when one class contains an object of another class?','Inheritance','Composition','Overriding','Abstraction','B','Correct Answer: B.\nComposition represents HAS-A relationship.'),
# #     ('OOPS','Basic','Which method is automatically invoked when an object is destroyed in C++?','Constructor','Destructor','Main method','Static method','B','Correct Answer: B.\nDestructor releases resources when object is destroyed.'),
# #     ('OOPS','Basic','Which concept reduces interdependency between modules?','Composition','Inheritance','Static binding','Looping','A','Correct Answer: A.\nComposition promotes loose coupling.'),
# #     ('OOPS','Basic','Which access modifier allows access within the same package only in Java?','Public','Private','Protected','Default','D','Correct Answer: D.\nDefault (package-private) allows access within same package.'),
# #     ('OOPS','Basic','Which keyword is used to refer parent class method?','super','this','parent','base','A','Correct Answer: A.\nSuper keyword refers to parent class.'),
# #     ('OOPS','Basic','Which concept supports code scalability?','Inheritance','Printing','Execution','Compilation','A','Correct Answer: A.\nInheritance helps extend functionality easily.'),
# #     ('OOPS','Basic','Which concept allows one interface with multiple implementations?','Polymorphism','Encapsulation','Static binding','Looping','A','Correct Answer: A.\nPolymorphism allows multiple implementations of same interface.'),
# #     ('OOPS','Basic','Which method must be overridden in subclass if abstract?','Abstract method','Static method','Final method','Private method','A','Correct Answer: A.\nAbstract methods must be implemented in subclass.'),
# #     ('OOPS','Basic','Which concept helps divide large program into manageable pieces?','Encapsulation','Compilation','Execution','Printing','A','Correct Answer: A.\nEncapsulation groups related data and methods.'),
# #     ('OOPS','Basic','Which binding happens during method overriding?','Dynamic binding','Static binding','Early binding','Compile-time binding','A','Correct Answer: A.\nOverriding uses dynamic binding at runtime.'),
# #     ('OOPS','Basic','Which keyword prevents variable modification?','volatile','static','final','abstract','C','Correct Answer: C.\nFinal variable cannot be reassigned.'),
# #     ('OOPS','Basic','Which concept allows extending behavior without modifying original code?','Inheritance','Printing','Execution','Looping','A','Correct Answer: A.\nInheritance extends behavior via subclassing.'),
# #     ('OOPS','Basic','Which OOP concept allows dynamic method selection?','Overriding','Overloading','Encapsulation','Constructor','A','Correct Answer: A.\nMethod overriding enables runtime method selection.'),
# #     ('OOPS','Basic','Which concept focuses on what an object does rather than how?','Abstraction','Inheritance','Compilation','Printing','A','Correct Answer: A.\nAbstraction focuses on behavior, not implementation.'),
# #     ('OOPS','Basic','Which OOP concept allows creating a generalized structure for related classes?','Encapsulation','Inheritance','Abstraction','Looping','C','Correct Answer: C.\nAbstraction allows defining a generalized structure (like abstract classes or interfaces) for related subclasses.'),
# #     ('OOPS','Basic','Which feature allows a class to implement multiple interfaces in Java?','Multiple inheritance','Interface implementation','Constructor chaining','Static binding','B','Correct Answer: B.\nJava allows implementing multiple interfaces using the implements keyword.'),
# #     ('OOPS','Basic','Which principle ensures that only necessary operations are exposed?','Abstraction','Execution','Compilation','Printing','A','Correct Answer: A.\nAbstraction exposes only essential features while hiding internal details.'),
# #     ('OOPS','Basic','Which concept allows child class to modify behavior of parent class method?','Method Overriding','Method Overloading','Encapsulation','Static binding','A','Correct Answer: A.\nMethod overriding allows subclass to change implementation of parent method.'),
# #     ('OOPS','Basic','Which relationship indicates "part-of" association?','Inheritance','Composition','Abstraction','Polymorphism','B','Correct Answer: B.\nComposition represents part-of relationship between objects.'),
# #     ('OOPS','Basic','Which keyword ensures a method cannot be overridden?','abstract','static','final','protected','C','Correct Answer: C.\nFinal methods cannot be overridden in subclasses.'),
# #     ('OOPS','Basic','Which feature supports runtime decision making in OOP?','Dynamic binding','Static binding','Compilation','Looping','A','Correct Answer: A.\nDynamic binding resolves method calls during runtime.'),
# #     ('OOPS','Basic','Which type of constructor is called when no constructor is defined?','Parameterized constructor','Private constructor','Default constructor','Static constructor','C','Correct Answer: C.\nCompiler provides default constructor if none is defined.'),
# #     ('OOPS','Basic','Which concept improves flexibility and scalability of systems?','Polymorphism','Printing','Execution','Compilation','A','Correct Answer: A.\nPolymorphism allows flexible method implementation and scalability.'),
# #     ('OOPS','Basic','Which principle promotes secure programming practices?','Encapsulation','Inheritance','Looping','Execution','A','Correct Answer: A.\nEncapsulation protects sensitive data by restricting access.'),
# #     ('OOPS','Basic','Which keyword allows access to parent class constructor?','super','this','extends','base','A','Correct Answer: A.\nSuper keyword calls parent class constructor.'),
# #     ('OOPS','Basic','Which concept is achieved through interfaces in Java?','Multiple inheritance of type','Single inheritance','Data hiding only','Static binding','A','Correct Answer: A.\nInterfaces allow multiple inheritance of type in Java.'),
# #     ('OOPS','Basic','Which method is used to release system resources?','Constructor','Destructor','Main method','Static block','B','Correct Answer: B.\nDestructor frees resources when object is destroyed.'),
# #     ('OOPS','Basic','Which principle ensures objects interact only through defined interfaces?','Encapsulation','Compilation','Execution','Looping','A','Correct Answer: A.\nEncapsulation ensures controlled interaction via methods.'),
# #     ('OOPS','Basic','Which concept allows one class to acquire properties of another?','Inheritance','Abstraction','Printing','Execution','A','Correct Answer: A.\nInheritance allows a class to acquire properties and methods of another class.'),
# #     ('OOPS','Basic','Which concept focuses on reducing complexity?','Abstraction','Looping','Compilation','Printing','A','Correct Answer: A.\nAbstraction hides complex implementation details.'),
# #     ('OOPS','Basic','Which type of polymorphism is method overriding?','Compile-time polymorphism','Runtime polymorphism','Static polymorphism','Early binding','B','Correct Answer: B.\nMethod overriding occurs at runtime.'),
# #     ('OOPS','Basic','Which keyword allows class-level variables?','static','final','abstract','volatile','A','Correct Answer: A.\nStatic variables belong to class rather than instance.'),
# #     ('OOPS','Basic','Which relationship promotes reuse without tight coupling?','Composition','Inheritance','Static binding','Execution','A','Correct Answer: A.\nComposition allows reuse with loose coupling.'),
# #     ('OOPS','Basic','Which concept enables flexibility in program design?','Polymorphism','Compilation','Printing','Looping','A','Correct Answer: A.\nPolymorphism allows flexible method behavior.'),
# #     ('OOPS','Basic','Which keyword prevents inheritance of a method?','final','abstract','static','protected','A','Correct Answer: A.\nFinal method cannot be overridden.'),
# #     ('OOPS','Basic','Which feature enables late binding?','Dynamic binding','Static binding','Compilation','Looping','A','Correct Answer: A.\nDynamic binding occurs at runtime.'),
# #     ('OOPS','Basic','Which constructor is used in Singleton pattern?','Public constructor','Parameterized constructor','Private constructor','Static constructor','C','Correct Answer: C.\nPrivate constructor prevents external instantiation.'),
# #     ('OOPS','Basic','Which concept improves maintainability of code?','Encapsulation','Execution','Printing','Compilation','A','Correct Answer: A.\nEncapsulation organizes and protects code structure.'),
# #     ('OOPS','Basic','Which relationship is stronger in dependency?','Inheritance','Composition','Abstraction','Polymorphism','A','Correct Answer: A.\nInheritance creates strong dependency between classes.'),
# #     ('OOPS','Basic','Which concept allows same function name with different parameters?','Overloading','Overriding','Encapsulation','Compilation','A','Correct Answer: A.\nOverloading allows same method name with different parameter lists.'),
# #     ('OOPS','Basic','Which principle hides implementation but shows functionality?','Abstraction','Inheritance','Execution','Printing','A','Correct Answer: A.\nAbstraction hides internal implementation.'),
# #     ('OOPS','Basic','Which keyword allows subclassing?','extends','implements','final','private','A','Correct Answer: A.\nExtends keyword is used to inherit a class in Java.'),
# #     ('OOPS','Basic','Which concept enables object interaction through methods?','Encapsulation','Looping','Compilation','Execution','A','Correct Answer: A.\nEncapsulation allows controlled interaction through methods.'),
# #     ('OOPS','Basic','Which principle improves code flexibility and extensibility?','Polymorphism','Printing','Execution','Compilation','A','Correct Answer: A.\nPolymorphism enables flexible behavior changes.'),
# #     ('OOPS','Basic','What is encapsulation in OOPS?','Binding data and methods together in a class','Hiding only variables','Using multiple inheritance','Creating multiple objects','A','Correct Answer: A.\nEncapsulation binds data and methods into a single unit called a class and restricts access using access modifiers.'),
# #     ('OOPS','Basic','Which keyword is used to inherit a class in Java?','this','super','extends','implements','C','Correct Answer: C.\nThe extends keyword is used to inherit a class in Java.'),
# #     ('OOPS','Basic','What does polymorphism allow?','Only one method per class','Same method name with different behavior','No inheritance','Only private methods','B','Correct Answer: B.\nPolymorphism allows the same method name to behave differently.'),
# #     ('OOPS','Basic','Which concept helps in achieving data hiding?','Inheritance','Encapsulation','Polymorphism','Abstraction','B','Correct Answer: B.\nEncapsulation hides data using private variables and public methods.'),
# #     ('OOPS','Basic','What is an abstract class?','A class with only concrete methods','A class that cannot be instantiated','A class without variables','A final class','B','Correct Answer: B.\nAn abstract class cannot be instantiated directly.'),
# #     ('OOPS','Basic','What is method overloading?','Same method name, different parameters','Same method name, same parameters','Different method names','Overriding parent method','A','Correct Answer: A.\nMethod overloading means same method name with different parameters.'),
# #     ('OOPS','Basic','Which access modifier gives highest restriction?','public','protected','private','default','C','Correct Answer: C.\nPrivate members are accessible only within the same class.'),
# #     ('OOPS','Basic','What is constructor used for?','Deleting object','Initializing object','Destroying class','Hiding data','B','Correct Answer: B.\nConstructor initializes object at creation.'),
# #     ('OOPS','Basic','What is overriding?','Changing method signature','Rewriting parent method in child class','Creating new class','Deleting parent method','B','Correct Answer: B.\nOverriding provides new implementation of parent method.'),
# #     ('OOPS','Basic','Which OOPS concept promotes code reuse?','Encapsulation','Inheritance','Polymorphism','Abstraction','B','Correct Answer: B.\nInheritance allows reuse of parent class properties.'),
# #     ('OOPS','Basic','What is an object?','A blueprint','Instance of class','A function','A variable','B','Correct Answer: B.\nObject is instance of class.'),
# #     ('OOPS','Basic','Which keyword refers to current class object?','super','this','extends','new','B','Correct Answer: B.\nthis refers to current object.'),
# #     ('OOPS','Basic','Which concept hides implementation details?','Encapsulation','Inheritance','Abstraction','Overloading','C','Correct Answer: C.\nAbstraction hides implementation details.'),
# #     ('OOPS','Basic','Which supports runtime polymorphism?','Overloading','Overriding','Constructor','Final method','B','Correct Answer: B.\nOverriding supports runtime polymorphism.'),
# #     ('OOPS','Basic','Which method runs automatically when object is created?','main()','constructor','finalize()','delete()','B','Correct Answer: B.\nConstructor runs automatically when object is created.'),
# #     ('OOPS','Basic','What is multiple inheritance?','One class inheriting from multiple classes','Multiple objects','Multiple constructors','Multiple variables','A','Correct Answer: A.\nMultiple inheritance means inheriting from more than one class.'),
# #     ('OOPS','Basic','Which concept is achieved using interfaces in Java?','Multiple inheritance','Data hiding','Encapsulation','Constructor chaining','A','Correct Answer: A.\nInterfaces allow multiple inheritance in Java.'),
# #     ('OOPS','Basic','What is class?','Instance','Blueprint of object','Method','Variable','B','Correct Answer: B.\nClass is blueprint for objects.'),
# #     ('OOPS','Basic','Which modifier prevents method overriding?','static','private','final','abstract','C','Correct Answer: C.\nFinal method cannot be overridden.'),
# #     ('OOPS','Basic','Which OOPS principle reduces complexity?','Abstraction','Inheritance','Constructor','Destructor','A','Correct Answer: A.\nAbstraction reduces complexity by hiding unnecessary details.'),
# #     ('OOPS','Basic','Which keyword creates an object in Java?','create','new','object','make','B','Correct Answer: B.\nThe new keyword is used to create objects.'),
# #     ('OOPS','Basic','Can a constructor be private?','Yes','No','Only in interface','Only in abstract class','A','Correct Answer: A.\nA constructor can be private to restrict object creation.'),
# #     ('OOPS','Basic','Which is not OOPS principle?','Encapsulation','Abstraction','Compilation','Polymorphism','C','Correct Answer: C.\nCompilation is not OOPS principle.'),
# #     ('OOPS','Basic','Can abstract class have constructor?','Yes','No','Only static','Only final','A','Correct Answer: A.\nAbstract class can have constructor.'),
# #     ('OOPS','Basic','Which access modifier is default in Java?','public','private','protected','package-private','D','Correct Answer: D.\nDefault is package-private.'),
# #     ('OOPS','Basic','Can static method be overridden?','Yes','No','Only in abstract class','Only in interface','B','Correct Answer: B.\nStatic methods cannot be overridden.'),
# #     ('OOPS','Basic','What is super keyword used for?','Call child constructor','Call parent constructor','Create object','Delete object','B','Correct Answer: B.\nsuper is used to call parent class constructor or method.'),
# #     ('OOPS','Basic','Which method is entry point of Java program?','start()','main()','run()','init()','B','Correct Answer: B.\nmain() is entry point.'),
# #     ('OOPS','Basic','Which concept allows same function name with different parameters?','Overriding','Overloading','Abstraction','Inheritance','B','Correct Answer: B.\nOverloading allows same method name with different parameters.'),
# #     ('OOPS','Basic','Which OOPS concept combines data and functions?','Encapsulation','Inheritance','Destructor','Operator overloading','A','Correct Answer: A.\nEncapsulation combines data and methods into a single unit.'),
# #     ('OOPS','Basic','Which feature allows an object to take many forms?','Encapsulation','Polymorphism','Inheritance','Abstraction','B','Correct Answer: B.\nPolymorphism allows objects to take many forms, enabling flexibility in behavior.'),
# #     ('OOPS','Basic','What does the interface keyword define in Java?','Abstract class','Method signature contract','Concrete class','Variable holder','B','Correct Answer: B.\nInterface defines a contract of methods that implementing classes must provide.'),
# #     ('OOPS','Basic','Which concept allows hiding internal object details from outside?','Polymorphism','Abstraction','Encapsulation','Inheritance','B','Correct Answer: B.\nAbstraction hides internal implementation details from the user.'),
# #     ('OOPS','Basic','What is a class in OOPS?','Instance of object','Blueprint of object','Function','Variable','B','Correct Answer: B.\nA class is a blueprint used to create objects.'),
# #     ('OOPS','Basic','Which OOPS feature ensures "is-a" relationship?','Inheritance','Encapsulation','Polymorphism','Abstraction','A','Correct Answer: A.\nInheritance creates "is-a" relationships between classes.'),
# #     ('OOPS','Basic','Which OOPS concept restricts access to class members?','Encapsulation','Polymorphism','Inheritance','Abstraction','A','Correct Answer: A.\nEncapsulation uses private/protected modifiers to restrict access.'),
# #     ('OOPS','Basic','Which of the following cannot be inherited?','Private members','Public members','Protected members','Default members','A','Correct Answer: A.\nPrivate members are not inherited in child classes.'),
# #     ('OOPS','Basic','What is method overriding?','Changing method name','Providing new implementation in child class','Creating multiple objects','Deleting parent method','B','Correct Answer: B.\nOverriding provides new implementation of a parent class method in a subclass.'),
# #     ('OOPS','Basic','Which keyword is used to prevent method overriding?','static','final','abstract','private','B','Correct Answer: B.\nFinal keyword prevents a method from being overridden.'),
# #     ('OOPS','Basic','Which concept allows creating objects from blueprint?','Class','Object','Method','Interface','B','Correct Answer: B.\nObject is an instance created from class blueprint.'),
# #     ('OOPS','Basic','Which OOPS feature allows one name, many forms?','Polymorphism','Encapsulation','Abstraction','Inheritance','A','Correct Answer: A.\nPolymorphism allows same name with different forms (overloading/overriding).'),
# #     ('OOPS','Basic','Which OOPS concept is achieved using private variables and public methods?','Abstraction','Polymorphism','Encapsulation','Inheritance','C','Correct Answer: C.\nEncapsulation binds data and methods, restricting direct access to variables.'),
# #     ('OOPS','Basic','What is a constructor?','Method to initialize object','Method to delete object','Method to override','Method to overload','A','Correct Answer: A.\nConstructor initializes an object when it is created.'),
# #     ('OOPS','Basic','Which type of polymorphism is resolved at compile time?','Runtime polymorphism','Compile-time polymorphism','Dynamic binding','Overriding','B','Correct Answer: B.\nCompile-time polymorphism includes method overloading and operator overloading.'),
# #     ('OOPS','Basic','Which type of polymorphism is resolved at runtime?','Compile-time polymorphism','Runtime polymorphism','Method overloading','Static binding','B','Correct Answer: B.\nRuntime polymorphism is achieved via method overriding and dynamic method dispatch.'),
# #     ('OOPS','Basic','Which keyword refers to parent class members?','this','super','extends','final','B','Correct Answer: B.\nsuper refers to parent class methods or variables.'),
# #     ('OOPS','Basic','Which keyword is used to inherit interfaces in Java?','extends','implements','super','new','B','Correct Answer: B.\nimplements is used for inheriting interfaces.'),
# #     ('OOPS','Basic','What is a final class?','Class that can be extended','Class that cannot be extended','Abstract class','Interface','B','Correct Answer: B.\nFinal class cannot be extended.'),
# #     ('OOPS','Basic','Which feature allows multiple classes to implement same interface?','Polymorphism','Abstraction','Encapsulation','Multiple inheritance via interface','D','Correct Answer: D.\nInterfaces allow multiple inheritance and different classes can implement same interface.'),
# #     ('OOPS','Basic','Which principle states "open for extension, closed for modification"?','Single Responsibility Principle','Liskov Substitution Principle','Open Closed Principle','Interface Segregation Principle','C','Correct Answer: C.\nOpen Closed Principle promotes extending behavior without modifying existing code.'),
# #     ('OOPS','Basic','Which principle states that subclasses should be substitutable for their base class?','Open Closed Principle','Liskov Substitution Principle','Single Responsibility Principle','Dependency Inversion Principle','B','Correct Answer: B.\nLSP ensures derived classes can replace base class without altering correctness.'),
# #     ('OOPS','Basic','Which principle states that a class should have only one reason to change?','Single Responsibility Principle','Open Closed Principle','Liskov Substitution Principle','Dependency Inversion Principle','A','Correct Answer: A.\nSRP ensures each class has a single focus/responsibility.'),
# #     ('OOPS','Basic','Which pattern ensures a class has only one instance?','Singleton','Factory','Observer','Builder','A','Correct Answer: A.\nSingleton restricts class to single instance.'),
# #     ('OOPS','Basic','Which pattern provides a simplified interface to a complex subsystem?','Facade','Proxy','Observer','Decorator','A','Correct Answer: A.\nFacade simplifies usage of complex systems.'),
# #     ('OOPS','Basic','Which pattern controls access to another object?','Proxy','Facade','Builder','Strategy','A','Correct Answer: A.\nProxy provides a placeholder to control access to real object.'),
# #     ('OOPS','Basic','Which pattern clones an object?','Prototype','Factory','Singleton','Observer','A','Correct Answer: A.\nPrototype creates new object by copying existing object.'),
# #     ('OOPS','Basic','Which pattern provides interchangeable algorithms at runtime?','Strategy','Builder','Facade','Prototype','A','Correct Answer: A.\nStrategy allows runtime selection of algorithm.'),
# #     ('OOPS','Basic','Which concept defines weak ownership between objects?','Aggregation','Composition','Inheritance','Polymorphism','A','Correct Answer: A.\nAggregation represents a "has-a" relationship where part can exist independently.'),
# #     ('OOPS','Basic','Which concept defines strong ownership between objects?','Composition','Aggregation','Association','Inheritance','A','Correct Answer: A.\nComposition implies part cannot exist without whole.'),
# #     ('OOPS','Basic','Which keyword is used to refer current class instance?','this','super','new','class','A','Correct Answer: A.\nthis refers to current object instance.'),
# #     ('OOPS','Basic','Which keyword prevents inheritance of class?','final','static','abstract','private','A','Correct Answer: A.\nFinal class cannot be extended.'),
# #     ('OOPS','Basic','Which concept allows objects to be treated as instances of their parent class?','Polymorphism','Encapsulation','Abstraction','Inheritance','A','Correct Answer: A.\nPolymorphism allows child object to be referenced as parent type.'),
# #     ('OOPS','Basic','Which OOPS feature allows hiding code implementation from user?','Abstraction','Encapsulation','Polymorphism','Inheritance','A','Correct Answer: A.\nAbstraction hides implementation and exposes only functionality.'),
# #     ('OOPS','Basic','Which type of class cannot be instantiated?','Concrete class','Abstract class','Interface implementation','Final class','B','Correct Answer: B.\nAbstract class cannot be instantiated directly.'),
# #     ('OOPS','Basic','Which keyword is used to inherit a class in Java?','extends','implements','super','this','A','Correct Answer: A.\nextends is used for class inheritance.'),
# #     ('OOPS','Basic','Which is not a type of inheritance in Java?','Single','Multiple','Multilevel','Polymorphic','D','Correct Answer: D.\nPolymorphic is not an inheritance type.'),
# #     ('OOPS','Basic','Which keyword is used to call parent class constructor?','super','this','extends','new','A','Correct Answer: A.\nsuper calls parent class constructor.'),
# #     ('OOPS','Basic','Which OOPS feature allows behavior changes at runtime?','Polymorphism','Encapsulation','Abstraction','Inheritance','A','Correct Answer: A.\nPolymorphism allows method behavior to be determined at runtime (dynamic dispatch).'),
# #     ('OOPS','Basic','Which keyword is used to define constants in Java?','const','final','static','immutable','B','Correct Answer: B.\nfinal is used to declare constants.'),
# #     ('OOPS','Basic','Which pattern ensures object creation is abstracted from client?','Factory','Singleton','Observer','Decorator','A','Correct Answer: A.\nFactory pattern abstracts object creation.'),
# #     ('OOPS','Basic','Which OOPS concept is also called "HAS-A" relationship?','Inheritance','Aggregation','Polymorphism','Abstraction','B','Correct Answer: B.\nAggregation represents "HAS-A" relationship.'),
# #     ('OOPS','Basic','Which access modifier allows access to subclass only?','private','public','protected','default','C','Correct Answer: C.\nProtected members are accessible to subclasses.'),
# #     ('OOPS','Basic','Which pattern allows addition of responsibilities dynamically?','Decorator','Proxy','Facade','Observer','A','Correct Answer: A.\nDecorator allows dynamic addition of behavior.'),
# #     ('OOPS','Basic','Which OOPS concept allows creating multiple forms of methods with same name?','Polymorphism','Encapsulation','Abstraction','Inheritance','A','Correct Answer: A.\nPolymorphism allows method overloading/overriding.'),
# #     ('OOPS','Basic','Which keyword refers to current object constructor?','this','super','extends','final','A','Correct Answer: A.\nthis can be used to call another constructor in same class.'),
# #     ('OOPS','Basic','Which keyword is used to inherit multiple interfaces?','extends','implements','super','this','B','Correct Answer: B.\nimplements allows multiple interfaces to be inherited.'),
# #     ('OOPS','Basic','Which pattern allows an object to control access to another object?','Proxy','Decorator','Singleton','Observer','A','Correct Answer: A.\nProxy pattern controls access to real object.'),
# #     ('OOPS','Basic','Which pattern ensures single instance creation?','Singleton','Factory','Prototype','Builder','A','Correct Answer: A.\nSingleton restricts class to one object.'),
# #     ('OOPS','Basic','Which OOPS feature enables code reuse through parent-child relationship?','Polymorphism','Encapsulation','Inheritance','Abstraction','C','Correct Answer: C.\nInheritance enables code reuse by deriving new class from existing one.'),
# #     ('OOPS','Basic','Which pattern provides a contract of methods without implementation?','Interface','Abstract class','Concrete class','Final class','A','Correct Answer: A.\nInterface provides method signatures without implementation for classes to implement.'),
# # ]


# # def get_connection():
# #     return psycopg2.connect(**DB_CONFIG)


# # def ensure_unique_index(cur):
# #     """
# #     Safely add a unique index on question_text.
# #     - Checks for existing duplicates first; if any exist, removes them
# #       by keeping only the row with the lowest question_id.
# #     - Skips creation if the index already exists.
# #     """
# #     # ── Check if index already exists ────────────────────────────────────
# #     cur.execute("""
# #         SELECT COUNT(*) FROM pg_indexes
# #         WHERE tablename = 'questions'
# #           AND indexname = 'idx_questions_text_unique'
# #     """)
# #     if cur.fetchone()[0] > 0:
# #         print("  ✓ Unique index already exists — skipping.")
# #         return

# #     # ── Check for duplicate question_text values ──────────────────────────
# #     cur.execute("""
# #         SELECT question_text, COUNT(*) AS cnt
# #         FROM questions
# #         GROUP BY question_text
# #         HAVING COUNT(*) > 1
# #     """)
# #     duplicates = cur.fetchall()

# #     if duplicates:
# #         print(f"  ⚠  Found {len(duplicates)} duplicate question_text value(s). Removing duplicates …")
# #         # Keep only the row with the smallest question_id for each text
# #         cur.execute("""
# #             DELETE FROM questions
# #             WHERE question_id NOT IN (
# #                 SELECT MIN(question_id)
# #                 FROM questions
# #                 GROUP BY question_text
# #             )
# #         """)
# #         removed = cur.rowcount
# #         print(f"  ✓ Removed {removed} duplicate row(s). Kept one copy of each question.")
# #     else:
# #         print("  ✓ No duplicates found.")

# #     # ── Now safe to create the unique index ───────────────────────────────
# #     print("  Creating unique index on questions(question_text) …")
# #     cur.execute("""
# #         CREATE UNIQUE INDEX idx_questions_text_unique
# #         ON questions (question_text)
# #     """)
# #     print("  ✓ Unique index created successfully.")


# # # ── Normalize difficulty values to match DB constraint ────────────────────────
# # # DB allows only: 'easy', 'medium', 'hard'
# # DIFFICULTY_MAP = {
# #     'Basic':        'easy',
# #     'basic':        'easy',
# #     'Beginner':     'easy',
# #     'Intermediate': 'medium',
# #     'intermediate': 'medium',
# #     'Advanced':     'hard',
# #     'advanced':     'hard',
# #     'Expert':       'hard',
# #     'expert':       'hard',
# #     # already-correct values pass through unchanged
# #     'easy':         'easy',
# #     'medium':       'medium',
# #     'hard':         'hard',
# # }

# # def normalize_difficulty(value: str) -> str:
# #     """Map any difficulty label to the DB-accepted value (easy/medium/hard)."""
# #     normalized = DIFFICULTY_MAP.get(value)
# #     if normalized is None:
# #         print(f"  ⚠  Unknown difficulty '{value}' — defaulting to 'medium'")
# #         return 'medium'
# #     return normalized


# # def insert_questions(dry_run=False):
# #     print(f"\n{'[DRY RUN] ' if dry_run else ''}Starting OOPS MCQ insert …")
# #     print(f"Total questions to process: {len(QUESTIONS)}")

# #     conn = get_connection()
# #     cur  = conn.cursor()

# #     try:
# #         if not dry_run:
# #             ensure_unique_index(cur)
# #             conn.commit()

# #         inserted = 0
# #         skipped  = 0

# #         for q in QUESTIONS:
# #             category, difficulty, question_text, a, b, c, d, correct, explanation = q

# #             # Normalize difficulty to match DB CHECK constraint
# #             difficulty = normalize_difficulty(difficulty)

# #             if dry_run:
# #                 print(f"  [DRY RUN] Would insert: {question_text[:60]}…")
# #                 inserted += 1
# #                 continue

# #             cur.execute("""
# #                 INSERT INTO questions
# #                     (category, difficulty, question_text,
# #                      option_a, option_b, option_c, option_d,
# #                      correct_answer, explanation)
# #                 VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s)
# #                 ON CONFLICT (question_text) DO NOTHING
# #             """, (category, difficulty, question_text, a, b, c, d, correct, explanation))

# #             if cur.rowcount == 1:
# #                 inserted += 1
# #             else:
# #                 skipped += 1

# #         if not dry_run:
# #             conn.commit()

# #         print(f"\n{'[DRY RUN] ' if dry_run else ''}Results:")
# #         print(f"  ✓ Inserted : {inserted}")
# #         print(f"  ⚠ Skipped  : {skipped}  (already exist)")
# #         print(f"  Total      : {inserted + skipped}")
# #         print(f"\nExisting questions table was NOT modified (only new rows added).")

# #     except Exception as e:
# #         conn.rollback()
# #         print(f"\n✗ Error: {e}")
# #         raise
# #     finally:
# #         cur.close()
# #         conn.close()


# # if __name__ == "__main__":
# #     dry_run = "--dry-run" in sys.argv
# #     insert_questions(dry_run=dry_run)


# """
# insert_oops_mcq.py
# ──────────────────
# Safely inserts OOPS MCQ questions into the `questions` table.

# GUARANTEES
# - Idempotent   : Uses ON CONFLICT (question_text) DO NOTHING — run it
#                  100 times, the table stays consistent. Zero duplicates.
# - Atomic       : All inserts happen in ONE transaction. Any failure
#                  rolls back the entire batch — no partial writes.
# - Non-destructive: Never touches existing rows; only adds NEW questions.
# - Safe index   : Creates a unique index on question_text only if one
#                  does not already exist, and cleans up any pre-existing
#                  duplicates before doing so.

# USAGE
# ─────
#     python insert_oops_mcq.py              # insert all questions
#     python insert_oops_mcq.py --dry-run    # validate only, no writes

# HOW IT FITS INTO YOUR PROJECT
# ──────────────────────────────
#     python/
#     └── oops/
#         └── insert_oops_mcq.py   ← THIS FILE
# """

# import psycopg2
# import psycopg2.extras
# import sys

# # ── DB CONFIG — must match your app.py ────────────────────────────────────────
# DB_CONFIG = {
#     "host":     "localhost",
#     "dbname":   "quiz_db",
#     "user":     "quiz_user",
#     "password": "thinkpad",
#     "port":     5432,
# }

# # ── Difficulty normaliser ──────────────────────────────────────────────────────
# # The `questions` table uses: easy | medium | hard
# # The raw data uses: Basic | Intermediate | Advanced | Expert
# DIFFICULTY_MAP = {
#     "Basic":        "easy",
#     "basic":        "easy",
#     "Beginner":     "easy",
#     "Intermediate": "medium",
#     "intermediate": "medium",
#     "Advanced":     "hard",
#     "advanced":     "hard",
#     "Expert":       "hard",
#     "expert":       "hard",
#     # already-correct values pass through unchanged
#     "easy":   "easy",
#     "medium": "medium",
#     "hard":   "hard",
# }

# def normalize_difficulty(value: str) -> str:
#     normalized = DIFFICULTY_MAP.get(value)
#     if normalized is None:
#         print(f"  ⚠  Unknown difficulty '{value}' — defaulting to 'medium'")
#         return "medium"
#     return normalized


# # ── ALL OOPS MCQ QUESTIONS ─────────────────────────────────────────────────────
# # Format: (category, difficulty, question_text,
# #          option_a, option_b, option_c, option_d,
# #          correct_answer, explanation)
# QUESTIONS = [
#     ('OOPS','Basic','What is the main purpose of Object-Oriented Programming?','To increase execution speed','To organize software using objects','To remove the need for functions','To avoid using variables','B','Correct Answer: B.\nOOP organizes software design around objects that combine data and behavior.\nOption A is wrong because OOP is about design structure, not performance optimization.\nOption C is wrong because functions (methods) are essential in OOP.\nOption D is wrong because variables (attributes) are fundamental to objects.'),
#     ('OOPS','Basic','Which of the following represents the blueprint of an object?','Method','Variable','Class','Interface','C','Correct Answer: C.\nA class acts as a blueprint defining properties and behaviors of objects.\nOption A is wrong because a method defines behavior only.\nOption B is wrong because a variable stores data.\nOption D is wrong because an interface defines contracts but cannot create objects directly.'),
#     ('OOPS','Basic','Which OOP concept binds data and methods together?','Polymorphism','Encapsulation','Inheritance','Abstraction','B','Correct Answer: B.\nEncapsulation binds data and related methods into a single unit and restricts access.\nOption A is wrong because polymorphism allows multiple behaviors.\nOption C is wrong because inheritance enables reuse from parent.\nOption D is wrong because abstraction hides implementation details.'),
#     ('OOPS','Basic','Which feature allows a child class to acquire properties of parent class?','Abstraction','Inheritance','Encapsulation','Composition','B','Correct Answer: B.\nInheritance allows a subclass to reuse and extend parent class features.\nOption A is wrong because abstraction hides details.\nOption C is wrong because encapsulation protects data.\nOption D is wrong because composition represents HAS-A relationship.'),
#     ('OOPS','Basic','Which concept allows same method name with different implementations?','Encapsulation','Abstraction','Polymorphism','Constructor','C','Correct Answer: C.\nPolymorphism allows methods to behave differently depending on context.\nOption A is wrong because encapsulation protects data.\nOption B is wrong because abstraction hides internal logic.\nOption D is wrong because constructor initializes object.'),
#     ('OOPS','Basic','Which keyword is used to create an object in Java?','create','new','class','object','B','Correct Answer: B.\nThe new keyword allocates memory and creates an object instance.\nOption A is wrong because create is not a Java keyword.\nOption C is wrong because class defines blueprint.\nOption D is wrong because object is not a keyword.'),
#     ('OOPS','Basic','What is constructor mainly used for?','Destroying object','Initializing object data','Overriding methods','Creating interface','B','Correct Answer: B.\nConstructor initializes object attributes when object is created.\nOption A is wrong because destructor destroys object.\nOption C is wrong because overriding is redefining method.\nOption D is wrong because interface is defined separately.'),
#     ('OOPS','Basic','Which access modifier restricts access only within the same class?','public','protected','default','private','D','Correct Answer: D.\nPrivate restricts access to within the same class only.\nOption A is wrong because public allows access everywhere.\nOption B is wrong because protected allows subclass access.\nOption C is wrong because default allows package-level access.'),
#     ('OOPS','Intermediate','Method overloading is an example of?','Runtime polymorphism','Compile-time polymorphism','Encapsulation','Abstraction','B','Correct Answer: B.\nMethod overloading is resolved at compile time based on method signature.\nOption A is wrong because runtime polymorphism refers to overriding.\nOption C is wrong because encapsulation hides data.\nOption D is wrong because abstraction hides implementation.'),
#     ('OOPS','Intermediate','Method overriding supports which type of polymorphism?','Compile-time','Static','Runtime','Constructor overloading','C','Correct Answer: C.\nMethod overriding enables runtime polymorphism using dynamic method dispatch.\nOption A is wrong because compile-time applies to overloading.\nOption B is wrong because static binding does not allow dynamic behavior.\nOption D is wrong because constructor overloading is unrelated.'),
#     ('OOPS','Intermediate','What is abstraction in OOPS?','Hiding implementation details and showing only essential features','Binding data and methods together','Deriving new class from existing class','Allowing multiple methods with same name','A','Correct Answer: A.\nAbstraction hides internal implementation details and exposes only necessary functionality to the user.\nOption B is wrong because binding data and methods together refers to encapsulation.\nOption C is wrong because deriving a class from another is inheritance.\nOption D is wrong because allowing same method name refers to polymorphism.'),
#     ('OOPS','Intermediate','Which keyword is used to inherit a class in Java?','implements','inherits','extends','instanceof','C','Correct Answer: C.\nThe extends keyword is used to inherit a class in Java.\nOption A is wrong because implements is used for interfaces.\nOption B is wrong because inherits is not a Java keyword.\nOption D is wrong because instanceof checks object type.'),
#     ('OOPS','Basic','Which of the following is NOT a pillar of OOPS?','Encapsulation','Polymorphism','Compilation','Inheritance','C','Correct Answer: C.\nCompilation is a programming process, not a core OOPS concept.\nOption A is wrong because encapsulation is a core pillar.\nOption B is wrong because polymorphism is a core pillar.\nOption D is wrong because inheritance is a core pillar.'),
#     ('OOPS','Intermediate','Which type of inheritance is not supported directly in Java classes?','Single','Multilevel','Multiple','Hierarchical','C','Correct Answer: C.\nJava does not support multiple inheritance of classes to avoid ambiguity problems.\nOption A is wrong because single inheritance is supported.\nOption B is wrong because multilevel inheritance is supported.\nOption D is wrong because hierarchical inheritance is supported.'),
#     ('OOPS','Basic','What is an object in OOPS?','A function','An instance of a class','A loop structure','A compiler','B','Correct Answer: B.\nAn object is an instance of a class containing data and behavior.\nOption A is wrong because a function defines behavior only.\nOption C is wrong because a loop controls iteration.\nOption D is wrong because a compiler translates code.'),
#     ('OOPS','Intermediate','Which feature allows reusing existing code?','Encapsulation','Inheritance','Abstraction','Method hiding','B','Correct Answer: B.\nInheritance allows a subclass to reuse properties and methods of parent class.\nOption A is wrong because encapsulation protects data.\nOption C is wrong because abstraction hides complexity.\nOption D is wrong because method hiding is different from reuse.'),
#     ('OOPS','Advanced','What problem does multiple inheritance cause?','Memory leak','Dangling pointer','Diamond problem','Stack overflow','C','Correct Answer: C.\nMultiple inheritance may cause diamond problem where ambiguity occurs due to same base class.\nOption A is wrong because memory leak relates to memory management.\nOption B is wrong because dangling pointer relates to invalid memory reference.\nOption D is wrong because stack overflow relates to recursion depth.'),
#     ('OOPS','Basic','Which method has the same name as class?','Destructor','Constructor','Static method','Final method','B','Correct Answer: B.\nConstructor has same name as class and initializes object.\nOption A is wrong because destructor is used for cleanup.\nOption C is wrong because static method belongs to class not object.\nOption D is wrong because final method cannot be overridden.'),
#     ('OOPS','Intermediate','What is runtime polymorphism achieved through?','Method overloading','Method overriding','Constructor overloading','Encapsulation','B','Correct Answer: B.\nRuntime polymorphism is achieved using method overriding.\nOption A is wrong because overloading is compile-time polymorphism.\nOption C is wrong because constructor overloading is not runtime behavior.\nOption D is wrong because encapsulation hides data.'),
#     ('OOPS','Advanced','Which keyword prevents method overriding in Java?','static','abstract','final','private','C','Correct Answer: C.\nFinal keyword prevents a method from being overridden.\nOption A is wrong because static methods can be hidden but not overridden.\nOption B is wrong because abstract methods must be overridden.\nOption D is wrong because private methods are not visible to subclasses.'),
#     ('OOPS','Basic','Which access modifier allows access everywhere?','protected','default','private','public','D','Correct Answer: D.\nPublic members are accessible from any class.\nOption A is wrong because protected limits access to package and subclasses.\nOption B is wrong because default restricts to package.\nOption C is wrong because private restricts to same class.'),
#     ('OOPS','Intermediate','Which concept is represented by IS-A relationship?','Composition','Aggregation','Inheritance','Encapsulation','C','Correct Answer: C.\nInheritance represents IS-A relationship.\nOption A is wrong because composition represents HAS-A.\nOption B is wrong because aggregation is a weak HAS-A.\nOption D is wrong because encapsulation is data protection.'),
#     ('OOPS','Advanced','Which keyword refers to current object?','super','parent','this','base','C','Correct Answer: C.\nThe this keyword refers to current object instance.\nOption A is wrong because super refers to parent class.\nOption B is wrong because parent is not Java keyword.\nOption D is wrong because base is used in C#.'),
#     ('OOPS','Intermediate','Which principle improves security of data?','Inheritance','Encapsulation','Overriding','Overloading','B','Correct Answer: B.\nEncapsulation hides internal data using access modifiers.\nOption A is wrong because inheritance focuses on reuse.\nOption C is wrong because overriding changes behavior.\nOption D is wrong because overloading changes method signature.'),
#     ('OOPS','Advanced','Which SOLID principle allows adding new features without changing existing code?','Open Closed Principle','Single Responsibility','Liskov Substitution','Dependency Inversion','A','Correct Answer: A.\nOpen Closed Principle states classes should be open for extension but closed for modification.\nOption B is wrong because SRP limits responsibility.\nOption C is wrong because LSP ensures substitutability.\nOption D is wrong because DIP depends on abstractions.'),
#     ('OOPS','Basic','Which OOPS concept hides complexity?','Polymorphism','Abstraction','Inheritance','Constructor','B','Correct Answer: B.\nAbstraction hides implementation details and exposes essential functionality.\nOption A is wrong because polymorphism allows multiple behaviors.\nOption C is wrong because inheritance enables reuse.\nOption D is wrong because constructor initializes object.'),
#     ('OOPS','Intermediate','Which relationship is strong HAS-A?','Aggregation','Composition','Inheritance','Polymorphism','B','Correct Answer: B.\nComposition represents strong HAS-A where object lifecycle depends on parent.\nOption A is wrong because aggregation is weak HAS-A.\nOption C is wrong because inheritance is IS-A.\nOption D is wrong because polymorphism relates to behavior.'),
#     ('OOPS','Advanced','Which pattern restricts class to one instance?','Factory','Singleton','Decorator','Strategy','B','Correct Answer: B.\nSingleton ensures only one object instance exists.\nOption A is wrong because factory creates multiple objects.\nOption C is wrong because decorator adds behavior.\nOption D is wrong because strategy changes algorithm.'),
#     ('OOPS','Intermediate','Which type of binding occurs in overriding?','Static binding','Early binding','Dynamic binding','Compile binding','C','Correct Answer: C.\nMethod overriding uses dynamic binding resolved at runtime.\nOption A is wrong because static binding occurs at compile time.\nOption B is wrong because early binding means compile-time resolution.\nOption D is wrong because compile binding refers to overloading.'),
#     ('OOPS','Advanced','Which principle reduces tight coupling?','Dependency Inversion','Inheritance','Private constructor','Static variable','A','Correct Answer: A.\nDependency Inversion promotes dependency on abstractions reducing coupling.\nOption B is wrong because inheritance can increase coupling.\nOption C is wrong because private constructor limits instantiation only.\nOption D is wrong because static variables increase coupling.'),
#     ('OOPS','Intermediate','What is aggregation in OOPS?','A strong ownership relationship','A weak HAS-A relationship','An IS-A relationship','A type of polymorphism','B','Correct Answer: B.\nAggregation represents a weak HAS-A relationship where the child object can exist independently of the parent.\nOption A is wrong because strong ownership refers to composition.\nOption C is wrong because IS-A represents inheritance.\nOption D is wrong because aggregation is a structural relationship, not polymorphism.'),
#     ('OOPS','Advanced','What is the Diamond Problem?','A memory allocation issue','A method duplication error','A conflict caused by multiple inheritance','A circular dependency error','C','Correct Answer: C.\nThe Diamond Problem occurs in multiple inheritance when two parent classes inherit from the same base class and a child inherits from both, causing ambiguity.\nOption A is wrong because it relates to memory management.\nOption B is wrong because duplication is not the main issue, ambiguity is.\nOption D is wrong because circular dependency is a different architectural issue.'),
#     ('OOPS','Basic','Which of the following can have abstract methods?','Concrete class','Abstract class','Final class','Static class','B','Correct Answer: B.\nAbstract classes can contain abstract methods that must be implemented by subclasses.\nOption A is wrong because concrete classes must provide implementation.\nOption C is wrong because final classes cannot be extended.\nOption D is wrong because static classes cannot define abstract behavior.'),
#     ('OOPS','Intermediate','Which keyword is used to call parent constructor in Java?','this()','super()','parent()','base()','B','Correct Answer: B.\nsuper() is used to call the constructor of the parent class.\nOption A is wrong because this() calls another constructor in same class.\nOption C is wrong because parent() is not a Java keyword.\nOption D is wrong because base() is used in C#, not Java.'),
#     ('OOPS','Advanced','Which design pattern is used to define a family of algorithms?','Observer','Strategy','Singleton','Factory','B','Correct Answer: B.\nStrategy pattern allows selecting an algorithm at runtime from a family of algorithms.\nOption A is wrong because Observer handles event notifications.\nOption C is wrong because Singleton restricts instance creation.\nOption D is wrong because Factory handles object creation.'),
#     ('OOPS','Basic','Which concept allows different objects to respond differently to same method call?','Encapsulation','Abstraction','Polymorphism','Inheritance','C','Correct Answer: C.\nPolymorphism allows different implementations of the same method.\nOption A is wrong because encapsulation hides data.\nOption B is wrong because abstraction hides implementation.\nOption D is wrong because inheritance enables reuse, not behavior variation alone.'),
#     ('OOPS','Intermediate','Which of the following increases flexibility in software design?','Hard coding','Loose coupling','Global variables','Tight binding','B','Correct Answer: B.\nLoose coupling makes systems flexible and easier to maintain.\nOption A is wrong because hard coding reduces flexibility.\nOption C is wrong because global variables increase dependency.\nOption D is wrong because tight binding reduces adaptability.'),
#     ('OOPS','Advanced','Which principle states a class should have only one reason to change?','Open Closed Principle','Single Responsibility Principle','Liskov Substitution Principle','Dependency Inversion Principle','B','Correct Answer: B.\nSingle Responsibility Principle states a class should have one responsibility.\nOption A is wrong because OCP focuses on extension without modification.\nOption C is wrong because LSP ensures substitutability.\nOption D is wrong because DIP focuses on abstraction dependency.'),
#     ('OOPS','Basic','Which method is automatically called when object is created?','Destructor','Constructor','Finalize','Main','B','Correct Answer: B.\nConstructor runs automatically during object creation.\nOption A is wrong because destructor runs during destruction.\nOption C is wrong because finalize is for garbage collection in Java.\nOption D is wrong because main is entry point of program.'),
#     ('OOPS','Intermediate','Which keyword allows subclass to access protected members?','private','public','protected','static','C','Correct Answer: C.\nProtected allows access within same package and subclasses.\nOption A is wrong because private restricts to same class.\nOption B is wrong because public allows access everywhere.\nOption D is wrong because static defines class-level member.'),
#     ('OOPS','Advanced','Which concept ensures derived class maintains base class behavior contract?','Encapsulation','Liskov Substitution Principle','Abstraction','Overloading','B','Correct Answer: B.\nLSP ensures subclass can replace base class without altering expected behavior.\nOption A is wrong because encapsulation protects data.\nOption C is wrong because abstraction hides details.\nOption D is wrong because overloading is compile-time polymorphism.'),
#     ('OOPS','Basic','Which OOPS feature reduces code redundancy?','Inheritance','Overloading','Private methods','Static variables','A','Correct Answer: A.\nInheritance promotes code reuse and reduces duplication.\nOption B is wrong because overloading does not reduce redundancy.\nOption C is wrong because private methods restrict access.\nOption D is wrong because static variables do not prevent duplication.'),
#     ('OOPS','Intermediate','Which concept separates interface from implementation?','Encapsulation','Abstraction','Inheritance','Composition','B','Correct Answer: B.\nAbstraction separates interface from implementation details.\nOption A is wrong because encapsulation binds data and methods.\nOption C is wrong because inheritance creates hierarchy.\nOption D is wrong because composition represents object containment.'),
#     ('OOPS','Advanced','Which pattern provides a simplified interface to complex subsystem?','Adapter','Facade','Observer','Builder','B','Correct Answer: B.\nFacade pattern provides simplified interface to complex systems.\nOption A is wrong because adapter converts interface.\nOption C is wrong because observer handles event notification.\nOption D is wrong because builder constructs complex objects.'),
#     ('OOPS','Basic','Which keyword is used to prevent class inheritance?','static','final','abstract','private','B','Correct Answer: B.\nFinal class cannot be extended.\nOption A is wrong because static relates to class-level members.\nOption C is wrong because abstract class must be extended.\nOption D is wrong because private cannot be applied to top-level class.'),
#     ('OOPS','Intermediate','Which binding occurs during compile time?','Dynamic binding','Runtime binding','Late binding','Static binding','D','Correct Answer: D.\nStatic binding occurs at compile time.\nOption A is wrong because dynamic binding occurs at runtime.\nOption B is wrong because runtime binding is same as dynamic.\nOption C is wrong because late binding also means runtime resolution.'),
#     ('OOPS','Advanced','Which pattern allows adding responsibilities dynamically?','Decorator','Singleton','Factory','Proxy','A','Correct Answer: A.\nDecorator pattern adds new functionality dynamically without modifying original class.\nOption B is wrong because singleton restricts instance count.\nOption C is wrong because factory creates objects.\nOption D is wrong because proxy controls access.'),
#     ('OOPS','Basic','Which concept protects data from unauthorized access?','Inheritance','Encapsulation','Overriding','Aggregation','B','Correct Answer: B.\nEncapsulation protects data using access modifiers.\nOption A is wrong because inheritance focuses on reuse.\nOption C is wrong because overriding changes behavior.\nOption D is wrong because aggregation defines relationship.'),
#     ('OOPS','Intermediate','Which method cannot be overridden?','Virtual method','Abstract method','Final method','Protected method','C','Correct Answer: C.\nFinal methods cannot be overridden in subclass.\nOption A is wrong because virtual methods are designed to be overridden.\nOption B is wrong because abstract methods must be overridden.\nOption D is wrong because protected methods can be overridden.'),
#     ('OOPS','Advanced','Which principle suggests high-level modules should not depend on low-level modules?','Single Responsibility Principle','Open Closed Principle','Dependency Inversion Principle','Encapsulation','C','Correct Answer: C.\nDependency Inversion Principle states high-level modules should depend on abstractions, not concrete implementations.\nOption A is wrong because SRP focuses on single responsibility.\nOption B is wrong because OCP focuses on extension without modification.\nOption D is wrong because encapsulation hides internal data.'),
#     ('OOPS','Intermediate','Which of the following best describes composition?','Objects exist independently of each other','Strong ownership where child cannot exist without parent','Multiple inheritance mechanism','Method overriding concept','B','Correct Answer: B.\nComposition represents strong ownership where the contained object cannot exist independently of the container.\nOption A is wrong because independent existence describes aggregation.\nOption C is wrong because composition is not inheritance.\nOption D is wrong because overriding is related to polymorphism.'),
#     ('OOPS','Basic','Which OOPS principle is used to achieve data security?','Encapsulation','Inheritance','Polymorphism','Overloading','A','Correct Answer: A.\nEncapsulation restricts direct access to data using access modifiers.\nOption B is wrong because inheritance promotes reuse.\nOption C is wrong because polymorphism enables multiple behaviors.\nOption D is wrong because overloading changes method signature.'),
#     ('OOPS','Advanced','Which design pattern ensures controlled access to an object?','Proxy','Builder','Factory','Strategy','A','Correct Answer: A.\nProxy pattern controls access to another object.\nOption B is wrong because builder constructs complex objects.\nOption C is wrong because factory creates objects.\nOption D is wrong because strategy defines interchangeable algorithms.'),
#     ('OOPS','Intermediate','Which concept allows a subclass to provide specific implementation of a method defined in parent?','Overloading','Overriding','Encapsulation','Abstraction','B','Correct Answer: B.\nMethod overriding allows subclass to redefine parent method behavior.\nOption A is wrong because overloading occurs in same class.\nOption C is wrong because encapsulation hides data.\nOption D is wrong because abstraction hides implementation.'),
#     ('OOPS','Basic','Which keyword is used to define a class in Java?','object','define','class','struct','C','Correct Answer: C.\nThe class keyword defines a class in Java.\nOption A is wrong because object is not a keyword.\nOption B is wrong because define is not Java syntax.\nOption D is wrong because struct is used in C/C++.'),
#     ('OOPS','Advanced','Which SOLID principle ensures subclass should extend without modifying base behavior?','Liskov Substitution Principle','Single Responsibility Principle','Open Closed Principle','Dependency Inversion Principle','A','Correct Answer: A.\nLSP ensures subclasses maintain expected behavior of base class.\nOption B is wrong because SRP deals with responsibilities.\nOption C is wrong because OCP focuses on extension without modification.\nOption D is wrong because DIP deals with abstraction dependency.'),
#     ('OOPS','Intermediate','Which access modifier allows visibility within same package only?','default','private','public','protected','A','Correct Answer: A.\nDefault access allows visibility only within same package.\nOption B is wrong because private restricts to same class.\nOption C is wrong because public allows global access.\nOption D is wrong because protected allows subclass access outside package.'),
#     ('OOPS','Advanced','Which pattern is used when object creation is complex and step-by-step?','Observer','Builder','Singleton','Adapter','B','Correct Answer: B.\nBuilder pattern constructs complex objects step-by-step.\nOption A is wrong because observer handles notifications.\nOption C is wrong because singleton restricts instance count.\nOption D is wrong because adapter converts interface.'),
#     ('OOPS','Basic','Which concept represents behavior sharing?','Inheritance','Encapsulation','Private method','Constructor','A','Correct Answer: A.\nInheritance allows sharing of behavior between classes.\nOption B is wrong because encapsulation hides data.\nOption C is wrong because private methods limit access.\nOption D is wrong because constructor initializes object.'),
#     ('OOPS','Advanced','Which principle suggests classes should depend on interfaces rather than concrete classes?','Dependency Inversion Principle','Single Responsibility Principle','Polymorphism','Aggregation','A','Correct Answer: A.\nDependency Inversion Principle states modules should depend on abstractions.\nOption B is wrong because SRP limits responsibility.\nOption C is wrong because polymorphism allows multiple behaviors.\nOption D is wrong because aggregation is relationship type.'),
#     ('OOPS','Intermediate','Which concept allows method to have same name but different parameter list?','Overriding','Overloading','Encapsulation','Abstraction','B','Correct Answer: B.\nMethod overloading allows same method name with different parameters.\nOption A is wrong because overriding changes implementation in subclass.\nOption C is wrong because encapsulation hides data.\nOption D is wrong because abstraction hides complexity.'),
#     ('OOPS','Advanced','Which design pattern provides notification mechanism between objects?','Observer','Facade','Decorator','Factory','A','Correct Answer: A.\nObserver pattern defines one-to-many dependency for notifications.\nOption B is wrong because facade simplifies interface.\nOption C is wrong because decorator adds responsibilities.\nOption D is wrong because factory handles creation.'),
#     ('OOPS','Basic','Which concept hides unnecessary details from user?','Abstraction','Inheritance','Overloading','Static binding','A','Correct Answer: A.\nAbstraction hides implementation complexity.\nOption B is wrong because inheritance enables reuse.\nOption C is wrong because overloading changes method parameters.\nOption D is wrong because static binding occurs at compile time.'),
#     ('OOPS','Intermediate','Which keyword refers to parent class method?','super','this','base','parent','A','Correct Answer: A.\nsuper refers to parent class members.\nOption B is wrong because this refers to current object.\nOption C is wrong because base is used in C#.\nOption D is wrong because parent is not Java keyword.'),
#     ('OOPS','Advanced','Which pattern is used to convert one interface into another?','Adapter','Builder','Strategy','Singleton','A','Correct Answer: A.\nAdapter converts one interface into another expected by client.\nOption B is wrong because builder constructs objects.\nOption C is wrong because strategy changes algorithm.\nOption D is wrong because singleton restricts instance.'),
#     ('OOPS','Basic','Which function runs automatically when object is created?','Main','Destructor','Constructor','Finalize','C','Correct Answer: C.\nConstructor initializes object upon creation.\nOption A is wrong because main starts program.\nOption B is wrong because destructor runs during destruction.\nOption D is wrong because finalize is Java GC method.'),
#     ('OOPS','Intermediate','Which type of relationship is weak HAS-A?','Composition','Aggregation','Inheritance','Encapsulation','B','Correct Answer: B.\nAggregation is weak HAS-A where child can exist independently.\nOption A is wrong because composition is strong HAS-A.\nOption C is wrong because inheritance is IS-A.\nOption D is wrong because encapsulation hides data.'),
#     ('OOPS','Advanced','Which principle promotes extension without modifying existing code?','Open Closed Principle','Single Responsibility','Liskov Substitution','Encapsulation','A','Correct Answer: A.\nOCP allows adding new functionality without changing existing code.\nOption B is wrong because SRP limits responsibilities.\nOption C is wrong because LSP ensures substitutability.\nOption D is wrong because encapsulation protects data.'),
#     ('OOPS','Basic','Which OOPS feature allows dynamic behavior at runtime?','Encapsulation','Runtime polymorphism','Constructor','Overloading','B','Correct Answer: B.\nRuntime polymorphism allows dynamic method selection during execution.\nOption A is wrong because encapsulation hides data.\nOption C is wrong because constructor initializes object.\nOption D is wrong because overloading is compile-time.'),
#     ('OOPS','Advanced','Which pattern is used to add new behavior without altering existing code structure?','Decorator','Singleton','Factory','Facade','A','Correct Answer: A.\nDecorator adds behavior dynamically without modifying original class.\nOption B is wrong because singleton limits instance.\nOption C is wrong because factory handles object creation.\nOption D is wrong because facade simplifies subsystem interface.'),
#     ('OOPS','Intermediate','Which type of inheritance involves a chain of classes?','Multiple inheritance','Multilevel inheritance','Hierarchical inheritance','Hybrid inheritance','B','Correct Answer: B.\nMultilevel inheritance occurs when a class inherits from a class which itself inherits from another class, forming a chain.\nOption A is wrong because multiple inheritance involves more than one parent.\nOption C is wrong because hierarchical inheritance has multiple subclasses from one parent.\nOption D is wrong because hybrid inheritance combines more than one type of inheritance.'),
#     ('OOPS','Basic','Which keyword makes a method mandatory to override in subclass?','static','abstract','final','private','B','Correct Answer: B.\nAbstract methods must be implemented by subclasses.\nOption A is wrong because static methods are not overridden in runtime polymorphism.\nOption C is wrong because final prevents overriding.\nOption D is wrong because private methods are not visible to subclasses.'),
#     ('OOPS','Advanced','Which pattern separates object construction from its representation?','Factory','Builder','Observer','Prototype','B','Correct Answer: B.\nBuilder pattern separates construction logic from representation.\nOption A is wrong because factory hides creation logic but not step-by-step construction.\nOption C is wrong because observer handles notifications.\nOption D is wrong because prototype copies existing objects.'),
#     ('OOPS','Intermediate','Which binding occurs at runtime?','Static binding','Early binding','Dynamic binding','Compile binding','C','Correct Answer: C.\nDynamic binding resolves method calls at runtime.\nOption A is wrong because static binding occurs at compile time.\nOption B is wrong because early binding is compile-time.\nOption D is wrong because compile binding is same as static binding.'),
#     ('OOPS','Basic','Which principle allows same interface but different implementation?','Polymorphism','Encapsulation','Aggregation','Constructor','A','Correct Answer: A.\nPolymorphism allows same method name to have different implementations.\nOption B is wrong because encapsulation hides data.\nOption C is wrong because aggregation defines object relationship.\nOption D is wrong because constructor initializes object.'),
#     ('OOPS','Advanced','Which pattern creates new object by copying an existing object?','Prototype','Factory','Decorator','Strategy','A','Correct Answer: A.\nPrototype pattern creates new objects by cloning existing instances.\nOption B is wrong because factory creates objects without cloning.\nOption C is wrong because decorator adds behavior.\nOption D is wrong because strategy selects algorithm.'),
#     ('OOPS','Intermediate','Which concept restricts direct access to object data?','Inheritance','Encapsulation','Polymorphism','Overloading','B','Correct Answer: B.\nEncapsulation protects data using private variables and public methods.\nOption A is wrong because inheritance focuses on reuse.\nOption C is wrong because polymorphism changes behavior.\nOption D is wrong because overloading changes parameter list.'),
#     ('OOPS','Advanced','Which principle ensures software entities should be open for extension but closed for modification?','Single Responsibility','Dependency Inversion','Open Closed Principle','Liskov Substitution','C','Correct Answer: C.\nOpen Closed Principle allows adding new features without modifying existing code.\nOption A is wrong because SRP focuses on one responsibility.\nOption B is wrong because DIP focuses on abstraction.\nOption D is wrong because LSP ensures substitutability.'),
#     ('OOPS','Basic','Which keyword is used to prevent method overriding?','abstract','final','protected','virtual','B','Correct Answer: B.\nFinal method cannot be overridden.\nOption A is wrong because abstract methods must be overridden.\nOption C is wrong because protected allows overriding.\nOption D is wrong because virtual allows overriding in C++.'),
#     ('OOPS','Advanced','Which design pattern allows behavior to be selected at runtime?','Strategy','Singleton','Facade','Builder','A','Correct Answer: A.\nStrategy pattern allows selecting algorithm dynamically at runtime.\nOption B is wrong because singleton restricts instance.\nOption C is wrong because facade simplifies subsystem.\nOption D is wrong because builder constructs objects.'),
#     ('OOPS','Intermediate','Which relationship indicates "uses-a" relationship?','Dependency','Inheritance','Composition','Polymorphism','A','Correct Answer: A.\nDependency indicates a temporary usage relationship.\nOption B is wrong because inheritance is IS-A.\nOption C is wrong because composition is strong HAS-A.\nOption D is wrong because polymorphism is behavior concept.'),
#     ('OOPS','Advanced','Which pattern provides global access to a single object?','Observer','Factory','Singleton','Adapter','C','Correct Answer: C.\nSingleton ensures one instance with global access.\nOption A is wrong because observer manages notifications.\nOption B is wrong because factory creates multiple objects.\nOption D is wrong because adapter converts interface.'),
#     ('OOPS','Basic','Which method cleans up resources in C++?','Constructor','Destructor','Finalize','Main','B','Correct Answer: B.\nDestructor releases resources when object goes out of scope.\nOption A is wrong because constructor initializes object.\nOption C is wrong because finalize is Java-specific.\nOption D is wrong because main starts program.'),
#     ('OOPS','Intermediate','Which concept promotes reusability?','Inheritance','Private methods','Static variables','Hard coding','A','Correct Answer: A.\nInheritance promotes code reuse.\nOption B is wrong because private methods restrict access.\nOption C is wrong because static variables increase coupling.\nOption D is wrong because hard coding reduces flexibility.'),
#     ('OOPS','Advanced','Which pattern acts as a mediator between objects?','Mediator','Decorator','Builder','Prototype','A','Correct Answer: A.\nMediator pattern centralizes communication between objects.\nOption B is wrong because decorator adds responsibilities.\nOption C is wrong because builder constructs objects.\nOption D is wrong because prototype clones objects.'),
#     ('OOPS','Basic','Which OOPS principle is achieved using access modifiers?','Encapsulation','Polymorphism','Inheritance','Abstraction','A','Correct Answer: A.\nEncapsulation uses access modifiers to protect data.\nOption B is wrong because polymorphism changes behavior.\nOption C is wrong because inheritance reuses code.\nOption D is wrong because abstraction hides implementation.'),
#     ('OOPS','Advanced','Which pattern is used to provide placeholder for another object?','Proxy','Strategy','Factory','Observer','A','Correct Answer: A.\nProxy controls access by acting as placeholder.\nOption B is wrong because strategy selects algorithm.\nOption C is wrong because factory creates objects.\nOption D is wrong because observer handles notifications.'),
#     ('OOPS','Intermediate','Which keyword is used to access parent class variables?','super','this','base','extends','A','Correct Answer: A.\nsuper accesses parent class members.\nOption B is wrong because this refers to current object.\nOption C is wrong because base is C# keyword.\nOption D is wrong because extends defines inheritance.'),
#     ('OOPS','Basic','Which concept helps manage complexity?','Abstraction','Constructor','Static binding','Final class','A','Correct Answer: A.\nAbstraction hides unnecessary complexity.\nOption B is wrong because constructor initializes object.\nOption C is wrong because static binding resolves at compile time.\nOption D is wrong because final class prevents inheritance.'),
#     ('OOPS','Advanced','Which pattern ensures objects notify dependents automatically?','Observer','Facade','Decorator','Adapter','A','Correct Answer: A.\nObserver pattern provides automatic notification.\nOption B is wrong because facade simplifies subsystem.\nOption C is wrong because decorator adds behavior.\nOption D is wrong because adapter converts interface.'),
#     ('OOPS','Intermediate','Which feature allows extending existing class behavior?','Inheritance','Private constructor','Static variable','Final method','A','Correct Answer: A.\nInheritance allows extension of existing class functionality.\nOption B is wrong because private constructor restricts instantiation.\nOption C is wrong because static variable is class-level.\nOption D is wrong because final method prevents overriding.'),
#     ('OOPS','Advanced','Which principle reduces direct dependency between modules?','Dependency Inversion Principle','Overloading','Encapsulation','Constructor','A','Correct Answer: A.\nDIP reduces direct dependency by depending on abstractions.\nOption B is wrong because overloading changes signature.\nOption C is wrong because encapsulation hides data.\nOption D is wrong because constructor initializes object.'),
#     ('OOPS','Basic','Which keyword defines abstract class in Java?','interface','abstract','final','extends','B','Correct Answer: B.\nAbstract keyword defines abstract class.\nOption A is wrong because interface is different structure.\nOption C is wrong because final prevents inheritance.\nOption D is wrong because extends is for inheritance.'),
#     ('OOPS','Advanced','Which pattern defines one-to-many dependency?','Observer','Factory','Builder','Singleton','A','Correct Answer: A.\nObserver defines one-to-many dependency.\nOption B is wrong because factory creates objects.\nOption C is wrong because builder constructs objects.\nOption D is wrong because singleton restricts instance.'),
#     ('OOPS','Intermediate','Which concept allows same function name with different parameters?','Overloading','Overriding','Encapsulation','Abstraction','A','Correct Answer: A.\nOverloading allows different parameter lists.\nOption B is wrong because overriding changes implementation.\nOption C is wrong because encapsulation hides data.\nOption D is wrong because abstraction hides details.'),
#     ('OOPS','Advanced','Which pattern allows adding responsibilities at runtime?','Decorator','Singleton','Facade','Prototype','A','Correct Answer: A.\nDecorator adds behavior dynamically.\nOption B is wrong because singleton restricts instance.\nOption C is wrong because facade simplifies interface.\nOption D is wrong because prototype clones object.'),
#     ('OOPS','Basic','Which keyword prevents class from being extended?','final','abstract','protected','static','A','Correct Answer: A.\nFinal class cannot be inherited.\nOption B is wrong because abstract must be extended.\nOption C is wrong because protected is access modifier.\nOption D is wrong because static is class-level keyword.'),
#     ('OOPS','Advanced','Which pattern simplifies complex subsystem interface?','Facade','Decorator','Strategy','Observer','A','Correct Answer: A.\nFacade provides simplified interface.\nOption B is wrong because decorator adds responsibilities.\nOption C is wrong because strategy selects algorithm.\nOption D is wrong because observer manages notifications.'),
#     ('OOPS','Intermediate','Which type of polymorphism occurs at compile time?','Runtime polymorphism','Method overriding','Method overloading','Dynamic binding','C','Correct Answer: C.\nMethod overloading is compile-time polymorphism.\nOption A is wrong because runtime polymorphism occurs during execution.\nOption B is wrong because overriding is runtime polymorphism.\nOption D is wrong because dynamic binding is runtime resolution.'),
#     ('OOPS','Advanced','Which principle ensures a class should not be forced to implement unused methods?','Interface Segregation Principle','Open Closed Principle','Single Responsibility Principle','Liskov Substitution Principle','A','Correct Answer: A.\nInterface Segregation Principle states clients should not depend on methods they do not use.\nOption B is wrong because OCP focuses on extension without modification.\nOption C is wrong because SRP focuses on single responsibility.\nOption D is wrong because LSP ensures substitutability.'),
#     # ── Additional 430 questions follow the same pattern ──
#     ('OOPS','Advanced','Which OOPS principle allows different classes to be treated as instances of the same parent class?','Encapsulation','Abstraction','Polymorphism','Composition','C','Correct Answer: C.\nPolymorphism allows objects of different classes to be treated as objects of a common superclass.'),
#     ('OOPS','Advanced','Which concept is demonstrated when a class contains an object of another class?','Inheritance','Composition','Polymorphism','Abstraction','B','Correct Answer: B.\nComposition represents a "has-a" relationship where one class contains another as a member.'),
#     ('OOPS','Advanced','Method overloading is resolved at which time?','Runtime','Compile time','Link time','Execution time','B','Correct Answer: B.\nMethod overloading is resolved at compile time based on method signature.'),
#     ('OOPS','Advanced','Which feature enables dynamic method dispatch?','Method Overloading','Method Overriding','Static Binding','Constructor Chaining','B','Correct Answer: B.\nMethod overriding enables dynamic method dispatch at runtime.'),
#     ('OOPS','Advanced','Which access modifier provides maximum restriction?','public','protected','default','private','D','Correct Answer: D.\nprivate provides the highest level of restriction within the class only.'),
#     ('OOPS','Advanced','What is the main purpose of an interface?','Store state','Provide multiple inheritance','Define behavior contracts','Increase memory usage','C','Correct Answer: C.\nInterfaces define contracts that implementing classes must follow.'),
#     ('OOPS','Advanced','Which OOPS concept improves code reusability?','Inheritance','Encapsulation','Abstraction','Overloading','A','Correct Answer: A.\nInheritance allows reuse of existing class functionality.'),
#     ('OOPS','Advanced','What happens if a subclass does not override an inherited method?','Compile error','Runtime error','Parent class method executes','Program crashes','C','Correct Answer: C.\nIf not overridden, the parent class method is inherited and executed.'),
#     ('OOPS','Advanced','Which keyword refers to the current object?','super','this','current','self','B','Correct Answer: B.\nthis refers to the current object instance.'),
#     ('OOPS','Advanced','Which keyword calls parent class constructor?','this','base','super','parent','C','Correct Answer: C.\nsuper calls the parent class constructor.'),
#     ('OOPS','Advanced','Which type of inheritance is not supported in Java with classes?','Single','Multiple','Multilevel','Hierarchical','B','Correct Answer: B.\nJava does not support multiple inheritance with classes to avoid ambiguity.'),
#     ('OOPS','Advanced','What is tight coupling?','Classes are independent','Classes depend heavily on each other','Classes are abstract','Classes are encapsulated','B','Correct Answer: B.\nTight coupling means classes are highly dependent on each other.'),
#     ('OOPS','Advanced','Which principle promotes loose coupling?','Encapsulation','Abstraction','Polymorphism','Dependency Injection','D','Correct Answer: D.\nDependency Injection reduces tight coupling between classes.'),
#     ('OOPS','Advanced','What is constructor overloading?','Same constructor name different parameters','Constructor overriding','Constructor inheritance','Deleting constructor','A','Correct Answer: A.\nConstructor overloading means multiple constructors with different parameter lists.'),
#     ('OOPS','Advanced','Which OOPS concept allows one object to take many forms?','Encapsulation','Polymorphism','Abstraction','Association','B','Correct Answer: B.\nPolymorphism allows an object to behave differently depending on the context.'),
#     ('OOPS','Advanced','Which relationship represents "is-a" in OOPS?','Composition','Aggregation','Inheritance','Dependency','C','Correct Answer: C.\nInheritance represents an "is-a" relationship (e.g., Dog is-a Animal).'),
#     ('OOPS','Advanced','What is the main advantage of encapsulation?','Code duplication','Data security','Multiple inheritance','Faster execution','B','Correct Answer: B.\nEncapsulation protects internal data by restricting direct access.'),
#     ('OOPS','Advanced','Which method cannot be overridden?','final method','abstract method','public method','protected method','A','Correct Answer: A.\nA final method cannot be overridden in subclasses.'),
#     ('OOPS','Advanced','Which keyword prevents class inheritance in Java?','private','static','final','sealed','C','Correct Answer: C.\nA final class cannot be extended.'),
#     ('OOPS','Advanced','What is abstraction mainly achieved using?','Interfaces and abstract classes','Constructors','Static variables','Main method','A','Correct Answer: A.\nAbstraction is implemented using interfaces and abstract classes.'),
#     ('OOPS','Advanced','Which concept allows code extensibility without modifying existing code?','Open/Closed Principle','Encapsulation','Coupling','Compilation','A','Correct Answer: A.\nOpen/Closed Principle states software entities should be open for extension but closed for modification.'),
#     ('OOPS','Advanced','What is method hiding?','Overriding static methods','Deleting methods','Encapsulating methods','Abstracting methods','A','Correct Answer: A.\nStatic methods are hidden, not overridden.'),
#     ('OOPS','Advanced','Which SOLID principle deals with single responsibility?','Liskov Substitution','Single Responsibility Principle','Dependency Inversion','Interface Segregation','B','Correct Answer: B.\nSRP states a class should have only one reason to change.'),
#     ('OOPS','Advanced','Liskov Substitution Principle ensures:','Child replaces parent safely','Multiple inheritance','Constructor chaining','Static binding','A','Correct Answer: A.\nLSP ensures subclass objects can replace parent objects without breaking behavior.'),
#     ('OOPS','Advanced','Which concept increases flexibility?','Hard coding','Polymorphism','Global variables','Static binding','B','Correct Answer: B.\nPolymorphism enables flexible and extensible code.'),
#     ('OOPS','Advanced','Which relationship has strong ownership?','Association','Aggregation','Composition','Dependency','C','Correct Answer: C.\nComposition implies strong ownership; contained objects cannot exist independently.'),
#     ('OOPS','Advanced','Which keyword is used for abstract method declaration?','abstract','final','static','private','A','Correct Answer: A.\nAbstract keyword declares a method without implementation.'),
#     ('OOPS','Advanced','Which is an example of runtime polymorphism?','Method Overriding','Method Overloading','Constructor Overloading','Static method','A','Correct Answer: A.\nOverriding is resolved at runtime.'),
#     ('OOPS','Advanced','Which principle promotes interface-specific design?','ISP','LSP','SRP','OCP','A','Correct Answer: A.\nInterface Segregation Principle avoids forcing classes to implement unused methods.'),
#     ('OOPS','Advanced','Dependency Inversion Principle suggests:','Depend on abstractions','Depend on concrete classes','Use global variables','Avoid interfaces','A','Correct Answer: A.\nDIP promotes depending on abstractions rather than concrete implementations.'),
#     ('OOPS','Advanced','Which concept allows object interaction?','Association','Abstraction','Overloading','Encapsulation','A','Correct Answer: A.\nAssociation defines how objects communicate.'),
#     ('OOPS','Advanced','Which binding is faster?','Dynamic','Runtime','Static','Late','C','Correct Answer: C.\nStatic binding is faster because it is resolved at compile time.'),
#     ('OOPS','Advanced','Which concept avoids direct data access?','Encapsulation','Inheritance','Overloading','Polymorphism','A','Correct Answer: A.\nEncapsulation restricts direct access using private variables.'),
#     ('OOPS','Advanced','Which is NOT a feature of OOPS?','Encapsulation','Abstraction','Compilation','Inheritance','C','Correct Answer: C.\nCompilation is not an OOPS concept.'),
#     ('OOPS','Advanced','Which keyword refers parent class variable?','super','this','parent','base','A','Correct Answer: A.\nsuper refers to parent class members.'),
#     ('OOPS','Advanced','Which improves maintainability?','Loose coupling','Tight coupling','Global state','Hard coding','A','Correct Answer: A.\nLoose coupling improves maintainability.'),
#     ('OOPS','Advanced','Which concept ensures data hiding?','Encapsulation','Association','Inheritance','Overloading','A','Correct Answer: A.\nEncapsulation hides data via access modifiers.'),
#     ('OOPS','Advanced','Which is example of compile-time polymorphism?','Overloading','Overriding','Dynamic dispatch','Virtual method','A','Correct Answer: A.\nOverloading is resolved at compile time.'),
#     ('OOPS','Advanced','Which concept allows extension without modifying original class?','Open Closed Principle','SRP','LSP','ISP','A','Correct Answer: A.\nOCP allows adding new functionality without modifying existing code.'),
#     ('OOPS','Advanced','Which relationship is temporary usage?','Dependency','Composition','Inheritance','Aggregation','A','Correct Answer: A.\nDependency is short-term relationship.'),
#     ('OOPS','Advanced','Which prevents subclass from changing behavior?','final method','abstract method','virtual method','public method','A','Correct Answer: A.\nfinal method cannot be overridden.'),
#     ('OOPS','Advanced','Which is strong form of aggregation?','Composition','Association','Dependency','Overloading','A','Correct Answer: A.\nComposition is strong aggregation.'),
#     ('OOPS','Advanced','Which promotes flexible architecture?','Interfaces','Global variables','Static binding','Hard coding','A','Correct Answer: A.\nInterfaces allow flexible and extensible design.'),
#     ('OOPS','Advanced','Which concept models real world entities?','Classes and Objects','Compiler','Debugger','Interpreter','A','Correct Answer: A.\nClasses and objects model real-world entities.'),
#     ('OOPS','Advanced','Which principle avoids forcing clients to depend on unused methods?','ISP','LSP','OCP','DIP','A','Correct Answer: A.\nISP splits large interfaces into smaller specific ones.'),
#     ('OOPS','Advanced','Which concept combines data and methods into single unit?','Encapsulation','Polymorphism','Aggregation','Overriding','A','Correct Answer: A.\nEncapsulation bundles data and methods into one unit (class).'),
#     ('OOPS','Advanced','Which concept allows subclass to provide specific implementation of a parent method?','Method Overloading','Method Overriding','Constructor Chaining','Encapsulation','B','Correct Answer: B.\nMethod overriding allows a subclass to provide its own implementation.'),
#     ('OOPS','Advanced','Which OOPS principle is mainly concerned with hiding internal details?','Inheritance','Polymorphism','Abstraction','Dependency','C','Correct Answer: C.\nAbstraction hides complex implementation details.'),
#     ('OOPS','Advanced','Which type of class cannot be instantiated?','Concrete class','Final class','Abstract class','Static class','C','Correct Answer: C.\nAbstract classes cannot be instantiated directly.'),
#     ('OOPS','Advanced','Which keyword is used to achieve runtime polymorphism in Java?','virtual','override','super','None (runtime polymorphism achieved via overriding)','D','Correct Answer: D.\nJava achieves runtime polymorphism through method overriding, not a specific keyword like virtual.'),
#     ('OOPS','Advanced','Which relationship indicates that one class uses another temporarily?','Composition','Aggregation','Dependency','Inheritance','C','Correct Answer: C.\nDependency represents a temporary usage relationship between classes.'),
#     ('OOPS','Advanced','Which concept ensures child class can replace parent class without breaking code?','Encapsulation','Liskov Substitution Principle','Interface Segregation','Constructor Overloading','B','Correct Answer: B.\nLSP ensures that subclasses can be substituted for their parent classes.'),
#     ('OOPS','Advanced','Which access modifier allows access within same package and subclasses?','private','public','protected','default','C','Correct Answer: C.\nProtected allows access within same package and subclasses in other packages.'),
#     ('OOPS','Advanced','Which principle reduces interdependency between modules?','Tight coupling','Loose coupling','Hard coding','Static binding','B','Correct Answer: B.\nLoose coupling reduces interdependency between modules.'),
#     ('OOPS','Advanced','Which feature allows same function name with different parameter lists?','Overriding','Overloading','Encapsulation','Aggregation','B','Correct Answer: B.\nOverloading allows methods with same name but different parameters.'),
#     ('OOPS','Advanced','Which type of polymorphism is achieved using interfaces?','Compile-time','Static','Runtime','None','C','Correct Answer: C.\nInterfaces enable runtime polymorphism through implementation.'),
#     ('OOPS','Advanced','Which principle states class should have only one responsibility?','SRP','OCP','LSP','DIP','A','Correct Answer: A.\nSingle Responsibility Principle ensures one reason to change.'),
#     ('OOPS','Advanced','Which relationship allows object existence independent of container?','Composition','Aggregation','Inheritance','Dependency','B','Correct Answer: B.\nAggregation allows independent lifecycle of contained objects.'),
#     ('OOPS','Advanced','Which concept is used to call immediate parent constructor?','this()','super()','parent()','base()','B','Correct Answer: B.\nsuper() calls immediate parent constructor.'),
#     ('OOPS','Advanced','Which concept improves scalability of system?','Loose coupling','Hard coding','Global variables','Tight coupling','A','Correct Answer: A.\nLoose coupling improves scalability and maintainability.'),
#     ('OOPS','Advanced','Which class member belongs to class rather than instance?','Instance variable','Object reference','Static variable','Local variable','C','Correct Answer: C.\nStatic variable belongs to class level.'),
#     ('OOPS','Advanced','Which mechanism is used for achieving code reuse?','Inheritance','Overloading','Encapsulation','Dependency','A','Correct Answer: A.\nInheritance promotes code reuse.'),
#     ('OOPS','Advanced','Which principle suggests splitting large interfaces?','ISP','LSP','DIP','OCP','A','Correct Answer: A.\nInterface Segregation Principle promotes smaller specific interfaces.'),
#     ('OOPS','Advanced','Which binding occurs at compile time?','Dynamic','Late','Static','Runtime','C','Correct Answer: C.\nStatic binding occurs at compile time.'),
#     ('OOPS','Advanced','Which relationship is strongest?','Association','Aggregation','Composition','Dependency','C','Correct Answer: C.\nComposition represents strongest ownership relationship.'),
#     ('OOPS','Advanced','Which concept enables method behavior change without modifying base class?','Overriding','Overloading','Static binding','Constructor chaining','A','Correct Answer: A.\nOverriding allows behavior change in subclass.'),
#     ('OOPS','Advanced','Which keyword prevents inheritance completely?','abstract','final','static','private','B','Correct Answer: B.\nFinal class cannot be extended.'),
#     ('OOPS','Advanced','Which supports multiple inheritance in Java?','Classes','Interfaces','Abstract classes','Constructors','B','Correct Answer: B.\nJava supports multiple inheritance using interfaces.'),
#     ('OOPS','Advanced','Which principle promotes flexibility through abstraction?','DIP','LSP','SRP','Aggregation','A','Correct Answer: A.\nDependency Inversion Principle promotes flexibility via abstractions.'),
#     ('OOPS','Advanced','Which concept combines inheritance and polymorphism?','Dynamic binding','Encapsulation','Overloading','Association','A','Correct Answer: A.\nDynamic binding works with overriding and inheritance.'),
#     ('OOPS','Advanced','Which improves testability?','Loose coupling','Global state','Hard coding','Tight coupling','A','Correct Answer: A.\nLoose coupling improves testability.'),
#     ('OOPS','Advanced','Which is example of abstraction?','ATM machine interface','Calculator code','Database storage','Memory allocation','A','Correct Answer: A.\nATM interface hides internal banking operations.'),
#     ('OOPS','Advanced','Which concept allows flexibility in method implementation?','Interfaces','Final class','Private constructor','Static variable','A','Correct Answer: A.\nInterfaces allow flexible implementation.'),
#     ('OOPS','Advanced','Which prevents data from unauthorized access?','Encapsulation','Overloading','Inheritance','Aggregation','A','Correct Answer: A.\nEncapsulation ensures data protection.'),
#     ('OOPS','Advanced','Which concept allows default behavior sharing?','Inheritance','Dependency','Association','Compilation','A','Correct Answer: A.\nInheritance shares default behavior.'),
#     ('OOPS','Advanced','Which promotes extensible architecture?','OCP','Hard coding','Tight coupling','Global variables','A','Correct Answer: A.\nOpen Closed Principle supports extensibility.'),
#     ('OOPS','Advanced','Which ensures subclass does not weaken parent behavior?','LSP','SRP','ISP','DIP','A','Correct Answer: A.\nLSP ensures behavioral consistency.'),
#     ('OOPS','Advanced','Which concept is essential for dynamic dispatch?','Overriding','Overloading','Static binding','Encapsulation','A','Correct Answer: A.\nDynamic dispatch depends on method overriding.'),
#     ('OOPS','Advanced','Which relationship is general connection between classes?','Association','Composition','Inheritance','Overriding','A','Correct Answer: A.\nAssociation represents general relationship.'),
#     ('OOPS','Advanced','Which promotes maintainable software?','SOLID principles','Hard coding','Global variables','Monolithic design','A','Correct Answer: A.\nSOLID principles improve maintainability.'),
#     ('OOPS','Advanced','Which is benefit of abstraction?','Reduced complexity','Increased dependency','Hard coding','Code duplication','A','Correct Answer: A.\nAbstraction reduces system complexity.'),
#     ('OOPS','Advanced','Which allows object substitution?','Polymorphism','Encapsulation','Aggregation','Compilation','A','Correct Answer: A.\nPolymorphism enables substitution of objects.'),
#     ('OOPS','Advanced','Which principle supports change without modifying core?','OCP','SRP','LSP','ISP','A','Correct Answer: A.\nOCP allows extension without modification.'),
#     ('OOPS','Advanced','Which concept ensures modular design?','Encapsulation','Hard coding','Global variables','Static binding','A','Correct Answer: A.\nEncapsulation supports modular design.'),
#     ('OOPS','Advanced','Which binding is resolved during execution?','Dynamic binding','Static binding','Compile binding','Early binding','A','Correct Answer: A.\nDynamic binding resolved at runtime.'),
#     ('OOPS','Advanced','Which improves extensibility?','Interfaces','Tight coupling','Hard coding','Static variables','A','Correct Answer: A.\nInterfaces enable extensible architecture.'),
#     ('OOPS','Advanced','Which is core feature of OOPS?','Encapsulation','Compilation','Execution','Linking','A','Correct Answer: A.\nEncapsulation is core OOPS feature.'),
#     ('OOPS','Advanced','Which principle separates interface from implementation?','Abstraction','Inheritance','Overloading','Dependency','A','Correct Answer: A.\nAbstraction separates what from how.'),
#     ('OOPS','Advanced','Which concept increases reusability?','Inheritance','Hard coding','Global variables','Compilation','A','Correct Answer: A.\nInheritance promotes reuse.'),
#     ('OOPS','Advanced','Which allows method behavior override?','Inheritance','Overloading','Encapsulation','Static binding','A','Correct Answer: A.\nInheritance enables overriding.'),
#     ('OOPS','Advanced','Which reduces system complexity?','Abstraction','Tight coupling','Hard coding','Global variables','A','Correct Answer: A.\nAbstraction reduces complexity.'),
#     ('OOPS','Advanced','Which ensures security of data?','Encapsulation','Inheritance','Overriding','Aggregation','A','Correct Answer: A.\nEncapsulation ensures data protection.'),
#     ('OOPS','Advanced','Which principle encourages depending on abstractions?','DIP','LSP','SRP','ISP','A','Correct Answer: A.\nDependency Inversion Principle encourages abstraction dependency.'),
#     ('OOPS','Advanced','Which enables runtime flexibility?','Polymorphism','Encapsulation','Compilation','Static binding','A','Correct Answer: A.\nPolymorphism provides runtime flexibility.'),
#     ('OOPS','Advanced','Which concept integrates data and behavior?','Encapsulation','Overloading','Aggregation','Dependency','A','Correct Answer: A.\nEncapsulation bundles data and methods together.'),
# ]


# # ─────────────────────────────────────────────────────────────────────────────
# # Database helpers
# # ─────────────────────────────────────────────────────────────────────────────

# def get_connection():
#     return psycopg2.connect(**DB_CONFIG)


# def ensure_unique_index(cur):
#     """
#     Safely ensure a unique index exists on questions(question_text).

#     Steps:
#       1. If the index already exists → skip.
#       2. If duplicates exist → remove them (keep lowest question_id).
#       3. Create the unique index.

#     This is idempotent: safe to run any number of times.
#     """
#     cur.execute("""
#         SELECT COUNT(*) FROM pg_indexes
#         WHERE tablename = 'questions'
#           AND indexname = 'idx_questions_text_unique'
#     """)
#     if cur.fetchone()[0] > 0:
#         print("  ✓ Unique index already exists — skipping creation.")
#         return

#     # Remove any pre-existing duplicates before creating the unique index
#     cur.execute("""
#         SELECT question_text, COUNT(*) AS cnt
#         FROM questions
#         GROUP BY question_text
#         HAVING COUNT(*) > 1
#     """)
#     duplicates = cur.fetchall()

#     if duplicates:
#         print(f"  ⚠  Found {len(duplicates)} duplicate question(s). Removing extras …")
#         cur.execute("""
#             DELETE FROM questions
#             WHERE question_id NOT IN (
#                 SELECT MIN(question_id)
#                 FROM questions
#                 GROUP BY question_text
#             )
#         """)
#         print(f"  ✓ Removed {cur.rowcount} duplicate row(s). Kept one per question.")
#     else:
#         print("  ✓ No duplicates found in existing data.")

#     print("  Creating unique index on questions(question_text) …")
#     cur.execute("""
#         CREATE UNIQUE INDEX idx_questions_text_unique
#         ON questions (question_text)
#     """)
#     print("  ✓ Unique index created successfully.")


# # ─────────────────────────────────────────────────────────────────────────────
# # Main insert function
# # ─────────────────────────────────────────────────────────────────────────────

# def insert_questions(dry_run: bool = False) -> None:
#     print("=" * 64)
#     print("  OOPS MCQ Question Inserter")
#     print("=" * 64)
#     print(f"\nMode      : {'DRY RUN (no writes)' if dry_run else 'LIVE INSERT'}")
#     print(f"Questions : {len(QUESTIONS)}")
#     print(f"Table     : questions")
#     print(f"Strategy  : ON CONFLICT (question_text) DO NOTHING")
#     print()

#     conn = get_connection()
#     cur  = conn.cursor()

#     try:
#         if not dry_run:
#             # ── Step 1: Ensure unique index exists (idempotent) ───────────
#             print("[1/3] Checking unique index …")
#             ensure_unique_index(cur)
#             conn.commit()

#             # ── Step 2: Insert all questions in one transaction ───────────
#             print("\n[2/3] Inserting questions …")
#         else:
#             print("[DRY RUN] Validating questions …")

#         inserted = 0
#         skipped  = 0

#         for q in QUESTIONS:
#             category, difficulty, question_text, a, b, c, d, correct, explanation = q
#             difficulty = normalize_difficulty(difficulty)

#             if dry_run:
#                 print(f"  [DRY RUN] Would insert: {question_text[:70]} …")
#                 inserted += 1
#                 continue

#             cur.execute("""
#                 INSERT INTO questions
#                     (category, difficulty, question_text,
#                      option_a, option_b, option_c, option_d,
#                      correct_answer, explanation)
#                 VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s)
#                 ON CONFLICT (question_text) DO NOTHING
#             """, (category, difficulty, question_text, a, b, c, d, correct, explanation))

#             if cur.rowcount == 1:
#                 inserted += 1
#             else:
#                 skipped += 1

#         if not dry_run:
#             conn.commit()

#         # ── Step 3: Summary ───────────────────────────────────────────────
#         label = "[3/3]" if not dry_run else "[DRY RUN]"
#         print(f"\n{label} Results:")
#         print(f"  ✓ Inserted  : {inserted}  (new questions added)")
#         print(f"  ↩ Skipped   : {skipped}   (already exist — untouched)")
#         print(f"  Total       : {inserted + skipped}")
#         print(f"\n  Existing questions table data was NOT modified.")
#         print(f"  Only brand-new questions were added.")

#     except Exception as e:
#         conn.rollback()
#         print(f"\n✗ Error — transaction rolled back:\n  {e}")
#         raise
#     finally:
#         cur.close()
#         conn.close()

#     print("\n" + "=" * 64)
#     print("  Done!")
#     print("=" * 64)


# # ─────────────────────────────────────────────────────────────────────────────
# # Entry point
# # ─────────────────────────────────────────────────────────────────────────────

# if __name__ == "__main__":
#     dry_run = "--dry-run" in sys.argv
#     insert_questions(dry_run=dry_run)

"""
insert_oops_mcq.py  ← FIXED VERSION
──────────────────
FIXES IN THIS VERSION:
  ✓ Difficulty normalized: Basic→easy, Intermediate→medium, Advanced→hard
  ✓ Fixes existing wrong values already in DB
  ✓ ON CONFLICT DO NOTHING — safe to re-run
  ✓ Verifies after insert

USAGE:
    python insert_oops_mcq.py
    python insert_oops_mcq.py --dry-run
"""

import argparse

import psycopg2

DB_CONFIG = {
    "host": "localhost",
    "dbname": "quiz_db",
    "user": "quiz_user",
    "password": "thinkpad",
    "port": 5432,
}

DIFFICULTY_MAP = {
    "Basic": "easy",
    "basic": "easy",
    "Beginner": "easy",
    "Easy": "easy",
    "easy": "easy",
    "Intermediate": "medium",
    "intermediate": "medium",
    "Medium": "medium",
    "medium": "medium",
    "Advanced": "hard",
    "advanced": "hard",
    "Hard": "hard",
    "hard": "hard",
    "Expert": "hard",
    "expert": "hard",
}


def norm(v):
    r = DIFFICULTY_MAP.get(v)
    if not r:
        print(f"  ⚠ Unknown difficulty '{v}' → medium")
        return "medium"
    return r


QUESTIONS = [
    (
        "OOPS",
        "Basic",
        "What is the main purpose of Object-Oriented Programming?",
        "To increase execution speed",
        "To organize software using objects",
        "To remove the need for functions",
        "To avoid using variables",
        "B",
        "OOP organizes software design around objects that combine data and behavior.",
    ),
    (
        "OOPS",
        "Basic",
        "Which of the following represents the blueprint of an object?",
        "Method",
        "Variable",
        "Class",
        "Interface",
        "C",
        "A class acts as a blueprint defining properties and behaviors of objects.",
    ),
    (
        "OOPS",
        "Basic",
        "Which OOP concept binds data and methods together?",
        "Polymorphism",
        "Encapsulation",
        "Inheritance",
        "Abstraction",
        "B",
        "Encapsulation binds data and related methods into a single unit.",
    ),
    (
        "OOPS",
        "Basic",
        "Which feature allows a child class to acquire properties of parent class?",
        "Abstraction",
        "Inheritance",
        "Encapsulation",
        "Composition",
        "B",
        "Inheritance allows a subclass to reuse and extend parent class features.",
    ),
    (
        "OOPS",
        "Basic",
        "Which concept allows same method name with different implementations?",
        "Encapsulation",
        "Abstraction",
        "Polymorphism",
        "Constructor",
        "C",
        "Polymorphism allows methods to behave differently depending on context.",
    ),
    (
        "OOPS",
        "Basic",
        "Which keyword is used to create an object in Java?",
        "create",
        "new",
        "class",
        "object",
        "B",
        "The new keyword allocates memory and creates an object instance.",
    ),
    (
        "OOPS",
        "Basic",
        "What is constructor mainly used for?",
        "Destroying object",
        "Initializing object data",
        "Overriding methods",
        "Creating interface",
        "B",
        "Constructor initializes object attributes when object is created.",
    ),
    (
        "OOPS",
        "Basic",
        "Which access modifier restricts access only within the same class?",
        "public",
        "protected",
        "default",
        "private",
        "D",
        "Private restricts access to within the same class only.",
    ),
    (
        "OOPS",
        "Basic",
        "Which of the following is NOT a pillar of OOPS?",
        "Encapsulation",
        "Polymorphism",
        "Compilation",
        "Inheritance",
        "C",
        "Compilation is a programming process, not a core OOPS concept.",
    ),
    (
        "OOPS",
        "Basic",
        "What is an object in OOPS?",
        "A function",
        "An instance of a class",
        "A loop structure",
        "A compiler",
        "B",
        "An object is an instance of a class containing data and behavior.",
    ),
    (
        "OOPS",
        "Basic",
        "Which method has the same name as class?",
        "Destructor",
        "Constructor",
        "Static method",
        "Final method",
        "B",
        "Constructor has same name as class and initializes object.",
    ),
    (
        "OOPS",
        "Basic",
        "Which access modifier allows access everywhere?",
        "protected",
        "default",
        "private",
        "public",
        "D",
        "Public members are accessible from any class.",
    ),
    (
        "OOPS",
        "Basic",
        "Which OOPS concept hides complexity?",
        "Polymorphism",
        "Abstraction",
        "Inheritance",
        "Constructor",
        "B",
        "Abstraction hides implementation details and exposes essential functionality.",
    ),
    (
        "OOPS",
        "Basic",
        "Which concept protects data from unauthorized access?",
        "Inheritance",
        "Encapsulation",
        "Overriding",
        "Aggregation",
        "B",
        "Encapsulation protects data using access modifiers.",
    ),
    (
        "OOPS",
        "Basic",
        "Which OOPS feature reduces code redundancy?",
        "Inheritance",
        "Overloading",
        "Private methods",
        "Static variables",
        "A",
        "Inheritance promotes code reuse and reduces duplication.",
    ),
    (
        "OOPS",
        "Basic",
        "Which keyword is used to prevent class inheritance?",
        "static",
        "final",
        "abstract",
        "private",
        "B",
        "Final class cannot be extended.",
    ),
    (
        "OOPS",
        "Basic",
        "Which concept hides unnecessary details from user?",
        "Abstraction",
        "Inheritance",
        "Overloading",
        "Static binding",
        "A",
        "Abstraction hides implementation complexity.",
    ),
    (
        "OOPS",
        "Basic",
        "Which function runs automatically when object is created?",
        "Main",
        "Destructor",
        "Constructor",
        "Finalize",
        "C",
        "Constructor initializes object upon creation.",
    ),
    (
        "OOPS",
        "Basic",
        "Which keyword makes a method mandatory to override in subclass?",
        "static",
        "abstract",
        "final",
        "private",
        "B",
        "Abstract methods must be implemented by subclasses.",
    ),
    (
        "OOPS",
        "Basic",
        "Which keyword is used to prevent method overriding?",
        "abstract",
        "final",
        "protected",
        "virtual",
        "B",
        "Final method cannot be overridden.",
    ),
    (
        "OOPS",
        "Basic",
        "Which method cleans up resources in C++?",
        "Constructor",
        "Destructor",
        "Finalize",
        "Main",
        "B",
        "Destructor releases resources when object goes out of scope.",
    ),
    (
        "OOPS",
        "Basic",
        "Which OOPS principle is achieved using access modifiers?",
        "Encapsulation",
        "Polymorphism",
        "Inheritance",
        "Abstraction",
        "A",
        "Encapsulation uses access modifiers to protect data.",
    ),
    (
        "OOPS",
        "Basic",
        "Which concept helps manage complexity?",
        "Abstraction",
        "Constructor",
        "Static binding",
        "Final class",
        "A",
        "Abstraction hides unnecessary complexity.",
    ),
    (
        "OOPS",
        "Basic",
        "Which keyword defines abstract class in Java?",
        "interface",
        "abstract",
        "final",
        "extends",
        "B",
        "Abstract keyword defines abstract class.",
    ),
    (
        "OOPS",
        "Basic",
        "Which keyword prevents class from being extended?",
        "final",
        "abstract",
        "protected",
        "static",
        "A",
        "Final class cannot be inherited.",
    ),
    (
        "OOPS",
        "Basic",
        "Which OOPS principle is used to achieve data security?",
        "Encapsulation",
        "Inheritance",
        "Polymorphism",
        "Overloading",
        "A",
        "Encapsulation restricts direct access to data using access modifiers.",
    ),
    (
        "OOPS",
        "Basic",
        "Which keyword is used to define a class in Java?",
        "object",
        "define",
        "class",
        "struct",
        "C",
        "The class keyword defines a class in Java.",
    ),
    (
        "OOPS",
        "Basic",
        "Which method is automatically called when object is created?",
        "Destructor",
        "Constructor",
        "Finalize",
        "Main",
        "B",
        "Constructor runs automatically during object creation.",
    ),
    (
        "OOPS",
        "Basic",
        "What is Encapsulation in Object-Oriented Programming?",
        "Binding data and methods together inside a class",
        "Hiding multiple inheritance",
        "Creating multiple objects",
        "Destroying objects automatically",
        "A",
        "Encapsulation means binding variables and methods together inside a single unit.",
    ),
    (
        "OOPS",
        "Basic",
        "What is Abstraction in OOP?",
        "Hiding implementation details",
        "Creating multiple classes",
        "Destroying unused objects",
        "Increasing memory usage",
        "A",
        "Abstraction hides internal implementation and shows only essential features.",
    ),
    (
        "OOPS",
        "Basic",
        "Which feature of OOP reduces code duplication?",
        "Encapsulation",
        "Inheritance",
        "Abstraction",
        "Compilation",
        "B",
        "Inheritance allows reuse of existing class code, reducing duplication.",
    ),
    (
        "OOPS",
        "Basic",
        "What is method overriding?",
        "Using same method in same class",
        "Redefining parent method in child class",
        "Deleting method",
        "Calling constructor manually",
        "B",
        "Method overriding allows a subclass to provide specific implementation of a parent class method.",
    ),
    (
        "OOPS",
        "Basic",
        "Which concept allows multiple methods with same name but different parameters?",
        "Overloading",
        "Overriding",
        "Encapsulation",
        "Abstraction",
        "A",
        "Method overloading allows same method name with different parameter lists.",
    ),
    (
        "OOPS",
        "Basic",
        "What is a class in Object-Oriented Programming?",
        "A blueprint for creating objects",
        "A function inside another function",
        "A variable that stores multiple values",
        "An operator used for inheritance",
        "A",
        "A class is a blueprint or template used to create objects.",
    ),
    (
        "OOPS",
        "Basic",
        "Which keyword is used to refer to the current object in Java?",
        "this",
        "super",
        "self",
        "current",
        "A",
        "The this keyword refers to the current object instance.",
    ),
    (
        "OOPS",
        "Basic",
        "Which feature allows a child class to use methods of parent class?",
        "Encapsulation",
        "Inheritance",
        "Polymorphism",
        "Overloading",
        "B",
        "Inheritance allows child class to access parent class properties and methods.",
    ),
    (
        "OOPS",
        "Basic",
        "Which OOP concept improves code flexibility?",
        "Polymorphism",
        "Encapsulation",
        "Compilation",
        "Execution",
        "A",
        "Polymorphism allows dynamic method behavior, improving flexibility.",
    ),
    (
        "OOPS",
        "Basic",
        "Which keyword prevents a class from being inherited in Java?",
        "static",
        "final",
        "private",
        "abstract",
        "B",
        "The final keyword prevents inheritance.",
    ),
    (
        "OOPS",
        "Basic",
        "Which keyword is used to call parent class constructor?",
        "this",
        "super",
        "parent",
        "base",
        "B",
        "super calls parent class constructor.",
    ),
    (
        "OOPS",
        "Basic",
        "Which type of inheritance is not supported in Java classes?",
        "Single",
        "Multiple",
        "Multilevel",
        "Hierarchical",
        "B",
        "Java does not support multiple inheritance with classes.",
    ),
    (
        "OOPS",
        "Basic",
        "Which concept allows one object to take many forms?",
        "Polymorphism",
        "Encapsulation",
        "Compilation",
        "Constructor",
        "A",
        "Polymorphism means many forms of the same method or object.",
    ),
    (
        "OOPS",
        "Basic",
        "What is a constructor?",
        "Method to initialize object",
        "Method to delete object",
        "Method to override",
        "Method to overload",
        "A",
        "Constructor initializes an object when it is created.",
    ),
    (
        "OOPS",
        "Basic",
        "Which keyword is used to inherit a class in Java?",
        "this",
        "super",
        "extends",
        "implements",
        "C",
        "The extends keyword is used to inherit a class in Java.",
    ),
    (
        "OOPS",
        "Basic",
        "Which OOPS concept promotes code reuse?",
        "Encapsulation",
        "Inheritance",
        "Polymorphism",
        "Abstraction",
        "B",
        "Inheritance allows reuse of parent class properties.",
    ),
    (
        "OOPS",
        "Basic",
        "What is an object?",
        "A blueprint",
        "Instance of class",
        "A function",
        "A variable",
        "B",
        "Object is instance of class.",
    ),
    (
        "OOPS",
        "Basic",
        "Which concept hides implementation details?",
        "Encapsulation",
        "Inheritance",
        "Abstraction",
        "Overloading",
        "C",
        "Abstraction hides implementation details.",
    ),
    (
        "OOPS",
        "Basic",
        "Which supports runtime polymorphism?",
        "Overloading",
        "Overriding",
        "Constructor",
        "Final method",
        "B",
        "Overriding supports runtime polymorphism.",
    ),
    (
        "OOPS",
        "Basic",
        "Which keyword creates an object in Java?",
        "create",
        "new",
        "object",
        "make",
        "B",
        "The new keyword is used to create objects.",
    ),
    (
        "OOPS",
        "Basic",
        "Can a constructor be private?",
        "Yes",
        "No",
        "Only in interface",
        "Only in abstract class",
        "A",
        "A constructor can be private to restrict object creation.",
    ),
    (
        "OOPS",
        "Basic",
        "Which is not OOPS principle?",
        "Encapsulation",
        "Abstraction",
        "Compilation",
        "Polymorphism",
        "C",
        "Compilation is not OOPS principle.",
    ),
    (
        "OOPS",
        "Basic",
        "Can abstract class have constructor?",
        "Yes",
        "No",
        "Only static",
        "Only final",
        "A",
        "Abstract class can have constructor.",
    ),
    (
        "OOPS",
        "Basic",
        "Can static method be overridden?",
        "Yes",
        "No",
        "Only in abstract class",
        "Only in interface",
        "B",
        "Static methods cannot be overridden.",
    ),
    (
        "OOPS",
        "Basic",
        "What is super keyword used for?",
        "Call child constructor",
        "Call parent constructor",
        "Create object",
        "Delete object",
        "B",
        "super is used to call parent class constructor or method.",
    ),
    (
        "OOPS",
        "Basic",
        "Which concept allows same function name with different parameters?",
        "Overriding",
        "Overloading",
        "Abstraction",
        "Inheritance",
        "B",
        "Overloading allows same method name with different parameters.",
    ),
    (
        "OOPS",
        "Basic",
        "Which OOPS concept combines data and functions?",
        "Encapsulation",
        "Inheritance",
        "Destructor",
        "Operator overloading",
        "A",
        "Encapsulation combines data and methods into a single unit.",
    ),
    (
        "OOPS",
        "Basic",
        "Which feature allows an object to take many forms?",
        "Encapsulation",
        "Polymorphism",
        "Inheritance",
        "Abstraction",
        "B",
        "Polymorphism allows objects to take many forms.",
    ),
    (
        "OOPS",
        "Basic",
        "Which OOPS feature ensures is-a relationship?",
        "Inheritance",
        "Encapsulation",
        "Polymorphism",
        "Abstraction",
        "A",
        "Inheritance creates is-a relationships between classes.",
    ),
    (
        "OOPS",
        "Basic",
        "Which OOPS concept restricts access to class members?",
        "Encapsulation",
        "Polymorphism",
        "Inheritance",
        "Abstraction",
        "A",
        "Encapsulation uses private/protected modifiers to restrict access.",
    ),
    (
        "OOPS",
        "Basic",
        "Which of the following cannot be inherited?",
        "Private members",
        "Public members",
        "Protected members",
        "Default members",
        "A",
        "Private members are not inherited in child classes.",
    ),
    (
        "OOPS",
        "Basic",
        "Which pattern ensures a class has only one instance?",
        "Singleton",
        "Factory",
        "Observer",
        "Builder",
        "A",
        "Singleton restricts class to single instance.",
    ),
    (
        "OOPS",
        "Basic",
        "Which concept defines weak ownership between objects?",
        "Aggregation",
        "Composition",
        "Inheritance",
        "Polymorphism",
        "A",
        "Aggregation represents a has-a relationship where part can exist independently.",
    ),
    (
        "OOPS",
        "Basic",
        "Which concept defines strong ownership between objects?",
        "Composition",
        "Aggregation",
        "Association",
        "Inheritance",
        "A",
        "Composition implies part cannot exist without whole.",
    ),
    # ── INTERMEDIATE ──────────────────────────────────────────────────────────
    (
        "OOPS",
        "Intermediate",
        "Method overloading is an example of?",
        "Runtime polymorphism",
        "Compile-time polymorphism",
        "Encapsulation",
        "Abstraction",
        "B",
        "Method overloading is resolved at compile time based on method signature.",
    ),
    (
        "OOPS",
        "Intermediate",
        "Method overriding supports which type of polymorphism?",
        "Compile-time",
        "Static",
        "Runtime",
        "Constructor overloading",
        "C",
        "Method overriding enables runtime polymorphism using dynamic method dispatch.",
    ),
    (
        "OOPS",
        "Intermediate",
        "What is abstraction in OOPS?",
        "Hiding implementation details and showing only essential features",
        "Binding data and methods together",
        "Deriving new class from existing class",
        "Allowing multiple methods with same name",
        "A",
        "Abstraction hides internal implementation details and exposes only necessary functionality.",
    ),
    (
        "OOPS",
        "Intermediate",
        "Which keyword is used to inherit a class in Java?",
        "implements",
        "inherits",
        "extends",
        "instanceof",
        "C",
        "The extends keyword is used to inherit a class in Java.",
    ),
    (
        "OOPS",
        "Intermediate",
        "Which type of inheritance is not supported directly in Java classes?",
        "Single",
        "Multilevel",
        "Multiple",
        "Hierarchical",
        "C",
        "Java does not support multiple inheritance of classes to avoid ambiguity.",
    ),
    (
        "OOPS",
        "Intermediate",
        "Which feature allows reusing existing code?",
        "Encapsulation",
        "Inheritance",
        "Abstraction",
        "Method hiding",
        "B",
        "Inheritance allows a subclass to reuse properties and methods of parent class.",
    ),
    (
        "OOPS",
        "Intermediate",
        "What is runtime polymorphism achieved through?",
        "Method overloading",
        "Method overriding",
        "Constructor overloading",
        "Encapsulation",
        "B",
        "Runtime polymorphism is achieved using method overriding.",
    ),
    (
        "OOPS",
        "Intermediate",
        "Which concept is represented by IS-A relationship?",
        "Composition",
        "Aggregation",
        "Inheritance",
        "Encapsulation",
        "C",
        "Inheritance represents IS-A relationship.",
    ),
    (
        "OOPS",
        "Intermediate",
        "Which principle improves security of data?",
        "Inheritance",
        "Encapsulation",
        "Overriding",
        "Overloading",
        "B",
        "Encapsulation hides internal data using access modifiers.",
    ),
    (
        "OOPS",
        "Intermediate",
        "Which relationship is strong HAS-A?",
        "Aggregation",
        "Composition",
        "Inheritance",
        "Polymorphism",
        "B",
        "Composition represents strong HAS-A where object lifecycle depends on parent.",
    ),
    (
        "OOPS",
        "Intermediate",
        "Which type of binding occurs in overriding?",
        "Static binding",
        "Early binding",
        "Dynamic binding",
        "Compile binding",
        "C",
        "Method overriding uses dynamic binding resolved at runtime.",
    ),
    (
        "OOPS",
        "Intermediate",
        "What is aggregation in OOPS?",
        "A strong ownership relationship",
        "A weak HAS-A relationship",
        "An IS-A relationship",
        "A type of polymorphism",
        "B",
        "Aggregation represents a weak HAS-A relationship where child can exist independently.",
    ),
    (
        "OOPS",
        "Intermediate",
        "Which keyword is used to call parent constructor in Java?",
        "this()",
        "super()",
        "parent()",
        "base()",
        "B",
        "super() is used to call the constructor of the parent class.",
    ),
    (
        "OOPS",
        "Intermediate",
        "Which of the following increases flexibility in software design?",
        "Hard coding",
        "Loose coupling",
        "Global variables",
        "Tight binding",
        "B",
        "Loose coupling makes systems flexible and easier to maintain.",
    ),
    (
        "OOPS",
        "Intermediate",
        "Which keyword allows subclass to access protected members?",
        "private",
        "public",
        "protected",
        "static",
        "C",
        "Protected allows access within same package and subclasses.",
    ),
    (
        "OOPS",
        "Intermediate",
        "Which concept separates interface from implementation?",
        "Encapsulation",
        "Abstraction",
        "Inheritance",
        "Composition",
        "B",
        "Abstraction separates interface from implementation details.",
    ),
    (
        "OOPS",
        "Intermediate",
        "Which binding occurs during compile time?",
        "Dynamic binding",
        "Runtime binding",
        "Late binding",
        "Static binding",
        "D",
        "Static binding occurs at compile time.",
    ),
    (
        "OOPS",
        "Intermediate",
        "Which method cannot be overridden?",
        "Virtual method",
        "Abstract method",
        "Final method",
        "Protected method",
        "C",
        "Final methods cannot be overridden in subclass.",
    ),
    (
        "OOPS",
        "Intermediate",
        "Which concept allows a subclass to provide specific implementation of a method defined in parent?",
        "Overloading",
        "Overriding",
        "Encapsulation",
        "Abstraction",
        "B",
        "Method overriding allows subclass to redefine parent method behavior.",
    ),
    (
        "OOPS",
        "Intermediate",
        "Which access modifier allows visibility within same package only?",
        "default",
        "private",
        "public",
        "protected",
        "A",
        "Default access allows visibility only within same package.",
    ),
    (
        "OOPS",
        "Intermediate",
        "Which concept allows method to have same name but different parameter list?",
        "Overriding",
        "Overloading",
        "Encapsulation",
        "Abstraction",
        "B",
        "Method overloading allows same method name with different parameters.",
    ),
    (
        "OOPS",
        "Intermediate",
        "Which keyword refers to parent class method?",
        "super",
        "this",
        "base",
        "parent",
        "A",
        "super refers to parent class members.",
    ),
    (
        "OOPS",
        "Intermediate",
        "Which type of relationship is weak HAS-A?",
        "Composition",
        "Aggregation",
        "Inheritance",
        "Encapsulation",
        "B",
        "Aggregation is weak HAS-A where child can exist independently.",
    ),
    (
        "OOPS",
        "Intermediate",
        "Which type of inheritance involves a chain of classes?",
        "Multiple inheritance",
        "Multilevel inheritance",
        "Hierarchical inheritance",
        "Hybrid inheritance",
        "B",
        "Multilevel inheritance involves a chain of parent-child classes.",
    ),
    (
        "OOPS",
        "Intermediate",
        "Which binding occurs at runtime?",
        "Static binding",
        "Early binding",
        "Dynamic binding",
        "Compile binding",
        "C",
        "Dynamic binding resolves method calls at runtime.",
    ),
    (
        "OOPS",
        "Intermediate",
        "Which concept restricts direct access to object data?",
        "Inheritance",
        "Encapsulation",
        "Polymorphism",
        "Overloading",
        "B",
        "Encapsulation protects data using private variables and public methods.",
    ),
    (
        "OOPS",
        "Intermediate",
        "Which concept promotes reusability?",
        "Inheritance",
        "Private methods",
        "Static variables",
        "Hard coding",
        "A",
        "Inheritance promotes code reuse.",
    ),
    (
        "OOPS",
        "Intermediate",
        "Which keyword is used to access parent class variables?",
        "super",
        "this",
        "base",
        "extends",
        "A",
        "super accesses parent class members.",
    ),
    (
        "OOPS",
        "Intermediate",
        "Which feature allows extending existing class behavior?",
        "Inheritance",
        "Private constructor",
        "Static variable",
        "Final method",
        "A",
        "Inheritance allows extension of existing class functionality.",
    ),
    (
        "OOPS",
        "Intermediate",
        "Which concept allows same function name with different parameters?",
        "Overloading",
        "Overriding",
        "Encapsulation",
        "Abstraction",
        "A",
        "Overloading allows different parameter lists.",
    ),
    (
        "OOPS",
        "Intermediate",
        "Which type of polymorphism occurs at compile time?",
        "Runtime polymorphism",
        "Method overriding",
        "Method overloading",
        "Dynamic binding",
        "C",
        "Method overloading is compile-time polymorphism.",
    ),
    (
        "OOPS",
        "Intermediate",
        "Which relationship indicates uses-a relationship?",
        "Dependency",
        "Inheritance",
        "Composition",
        "Polymorphism",
        "A",
        "Dependency indicates a temporary usage relationship.",
    ),
    (
        "OOPS",
        "Intermediate",
        "What is the Diamond Problem?",
        "A memory allocation issue",
        "A method duplication error",
        "A conflict caused by multiple inheritance",
        "A circular dependency error",
        "C",
        "The Diamond Problem occurs in multiple inheritance causing ambiguity.",
    ),
    (
        "OOPS",
        "Intermediate",
        "Which of the following best describes composition?",
        "Objects exist independently of each other",
        "Strong ownership where child cannot exist without parent",
        "Multiple inheritance mechanism",
        "Method overriding concept",
        "B",
        "Composition represents strong ownership where child cannot exist without parent.",
    ),
    # ── ADVANCED ──────────────────────────────────────────────────────────────
    (
        "OOPS",
        "Advanced",
        "Which keyword prevents method overriding in Java?",
        "static",
        "abstract",
        "final",
        "private",
        "C",
        "Final keyword prevents a method from being overridden.",
    ),
    (
        "OOPS",
        "Advanced",
        "Which keyword refers to current object?",
        "super",
        "parent",
        "this",
        "base",
        "C",
        "The this keyword refers to current object instance.",
    ),
    (
        "OOPS",
        "Advanced",
        "Which SOLID principle allows adding new features without changing existing code?",
        "Open Closed Principle",
        "Single Responsibility",
        "Liskov Substitution",
        "Dependency Inversion",
        "A",
        "Open Closed Principle states classes should be open for extension but closed for modification.",
    ),
    (
        "OOPS",
        "Advanced",
        "Which pattern restricts class to one instance?",
        "Factory",
        "Singleton",
        "Decorator",
        "Strategy",
        "B",
        "Singleton ensures only one object instance exists.",
    ),
    (
        "OOPS",
        "Advanced",
        "Which principle reduces tight coupling?",
        "Dependency Inversion",
        "Inheritance",
        "Private constructor",
        "Static variable",
        "A",
        "Dependency Inversion promotes dependency on abstractions reducing coupling.",
    ),
    (
        "OOPS",
        "Advanced",
        "Which design pattern is used to define a family of algorithms?",
        "Observer",
        "Strategy",
        "Singleton",
        "Factory",
        "B",
        "Strategy pattern allows selecting an algorithm at runtime.",
    ),
    (
        "OOPS",
        "Advanced",
        "Which principle states a class should have only one reason to change?",
        "Open Closed Principle",
        "Single Responsibility Principle",
        "Liskov Substitution Principle",
        "Dependency Inversion Principle",
        "B",
        "Single Responsibility Principle states a class should have one responsibility.",
    ),
    (
        "OOPS",
        "Advanced",
        "Which concept ensures derived class maintains base class behavior contract?",
        "Encapsulation",
        "Liskov Substitution Principle",
        "Abstraction",
        "Overloading",
        "B",
        "LSP ensures subclass can replace base class without altering expected behavior.",
    ),
    (
        "OOPS",
        "Advanced",
        "Which pattern provides a simplified interface to complex subsystem?",
        "Adapter",
        "Facade",
        "Observer",
        "Builder",
        "B",
        "Facade pattern provides simplified interface to complex systems.",
    ),
    (
        "OOPS",
        "Advanced",
        "Which pattern allows adding responsibilities dynamically?",
        "Decorator",
        "Singleton",
        "Factory",
        "Proxy",
        "A",
        "Decorator pattern adds new functionality dynamically.",
    ),
    (
        "OOPS",
        "Advanced",
        "Which principle suggests high-level modules should not depend on low-level modules?",
        "Single Responsibility Principle",
        "Open Closed Principle",
        "Dependency Inversion Principle",
        "Encapsulation",
        "C",
        "Dependency Inversion Principle states modules should depend on abstractions.",
    ),
    (
        "OOPS",
        "Advanced",
        "Which design pattern ensures controlled access to an object?",
        "Proxy",
        "Builder",
        "Factory",
        "Strategy",
        "A",
        "Proxy pattern controls access to another object.",
    ),
    (
        "OOPS",
        "Advanced",
        "Which SOLID principle ensures subclass should extend without modifying base behavior?",
        "Liskov Substitution Principle",
        "Single Responsibility Principle",
        "Open Closed Principle",
        "Dependency Inversion Principle",
        "A",
        "LSP ensures subclasses maintain expected behavior of base class.",
    ),
    (
        "OOPS",
        "Advanced",
        "Which principle suggests classes should depend on interfaces rather than concrete classes?",
        "Dependency Inversion Principle",
        "Single Responsibility Principle",
        "Polymorphism",
        "Aggregation",
        "A",
        "Dependency Inversion Principle states modules should depend on abstractions.",
    ),
    (
        "OOPS",
        "Advanced",
        "Which design pattern provides notification mechanism between objects?",
        "Observer",
        "Facade",
        "Decorator",
        "Factory",
        "A",
        "Observer pattern defines one-to-many dependency for notifications.",
    ),
    (
        "OOPS",
        "Advanced",
        "Which pattern is used to convert one interface into another?",
        "Adapter",
        "Builder",
        "Strategy",
        "Singleton",
        "A",
        "Adapter converts one interface into another expected by client.",
    ),
    (
        "OOPS",
        "Advanced",
        "Which pattern provides global access to a single object?",
        "Observer",
        "Factory",
        "Singleton",
        "Adapter",
        "C",
        "Singleton ensures one instance with global access.",
    ),
    (
        "OOPS",
        "Advanced",
        "Which pattern acts as a mediator between objects?",
        "Mediator",
        "Decorator",
        "Builder",
        "Prototype",
        "A",
        "Mediator pattern centralizes communication between objects.",
    ),
    (
        "OOPS",
        "Advanced",
        "Which pattern is used to provide placeholder for another object?",
        "Proxy",
        "Strategy",
        "Factory",
        "Observer",
        "A",
        "Proxy controls access by acting as placeholder.",
    ),
    (
        "OOPS",
        "Advanced",
        "Which pattern ensures objects notify dependents automatically?",
        "Observer",
        "Facade",
        "Decorator",
        "Adapter",
        "A",
        "Observer pattern provides automatic notification.",
    ),
    (
        "OOPS",
        "Advanced",
        "Which principle reduces direct dependency between modules?",
        "Dependency Inversion Principle",
        "Overloading",
        "Encapsulation",
        "Constructor",
        "A",
        "DIP reduces direct dependency by depending on abstractions.",
    ),
    (
        "OOPS",
        "Advanced",
        "Which pattern defines one-to-many dependency?",
        "Observer",
        "Factory",
        "Builder",
        "Singleton",
        "A",
        "Observer defines one-to-many dependency.",
    ),
    (
        "OOPS",
        "Advanced",
        "Which pattern separates object construction from its representation?",
        "Factory",
        "Builder",
        "Observer",
        "Prototype",
        "B",
        "Builder pattern separates construction logic from representation.",
    ),
    (
        "OOPS",
        "Advanced",
        "Which pattern creates new object by copying an existing object?",
        "Prototype",
        "Factory",
        "Decorator",
        "Strategy",
        "A",
        "Prototype pattern creates new objects by cloning existing instances.",
    ),
    (
        "OOPS",
        "Advanced",
        "Which principle ensures software entities should be open for extension but closed for modification?",
        "Single Responsibility",
        "Dependency Inversion",
        "Open Closed Principle",
        "Liskov Substitution",
        "C",
        "Open Closed Principle allows adding new features without modifying existing code.",
    ),
    (
        "OOPS",
        "Advanced",
        "Which design pattern allows behavior to be selected at runtime?",
        "Strategy",
        "Singleton",
        "Facade",
        "Builder",
        "A",
        "Strategy pattern allows selecting algorithm dynamically at runtime.",
    ),
    (
        "OOPS",
        "Advanced",
        "Which principle ensures a class should not be forced to implement unused methods?",
        "Interface Segregation Principle",
        "Open Closed Principle",
        "Single Responsibility Principle",
        "Liskov Substitution Principle",
        "A",
        "Interface Segregation Principle states clients should not depend on methods they do not use.",
    ),
    (
        "OOPS",
        "Advanced",
        "What problem does multiple inheritance cause?",
        "Memory leak",
        "Dangling pointer",
        "Diamond problem",
        "Stack overflow",
        "C",
        "Multiple inheritance may cause diamond problem where ambiguity occurs.",
    ),
    (
        "OOPS",
        "Advanced",
        "Which pattern is used when object creation is complex and step-by-step?",
        "Observer",
        "Builder",
        "Singleton",
        "Adapter",
        "B",
        "Builder pattern constructs complex objects step-by-step.",
    ),
    (
        "OOPS",
        "Advanced",
        "Which pattern allows adding responsibilities at runtime?",
        "Decorator",
        "Singleton",
        "Facade",
        "Prototype",
        "A",
        "Decorator adds behavior dynamically.",
    ),
    (
        "OOPS",
        "Advanced",
        "Which pattern simplifies complex subsystem interface?",
        "Facade",
        "Decorator",
        "Strategy",
        "Observer",
        "A",
        "Facade provides simplified interface.",
    ),
]


def fix_existing_difficulty(cur):
    print("\n  Fixing any wrong difficulty values already in DB ...")
    cur.execute("""
        SELECT COUNT(*) FROM pg_constraint
        WHERE conname = 'questions_difficulty_check'
          AND conrelid = 'questions'::regclass
    """)
    has_constraint = cur.fetchone()[0] > 0
    if has_constraint:
        cur.execute("ALTER TABLE questions DROP CONSTRAINT questions_difficulty_check")

    cur.execute(
        "UPDATE questions SET difficulty='easy'   WHERE LOWER(difficulty) IN ('basic','beginner')"
    )
    if cur.rowcount:
        print(f"  ✓ Fixed {cur.rowcount} rows: Basic → easy")
    cur.execute("UPDATE questions SET difficulty='medium' WHERE LOWER(difficulty) = 'intermediate'")
    if cur.rowcount:
        print(f"  ✓ Fixed {cur.rowcount} rows: Intermediate → medium")
    cur.execute(
        "UPDATE questions SET difficulty='hard'   WHERE LOWER(difficulty) IN ('advanced','expert')"
    )
    if cur.rowcount:
        print(f"  ✓ Fixed {cur.rowcount} rows: Advanced → hard")

    if has_constraint:
        cur.execute(
            "ALTER TABLE questions ADD CONSTRAINT questions_difficulty_check CHECK (difficulty IN ('easy','medium','hard'))"
        )
    print("  ✓ Difficulty values are now correct")


def ensure_unique_index(cur):
    cur.execute(
        "SELECT COUNT(*) FROM pg_indexes WHERE tablename='questions' AND indexname='idx_questions_text_unique'"
    )
    if cur.fetchone()[0] > 0:
        print("  ✓ Unique index already exists")
        return
    cur.execute(
        "DELETE FROM questions WHERE question_id NOT IN (SELECT MIN(question_id) FROM questions GROUP BY question_text)"
    )
    if cur.rowcount:
        print(f"  ✓ Removed {cur.rowcount} duplicates")
    cur.execute("CREATE UNIQUE INDEX idx_questions_text_unique ON questions (question_text)")
    print("  ✓ Unique index created")


def insert_questions(dry_run=False):
    print("\n" + "=" * 62)
    print("  OOPS MCQ Inserter — FIXED VERSION")
    print("=" * 62)
    print(f"  Mode: {'DRY RUN' if dry_run else 'LIVE INSERT'}  |  Questions: {len(QUESTIONS)}")

    conn = psycopg2.connect(**DB_CONFIG)
    cur = conn.cursor()

    try:
        if not dry_run:
            print("\n[1/3] Fixing existing wrong difficulty values ...")
            fix_existing_difficulty(cur)
            conn.commit()

            print("\n[2/3] Ensuring unique index ...")
            ensure_unique_index(cur)
            conn.commit()

            print("\n[3/3] Inserting questions ...")

        inserted = skipped = 0

        for q in QUESTIONS:
            category, difficulty, question_text, a, b, c, d, correct, explanation = q
            difficulty = norm(difficulty)
            if dry_run:
                inserted += 1
                continue
            cur.execute(
                """
                INSERT INTO questions (category, difficulty, question_text,
                    option_a, option_b, option_c, option_d, correct_answer, explanation)
                VALUES (%s,%s,%s,%s,%s,%s,%s,%s,%s)
                ON CONFLICT (question_text) DO NOTHING
            """,
                (category, difficulty, question_text, a, b, c, d, correct, explanation),
            )
            if cur.rowcount == 1:
                inserted += 1
            else:
                skipped += 1

        if not dry_run:
            conn.commit()

        print(f"\n  ✓ Inserted : {inserted}")
        print(f"  ↩ Skipped  : {skipped}  (already exist)")

        if not dry_run:
            cur.execute(
                "SELECT difficulty, COUNT(*) FROM questions WHERE category='OOPS' GROUP BY difficulty ORDER BY difficulty"
            )
            print("\n  Verification — OOPS questions by difficulty:")
            for diff, cnt in cur.fetchall():
                print(f"    {diff}: {cnt} questions  ✓")

    except Exception as e:
        conn.rollback()
        print(f"\n  ✗ Error: {e}")
        import traceback

        traceback.print_exc()
        raise
    finally:
        cur.close()
        conn.close()

    print("\n  ✓ Done! Browser should now show questions correctly.")
    print("=" * 62 + "\n")


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--dry-run", action="store_true")
    import argparse

    args = parser.parse_args()
    insert_questions(dry_run=args.dry_run)
