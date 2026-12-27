const students = [
  {
    id: 1,
    name: "Rahul Patil",
    email: "rahul@gmail.com",
    course: "MERN Stack",
    marks: 85,
    city: "Pune",
    isActive: true,
  },
  {
    id: 2,
    name: "Priya Sharma",
    email: "priya@gmail.com",
    course: "Java",
    marks: 92,
    city: "Mumbai",
    isActive: true,
  },
  {
    id: 3,
    name: "Amit Deshmukh",
    email: "amit@gmail.com",
    course: "Python",
    marks: 68,
    city: "Pune",
    isActive: false,
  },
  {
    id: 4,
    name: "Sneha Joshi",
    email: "sneha@gmail.com",
    course: "MERN Stack",
    marks: 75,
    city: "Nashik",
    isActive: true,
  },
  {
    id: 5,
    name: "Rohan Shinde",
    email: "rohan@gmail.com",
    course: "Java",
    marks: 55,
    city: "Mumbai",
    isActive: true,
  },
  {
    id: 6,
    name: "Neha Pawar",
    email: "neha@gmail.com",
    course: "Python",
    marks: 88,
    city: "Pune",
    isActive: true,
  },
];


//1. Display all student records.

console.log("1\. All Student Records:");
console.log(students);

// 2. Display only the name, email and course of each student using the map() method.

const studentDetails = students.map((student) => {
    return {
        name: student.name,
        email: student.email,
        course: student.course
    };
});

console.log("2. Name, Email, and Course:");
console.log(studentDetails);

// 3. Display all students enrolled in the MERN Stack course using the filter() method.

const mernStudents = students.filter((student) => {
    return student.course === "MERN Stack";
});

console.log("3. MERN Stack Students:");
console.log(mernStudents);

//4. Display all students who have scored more than 75 marks using the filter() method.

const topScorers = students.filter((student) => {
    return student.marks > 75;
});

console.log("4. Students with Marks Greater Than 75:");
console.log(topScorers);

//5. Find the student whose ID is 3 using the find() method.

const studentId3 = students.find((student) => {
    return student.id === 3;
});

console.log("5. Student with ID 3:");
console.log(studentId3);

//6. Sort students by their marks in descending order using the sort() method

const sortedByMarks = [...students].sort((a, b) => {
    return b.marks - a.marks;
});

console.log("6. Students Sorted by Marks (Descending):");
console.log(sortedByMarks);

//7. Display the names of all students in uppercase using the map() method.

const upperCaseNames = students.map((student) => {
    return student.name.toUpperCase();
});

console.log("7. Student Names in Uppercase:");
console.log(upperCaseNames);