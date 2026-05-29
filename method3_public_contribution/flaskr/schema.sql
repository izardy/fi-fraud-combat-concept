-- DROP TABLES INDIVIDUALLY (SQLite requirement)
DROP TABLE IF EXISTS comments;
DROP TABLE IF EXISTS product;
DROP TABLE IF EXISTS product1_transactions;
DROP TABLE IF EXISTS product2_transactions;
DROP TABLE IF EXISTS scammer;
DROP TABLE IF EXISTS user;
 
 
CREATE TABLE "user" (
	"id"			INTEGER NOT NULL,
	"username"		TEXT NOT NULL UNIQUE,
	"password"		TEXT,
	"firstname"		TEXT,
	"lastname"		TEXT,
	"gender"		TEXT,
	"dob"			TEXT,
	"ic"			INTEGER UNIQUE,
	"phone"			INTEGER,
	"email"			TEXT UNIQUE,
	"address1"		NUMERIC,
	"address2"		TEXT,
	"postcode"		TEXT,
	"area"			TEXT,
	"state"			TEXT,
	"country"		TEXT,
	"productID"		INTEGER,
	"productNAME"	TEXT,
	"accountID"		INTEGER,
	PRIMARY KEY("id" AUTOINCREMENT)
);

CREATE TABLE "comments" (
	"id"			INTEGER NOT NULL,
	"comment"		TEXT NOT NULL,
	"scammer_id"	INTEGER NOT NULL,
	"user_id"		INTEGER NOT NULL,
	"created_at"	TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
	FOREIGN KEY("scammer_id") REFERENCES "scammer"("id"),
	FOREIGN KEY("user_id") REFERENCES "user"("id"),
	PRIMARY KEY("id" AUTOINCREMENT)
);

CREATE TABLE "product" (
	"id"	INTEGER NOT NULL,
	"productNAME"	TEXT NOT NULL,
	PRIMARY KEY("id" AUTOINCREMENT)
);

CREATE TABLE "product1_transactions" (
	"id"	INTEGER NOT NULL,
	"accountID"		INTEGER,
	"date"	TEXT,
	"transactionTYPE"	TEXT,
	"description"	TEXT,
	"Amount"	REAL,
	"accountBAL"	REAL,
	"category"	TEXT,
	"status"	TEXT,
	PRIMARY KEY("id" AUTOINCREMENT)
);

CREATE TABLE "product2_transactions" (
	"id"	INTEGER NOT NULL,
	"accountID"		INTEGER,
	"transactionDATE"	TEXT,
	"transactionTYPE"	TEXT,
	"description"	TEXT,
	"amount"	REAL,
	PRIMARY KEY("id" AUTOINCREMENT)
);

CREATE TABLE "scammer" (
	"id"	INTEGER NOT NULL,
	"scammerName"	TEXT,
	"contact"	TEXT,
	"platform"	TEXT,
	"reportedDate"	TEXT,
	"recordedDate"	TEXT,
	"bankAccount"	TEXT,
	"bankName"	TEXT,
	"bankAccountName"	TEXT,
	"sourceReport1"	TEXT,
	"sourceReport2"	TEXT,
	"sourceReport3"	TEXT,
	"tiktokID"	TEXT,
	"facebookID"	TEXT,
	"twitterID"	TEXT,
	"instagramID"	TEXT,
	"telegramID"	TEXT,
	"reporterID"	INTEGER,
	PRIMARY KEY("id" AUTOINCREMENT)
);

--UPDATE 'productID(1)-transactions'
--SET status = (SELECT COALESCE(status, 'Completed')
  --                 FROM 'productID(1)-transactions'
    --               WHERE status IS NULL);
