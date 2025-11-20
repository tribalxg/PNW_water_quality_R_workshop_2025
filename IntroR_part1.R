#### Top Material ----------------------------------------------------------

# PNW Tribal Water Quality Conference 2025
# Thursday, 20 November 2025

# Workshop: Introduction to R for Environmental Data
# Instructors: Angie Reed, Jan Ng, Mark Nepf



#### 1. Why Use R? ---------------------------------------------------------

# 1. It's reproducible (and can help with automating repetitive tasks)
# 2. It's transparent (so it's clear what exact steps were taken)
# 3. R is good at working with relatively large datasets 
# 4. R is good for statistics and plotting
# 5. R & RStudio are free, open-source, and cross-platform


###### 1.2 Initial set-up instructions ----

# 1. Create a folder just for this workshop (on your Desktop, or somewhere easy for you to find)
# 2. Save all files we use in this workshop to the folder you created
# 3. Launch (open) the RStudio software



#### 2. Orientation to R Studio, R scripts, and Comments/navigation --------

###### 2.1 RStudio panes ----

# Can be maximized/collapsed for easier viewing. 
# Can be rearranged by:
#    a. clicking on the 'Workspace Panes' icon
#    b. going to 'Tools' --> 'Global Options' --> 'Pane Layout'


###### 2.2 R scripts ----

# R scripts (filename.R) are a form of plain text file (no fancy formatting)

# Create new scripts by:
#    a. clicking on the 'New File' icon (top right, green plus sign)
#    b. going to 'File' --> 'New File' --> 'R Script'

# Feel free to code along in a new script for practice


###### 2.3 Commenting ----

# Hashtags indicate comments, they will not be treated as code
# Handy for commenting, taking notes, or temporarily skipping portions of code

# Syntax:

# comment
## comment


###### 2.4 Navigating within documents ----

# Navigate between sections (headings/subheadings) by:
#    a. clicking the 'Show document outline' icon (top right of Source pane)
#    b. using the drop-down menu at the bottom left of the Source pane


# Headings and subheadings are preceded by hashtags and followed by 4+ trailing hashtags or dashes

# Syntax:

# heading -------
#### heading ----


###### subheading (6+ hashtags in front) ----



#### 3. Running code, basic operations, and function notation --------------

###### 3.1 Running code ----

# You can run calculations directly in the 'Console' pane
# Example: try typing '2+2' in the Console and hitting 'Enter'


# To run code in an R script:
# Place your cursor anywhere in the line of code that you want to run (or highlight a section of code), then:
#    a. hit 'CTRL + Enter' (Windows/Linux) or 'Cmd + Enter' (Mac)
#    b. click on the 'Run' icon (top right of Source pane)

4+4


###### 3.2 Basic operators ----

# plus: +
# minus: -
# multiply: *
# divide: /
# power: ^

# Type basic calculations as you would into a graphing calculator or an entry in Excel

2*5


# R will auto-complete parentheses
# Start typing an open-parenthesis '(' and note how the close-parenthesis appears automatically:

# (2+6)*2


# Try it out!
# Type a simple math calculation and then run the line of code




# R will auto-wrap parentheses around highlighted text (code or comments) as well
# Highlight the '2+6' portion of the code below, and then type an open-parenthesis '('

2+6*2

# Note that R will also auto-complete and auto-wrap quotation marks " "



###### 3.3 Assigning variables ----

# The classic operator for assigning variables in for R is '<-'
# These days, one can also use the equals symbol '='

# Syntax:

#    Variable_Name <- value we're giving it


# Take the letter 'a' and give it the value of '2'
# After assigning the value, run 'a' by itself to ask R to give the value of 'a'

a <- 2
a


# You can also assign mathematical expressions/calculations to a variable name

longer <- (2+6)*2
longer


# And you can also assign variables to other variables

combo <- a + longer
combo


# Under the 'Environment' pane, you should now be able to view the variable and its value

# In R, variable names are case-sensitive

# Variable names that are commonly avoided because they show up in functions: c, i, x, y

# Try it out!
# Pick any number (or words/letters, as long as they're in quotes) and assign it to a variable name of your choice




###### 3.4 Function notation ----

# Syntax for how functions are written: 
#   Function_name( inputs/arguments )


# The function 'round()' will round an input value to the nearest specified number of digits

round(pi, 5)

# To view the inputs for a function, you can:
#    a. wait for R to pull up a preview as you type 'round('
#    b. look through the official documentation (search online or in the 'Help' tab of the 'Files' pane)


# Once you know what the inputs are named, you can also write them in whatever order you wish

round(digits=5, x=pi)


# You can apply functions to outputs from other functions

# The 'c()', or 'concatenate' function, binds objects together into a single set

some_numbers <- c(round(digits=5, x=pi), round(digits=2, x=100.222222))
some_numbers


# Try it out!
# Use the 'c()' function to create a set of numbers (type a list of numbers separated by commas), and/or words (as long as they're in quotes, and again separate each item using commas) and then assign the output to a variable name of your choice





# For longer functions with lots of inputs, it's common to separate portions onto different lines to make it easier to understand

# The 'sort()' function takes a set of numbers and sorts it into ascending order (or descending, if you adjust the inputs)

# longer version of function
sort(c(round(digits=2, x=pi), round(digits=2, x=100.222222), 1:10))

  # the colon ':' in '1:10' asks for all the integers from 1 to 10


# easier to understand version
sort(
  c(round(digits=2, x=pi), 
    round(digits=2, x=100.222222), 
    1:10)
  )




#### 4. Saving scripts, File paths, and Working directories ----------------

###### 4.1 Saving scripts ----

# Rule zero of coding: save your code frequently

# Common methods for saving work:
#    a. Go to 'File' --> 'Save'
#    b. Use the keyboard shortcut 'CTRL + s' / 'Cmd + s'
#    c. Hit the 'Save current document' icon



###### 4.2 Full file paths ----

# File paths indicate the location of a file on your computer (i.e., which sequence of folders to look through in order to get to the file)

# When you import data into R, or if you create files to export, you use file paths to tell R where to look for the file / where to save it


# 'Full' file paths:
#    These start with a root/base drive on your computer
#    On Windows, this is usually 'Local Disk (C:)', symbolized 'C:/'
#    On Macs, this is often symbolized with a tilde '~/'


# One easy way to get a full file path:
#    1. Go to the 'Files' pane of RStudio

#    2. Navigate to the folder you want 
#     --> if you don't already see the folder you're aiming for, 
#         try clicking the three dots '...' on the top right of the 'Files' 
#         pane)

#    3. Select the folder you want, then click the blue gear icon  
#       ('More file commands') at the top of the 'Files' pane

#    4. Select 'Copy Folder Path to Clipboard'


# Try it! Find and paste the full file path for this 'IntroR_part1' R script below:





###### 4.3 Relative File Paths ----

# Depending on how many sub-folders you have, files paths can get really long, and you might not want to insert so much text each time.


# Example:
# The 'read.csv()' function is one way to import CSV (comma-separated value) spreadsheet files

# Use 'read.csv()' to import the water quality data from Site 1


# Version 1: Full file path
# VariableName <- read.csv("Full file path")


wq_data_1a <- read.csv("C:/Users/Jan/Desktop/PNW_TribalWQConference_IntroR/water_quality_data_Site_1.csv")



# Version 2: Relative file path 
# VariableName <- read.csv("./shorter file path")

# the period '.' inside of the parentheses ("./") stands for your working directory, which is a base folder that you specify beforehand

getwd() # Find out what your working directory currently is

# If you want a different working directory, you can set it
setwd("C:/Users/Jan/Desktop/PNW_TribalWQConference_IntroR")

# Thereafter, starting a file path with "./" inserts that working directory at the beginning of the file path

wq_data_1b <- read.csv("./water_quality_data_Site_1.csv")

# If you happen to keep all your files for a given project in the same folder, relative file paths can keep your code a little cleaner



###### 4.4 TAB-complete for file paths ----

# File paths can be long to type and easy to misspell

# Shortcut! Use the 'TAB' (key on keyboard) after each slash '/' to select and complete file paths quickly and accurately

# Demonstration:





# Try it!
# Import the water quality data for Site 2 using full and relative file paths; use TAB-complete as needed





