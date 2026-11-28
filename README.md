# Employee Registration in Java

A Java web exercise for registering an employee's name, role and salary through a JSP form.

> Academic exercise from a shared coursework folder. The original interface and identifiers are in Portuguese. The original error page credits Gerson.

---

## 🎓 Context

The exercise follows a form submission through a Java servlet to an employee model. Accepted records stay in memory for the lifetime of the running application.

## 📁 Folders

- [Project](Project/) contains the NetBeans web application and its Ant build configuration.
- [Java source](Project/src/java/) contains the employee model and request controller.
- [Web pages](Project/web/) contains the registration form, employee list, error page and stylesheet.

## 🛠️ Tech Stack

Java 8, Java EE 7 Web, Java Servlets, JSP, CSS, Apache Ant and NetBeans.

## 🎖️ Features

The form collects a name, role and salary. The employee model accepts salaries greater than 1,000 and up to 10,000 inclusive. The controller routes invalid submissions to the error page.

---

## 🖥️ How to Run

Open the `Project` folder in NetBeans with Java Web support. Configure JDK 8 and a Java EE 7-compatible GlassFish server, select the server in Project Properties and run the application. Open `/controle` under the deployed application's context path to view the form and employee list. Use fictional entries when trying the exercise.

The form, successful registration and salary validation were also tested on Tomcat 9 with JSTL 1.2.
