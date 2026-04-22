# DescriptiveStats

I created **DescriptiveStats** as an R package to demonstrate the complete process
of R package development, starting from installing R on my laptop to building,
documenting, testing, and using a custom package for descriptive statistics.

This README describes the full workflow I followed, including the challenges I
encountered during testing and how I resolved them.

1. Installing R

To begin the task, I first installed R on my laptop.
1.1. I visited the Comprehensive R Archive Network (CRAN):
   https://cran.r-project.org/
1.2. I selected the version appropriate for my operating system (Windows).
1.3. I downloaded and installed R using the default settings.

2. Installing RStudio

To make working with R easier, I installed RStudio, which is an integrated
development environment for R.

2.1. I downloaded RStudio Desktop from:
   https://posit.co/download/rstudio-desktop/
2.2. I installed RStudio using the default options.
2.3. I opened RStudio after the installation was complete.

Next, I installed the R packages required for package development:
install.packages(c("devtools", "usethis", "roxygen2", "testthat"))

4. Creating the R Package
4.1. getwd() , reviewing the path that I am currently stay
4.2. setwd("x:xxxpath/xxx/DescriptiveStats")
4.3. Create the package structure: devtools::create("DescriptiveStats")
	DESCRIPTION --. Add the description of the R project
	NAMESPACE ---> Documentation is written using Roxygen2 comments (#') above each function. Documentation and the NAMESPACE file are generated using: devtools::documents()
	 export(calc_mean)
	  export(calc_median)
	  export(calc_mode)
	  export(calc_q1)
	  export(calc_q3)
	  export(calc_iqr)
	R/ ----> Inside this, I wrote the R instructions

4.4. tests/ ---> The testing framework testthat is used to validate the function
I wrote tests to compare the output of each function with known expected values.
usethis::use_testthat()
usethis::use_test("descriptive-stats")

5. Create readme.md file:
usethis::use_readme_md() --->used to document all the process to generate this R project

6. Running Tests and Final Checks
devtools::load_all() --> to upload all package
devtools::test() --> to execute all test
devtools::check() --> to run all package

7. Using the Package:
"library(DescriptiveStats)

x <- c(1, 2, 2, 3, 4, 5, 5, 5, 6, 10)

calc_mean(x)
calc_median(x)
calc_mode(x)
calc_q1(x)
calc_q3(x)
calc_iqr(x)"


Result:
I was following the task in question one, however the real result is not the real that you are in the document:

Failed tests:
Failure ('test_data.R:4:3'): Descriptive functions data
Expected `calc_mean(x)` to equal 3.3.
Differences:
1/1 mismatches
[1] 4.3 - 3.3 == 1

Failure ('test_data.R:7:3'): Descriptive functions data
Expected `calc_q1(x)` to equal 2.5.
Differences:
names for target but not for current

Failure ('test_data.R:8:3'): Descriptive functions data
Expected `calc_q3(x)` to equal 5.5.
Differences:
names for target but not for current

Failure ('test_data.R:9:3'): Descriptive functions data
Expected `calc_iqr(x)` to equal 3.
Differences:
names for target but not for current

[ FAIL 4 | WARN 0 | SKIP 0 | PASS 2 ]
> expect_equal(calc_mean(x), 3.3)
Error: object 'x' not found
> devtools::test()
ℹ Testing descriptiveStats
✔ | F W  S  OK | Context

⠏ |          0 | data                                                           
✖ | 4        2 | data.

Once the expected values were updated to reflect the correct results, all tests passed and the overall status changed to PASS.
