using System.ComponentModel;
using System.Linq;
using System.Security.Cryptography.X509Certificates;

namespace project_OOPC_
{
    internal class Program
    {
        static void Main(string[] args)
        {
            List<course> courses = new List<course>();
            List<Question> question = new List<Question>();
            admin admin=new admin("admin@gmail.com",1234);
            Teachers teachers=new Teachers("ali","teachergmail.com","Egypt",5,10);
            List<student> stud=new List<student>();
            List<Quiz> quizzes=new List<Quiz>();
            student studen = new student(1, "kholoud", "kholoud@gmail.com", 90);
            stud.Add(studen);
            course course = new course("back", 97, 8, "light");
            courses.Add(course);
            Quiz quiz1= new Quiz("gfuk",9,8,course);
            teachers.Quiz.Add(quiz1);
            Adminservice adminservice = new Adminservice(admin);
            teachers.assigncourse(course);
            studen.enroll(course);
            Quiz quiz = teachers.createQuiz("oop", 20,30, course);
            Question question1 = new TrueFalseQuestion("class is  blueprint?"," true");

            quiz.AddQuestion(question1);
            quiz.AddQuestion(new MCQQuestion("oop means", "obj"));
            List<result> results = new List<result>();
            result result=new result(question1,studen, quiz,09);
            results.Add(result);
            if (adminservice.login())
            {
                adminservice.addCourse(teachers);
            adminservice.viewCourses();
            }
            //return all course names with their teacher names and category
            var data = courses.Select(c => new
            {
                c.CName,
                teachername = c.TName.Tname != null ? c.TName.Tname : "no teacher",
                c.Category
            });
            foreach (var item in data)
            {
                Console.WriteLine($"{item.CName},{item.teachername},{item.Category}");
            }
            //return all quiz names with the number of question in each quiz
            var qu = teachers.Quiz.Select(q => new
            {
                q.name,
                qui=q.Question.Count
            }); foreach (var item in qu)
            {
                Console.WriteLine($"{item.name},{item.qui}");
            }
            // return all questions for a specific quiz
            string quizname = "oop";
            var d = teachers.Quiz.Where(q => q.name == quizname).SelectMany(q => q.Question);
            foreach (var item in d)
            {
                Console.WriteLine(item.text);
            }
            //return all student names and the course name they are enrolled in for a specific course
            string st = "oop";
            var w = stud.SelectMany(s=>s.courses.
                Where(c => c.CName == st).Select(c=>new
            {
               r= s.name,
                course.CName
            }));
            foreach (var item in w)
            {
                Console.WriteLine($"{item.CName},{item.r}");
            }
            //return all number of quizzes in a specific course
            string co = "oop";
            var num=courses.Where(c=>c.CName==co).Select(c=>c.quizzes.Count);
            Console.WriteLine("course name :",co);
            // return all courses with thier teatcher includeing courses that have no teacher assigned
            var a = courses.Select(c => new
            {
                c.CName,
                t = teachers.Tname != null ? teachers.Tname : "no teacher"
            });
            foreach (var item in a)
            {
                Console.WriteLine($"course name :{item.CName},teacher name :{item.t}");
            }
            // calculate the average quuiz duration
            var av = teachers.Quiz.Average(q => q.Duration);
            Console.WriteLine(av);
            // calculate the average student score per quiz
            var da = results.GroupBy(r => r.quiz.name).Select(g => new
            {
                z = g.Key,
                Ave = g.Average(x => x.score)
            });
            foreach (var item in da)
            {
                Console.WriteLine($"key :{item.z}/ average= {item.Ave}");
            }
            //show student name , student answer correct answer and score per quiz
            var an = results.Select(r => new
            {
               name= r.student.name,
              text=  r.question1.text,
                corect=r.question1.correctanswer,
              scor=  r.score
            });
            foreach(var i in an)
            {
                Console.WriteLine($"student name :{i.name}, text:{i.text}, scor {i.scor}, correct answer{i.corect}");
            }
            //Get courses with more than 5 students
            var get = courses.Where(c => c.students.Count > 5);
            foreach(var i in get)
            {
                Console.WriteLine("course name :"+i.CName);
            }
           // Get courses that have quizzes
            var getquiz = courses.Where(c => c.quizzes.Count > 0);
            foreach(var i in getquiz)
            {
                Console.WriteLine("course name :", i.CName);
            }
            //Generate a report that shows how a specific student performed across quizzes and courses.Student Name, Course Name , Quiz Name, Total Score ,and Result(Pass / Fail)
            string stude = "kholoud";
            var report = results.Where(r => r.student.name == stude).Select(r => new
            {
                sn = r.student.name,
                qn=r.quiz.name,
                cn=r.quiz.course.CName,
                c=r.score>=50?"pass":"fail"

            });
            foreach(var i in report)
            {
                Console.WriteLine($"student name :{i.sn}  \n quiz name: {i.qn} \n  course name:{i.cn}, result :{i.c}");
            }

            Console.ReadKey();

        }

    }
    class admin
    {
       // int id;
        public string Email;
        public int password;
        public admin(string email, int pas)
        {
            Email = email;
            password = pas;
        }
    }
    class Adminservice
    {
        admin d;
        public Adminservice (admin admin)
        {
            d = admin;
        }

        public List<course> courses = new List<course>();
        public List<Teachers> teachers1 = new List<Teachers>();
        public List<student> student = new List<student >();
       
        public bool login()
        {
            Console.WriteLine("Enter Email and Password");
            string email = Console.ReadLine();
            int pas = int.Parse(Console.ReadLine());
            if (d.Email == email && d.password == pas)
            {
                Console.WriteLine("loggin successful");
                return true;
            }
                Console.WriteLine("loggin error");
            return false;
        }
        public void addCourse(Teachers t)
        {

            Console.WriteLine("enter course name");
            string cName = Console.ReadLine();
            Console.WriteLine("enter Duration");
            int Duration = int.Parse(Console.ReadLine());
            Console.WriteLine("enter Number of Lessons");
            int NumLesssons = int.Parse(Console.ReadLine());
            Console.WriteLine("enter Category");
            string Category = Console.ReadLine();
           
            course c = new course(cName, Duration, NumLesssons, Category);
            t.assigncourse(c);

            courses.Add(c);
            Console.WriteLine("course added");
        }
        public void viewCourses()
        {
            foreach (var c in courses)
            {


                Console.WriteLine("Course Name : " + c.CName);
                Console.WriteLine("Teacher Name : " + c.TName);
                Console.WriteLine("Duration : " + c.Duration);
                Console.WriteLine("Number of Lessons : " + c.NumLesssons);
                Console.WriteLine("Category : " + c.Category);
            }

        }
        public void ViewTeachers()
        {
            foreach (var item in teachers1)
            {
                Console.WriteLine(item.Tname);
                Console.WriteLine(item.Email);
                Console.WriteLine(item.Title);
                Console.WriteLine(item.NumCOURSES);
                Console.WriteLine(item.numQuizzes);
                foreach (var item1 in item.course)
                {
                    Console.WriteLine(item1.CName);
                }
                foreach (var item2 in item.Quiz)
                {
                    Console.WriteLine(item2.name);
                }

            }
        }
        public void viewStudents()
        {
            foreach (var s in student)
            {
                Console.WriteLine(s.name);
                Console.WriteLine(s.email);
                Console.WriteLine(s.Grade);
                foreach (var item in s.courses)
                {
                    Console.WriteLine(item.CName);
                }
                foreach (var item in s.quiz)
                {
                    Console.WriteLine(item.name);
                }
            }
        }

    }
    class course
    {
        public string CName;
        public int Duration;
        public Teachers TName;
        public int NumLesssons;
        public string Category;
        public List<student> students= new List<student>();
        public List<Quiz> quizzes= new List<Quiz>();
        public course(string name, int dur, int NumLes, string Cat)
        {
            CName = name;
            Duration = dur;
            NumLesssons = NumLes;
            Category = Cat;
        }
        public void addquiz (Quiz q)
        {
            quizzes.Add(q);
        }
        public void AddStudent(student s)
        {
            students.Add(s);
        }

    }
    class Teachers
    {
        public string Tname;
        public string Email;
        public string Title;
        public int NumCOURSES;
        public int numQuizzes;
       public List<course> course = new List<course>();
       public List<Quiz> Quiz = new List<Quiz>();
        public Teachers(string tname, string email, string title, int numCOURSES, int numQuizzes)
        {
            Tname = tname;
            Email = email;
            Title = title;
            NumCOURSES = numCOURSES;
            this.numQuizzes = numQuizzes;

        }
        public void assigncourse(course c)
        {
            course.Add(c);
            c.TName = this;
        }
        public Quiz createQuiz (string name,int d,int du,course c)
        {
            Quiz q = new Quiz(name, d,du, c);
            Quiz.Add(q);
            c.quizzes.Add(q);
            c.addquiz(q);
            return q;
        }
    }
    class Quiz
    {
        public string name;
        public int id;
        public int Duration;
        public course course;
        public List<Question> Question = new List<Question>();

        public List<result> results = new List<result>();

        public Quiz(string name, int d,int du, course c)
        {
            this.name = name;
            id = d;
           course = c;
            Duration = du;

        }

        public void AddQuestion(Question q)
        {
            Question.Add(q);
        }
    }
    class student
    {
        public string name;
        public int id;
        public string email;
        public int Grade;
        public List<course> courses = new List<course>();
        public List<Quiz> quiz = new List<Quiz>();
        public student(int id, string name, string email, int g)
        {
            this.id = id;
            this.name = name;
            this.email = email;
            Grade = g;
        }
        public void enroll(course c)
        {
            courses.Add(c);
            c.AddStudent(this);
        }
    }
    abstract class Question
    {
        public string text;
        public string correctanswer;
        public Question(string text, string correctanswer)
        {

            this.text = text;
            this.correctanswer = correctanswer;
        }
        public abstract bool checkanswer(string answer);
    }
    class TrueFalseQuestion : Question
    {
        public TrueFalseQuestion(string text, string answer) : base(text, answer) { }
        public override bool checkanswer(string answer)
        {
            return answer == correctanswer;

        }
    }

    class MCQQuestion : Question
    {
        public List<string> choices= new List<string>();
        public MCQQuestion(string text, string answer) : base(text, answer) { }
        public override bool checkanswer(string answer)
        {
            return answer == correctanswer;

        }
        class shortAnswerQuestion: Question
        {
            public shortAnswerQuestion(string text, string answer) : base(text, answer) { }
            public override bool checkanswer(string answer)
            {
                return answer == correctanswer;

            }
        }
    }
    class result
    {
        public Quiz quiz;
        public Question question1;
        public student student;
        public int score;
        public result(Question question1,student student, Quiz quiz, int s)
        {
            this.student = student;
            this.quiz=quiz;
            this.question1 = question1;
            score = s;
        }
    }
}
