create database bank_analysis;
use bank_analysis;

##Create table to store the data 
CREATE TABLE IF NOT EXISTS bank_details (
	Account_ID	Varchar(10)	,
Bank_Name	Varchar(15)	,
Branch_Name	Varchar(15)	,
Center_Id	Varchar(15)	,
City	Varchar(15)	,
Age 	Varchar(15)	,
Caste	Varchar(15)	,
Client_id	Varchar(5)	,
Client_Name	Varchar(50)	,
Close_Client	Varchar(5)	,
Closed_Date	Varchar(20)	,
Credif_Officer_Name	Varchar(50)	,
Date_of_Birth	Varchar(20)	,
Disb_By	Varchar(50)	,
Disbursement_Date	Varchar(20)	,
Disbursement_Date_Year Varchar(5)	,
Gender_ID	Varchar(15)	,
Home_Ownership	Varchar(15)	,
Loan_Status	Varchar(15)	,
Loan_Transferdate	Varchar(15)	,
NextMeetingDate	Varchar(20)	,
Product_Code	Varchar(15)	,
Grade	Varchar(15)	,
Sub_Grade	Varchar(15)	,
Product_Id	Varchar(10)	,
Purpose_Category	Varchar(25)	,
Region_Name	Varchar(25)	,
Religion	Varchar(25)	,
Verification_Status	Varchar(25)	,
State_Abbr	Varchar(5)	,
State_Name	Varchar(25)	,
Tranfer_Logic	Varchar(25)	,
Is_Delinquent_Loan	Varchar(5)	,
Is_Default_Loan	Varchar(5)	,
Age_T	int	,
Delinq_2_Yrs	int	,
Application_Type	Varchar(25)	,
Loan_Amount	decimal(16,2)	,
Funded_Amount	decimal(16,2)	,
Funded_Amount_Inv	decimal(16,2)	,
Term	int	,
Int_Rate	decimal(10,5)	,
Total_Pymnt	decimal(15,2)	,
Total_Pymnt_inv	decimal(15,2)	,
Total_Rec_Prncp	decimal(15,2)	,
Total_Fees 	decimal(15,2)	,
Total_Rrec 	decimal(5,3)	,
Total_Rec_Late_fee	decimal(5,3)	,
Recoveries	decimal(6,3)	,
Collection_Recovery_fee	decimal(6,3)	
    );
    
##Script to load data from csv file to SQL table    
LOAD DATA LOCAL INFILE "C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/For_SQL.csv" 
INTO TABLE bank_details 
FIELDS TERMINATED BY ','  
ENCLOSED BY '"' 
LINES TERMINATED BY '\r\n' 
IGNORE 1 LINES;

##Count the number of records imported in the table
select count(*) from bank_details;
 
  

## Update all the date columns that are in text format
SET SQL_SAFE_UPDATES = 0;
UPDATE bank_details
SET closed_date = STR_TO_DATE(closed_date, '%d-%m-%Y');

/*Date_of_Birth
Disbursement_Date
NextMeetingDate*/
## Few records are blank so set it to null
UPDATE bank_details
SET date_of_birth = NULL
WHERE TRIM(date_of_birth) = '';

UPDATE bank_details
SET NextMeetingDate = NULL
WHERE TRIM(NextMeetingDate) = '';


UPDATE bank_details
SET Disbursement_Date = STR_TO_DATE(Disbursement_Date, '%d-%m-%Y');

ALTER TABLE bank_details
MODIFY COLUMN closed_date DATE,
MODIFY COLUMN date_of_birth DATE,
MODIFY COLUMN nextmeetingdate DATE,
MODIFY COLUMN Disbursement_Date DATE;


SHOW COLUMNS FROM bank_details;




