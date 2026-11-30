# SwagLabs-RobotFramework-Tests
Robot Framework test automation for Swag Labs (sauceemo.com) – Laurea Fundamentals of Functional Testing group project
Anthony Ha, Oona Kärkkäinen, Joachim Pehkonen (Team 13)

**Project/application description**

The name of the application is Swag Labs. Swag Labs is a demo online shopping website designed for software testing. Users can browse different products, such as clothes, bags and bike lights. The primary users are customers who want to browse products and shop online.

The main functionalities of the application include user login and logout, browsing products, viewing product details and sorting products by name or by price. Users can also add and remove products from the shopping cart. The application allows users to complete the checkout process by entering their personal information, reviewing their order and completing the purchase.

**Testing Objectives**

The objective of this project is to verify that the main user journeys of Swag Labs work correctly. Including login, product browsing, shopping cart and checkout. The aim is to automate frequently repeated test scenarios using Robot Framework and Playwright. Scope

**Our scope during this project is to focus on these topics:**

Login with valid credentials
Login with invalid credentials
View products
Adding products to the shopping cart
Removing products from the shopping cart
Successful checkout
Checkout with missing information
Verify order confirmation
Test approaches

**End-to-end:** 

We test complete user flow from start to finish, for example login – add product – checkout – order complete.

**Positive testing:** 

We check that the application works correctly with valid credentials. Example logging with standarduser and adding a product to a cart.

**Negative testing:** 

We check that the application handles invalid inputs correctly, for example logging in with locked_out_user or leaving checkout fields empty and the right error message is shown.

**Manual and automated testing**

Test cases are first run manually, and the most important and repeatable ones are automated with Robot Framework or Playwright.

**Test-design techniques**

The test design techniques used in this project are equivalence partitioning, error guessing and use case testing. Equivalence partitioning is used to divide inputs into valid and invalid groups, such as correct and incorrect login credentials or missing checkout information. Error guessing helps identify possible problems, such as errors caused by common user mistakes. Use case testing focuses on complete user journeys, such as logging in, adding products to the shopping cart and completing the checkout process.

**Test assumptions**

Swag Labs is available during the testing period.
The test users (standard_user, problem_user, locked_out_user) and the password (secret_sauce) stay the same.
All team members have Robotframework installed and can use the shared GitHub repository.

**Risks**

The demo site (Swag Labs) is down or slow, so tests cannot be run.
GitHub access problems. A team member cannot push their commits to the shared repository.
Limited time. The team has other courses and deadlines at the same time.
Robot Framework and Playwright installation or version problems on team members' computers.

**Test scenarios:**

**Authentication (Joachim):** Test case 1 (TS-01) Login with correct credentials


**Products and Shopping Cart (Anthony):** Test case 4(TS-06) Remove product from cart

**Products and Shopping Cart (Anthony):** Test case 3(TS-05) Add product to cart


**Checkout (Oona):** Test case 1 (TS-07) Successful checkout with valid information

**Checkout (Oona):** Additional test: Checkout with missing postal code


