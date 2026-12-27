-- Run in a fresh PostgreSQL database. Synthetic data only.
BEGIN;
CREATE TABLE internal_trades (trade_id text PRIMARY KEY, instrument text NOT NULL, quantity integer NOT NULL CHECK(quantity>0), price numeric(14,2) NOT NULL CHECK(price>=0), trade_date date NOT NULL);
CREATE TABLE broker_confirms (trade_id text PRIMARY KEY, quantity integer NOT NULL CHECK(quantity>0), price numeric(14,2) NOT NULL CHECK(price>=0));
CREATE TABLE reconciliation_breaks (trade_id text PRIMARY KEY, instrument text NOT NULL, break_amount numeric(14,2) NOT NULL, break_date date NOT NULL, status text NOT NULL CHECK(status IN ('Open','Closed')));
CREATE TABLE settlements (trade_id text PRIMARY KEY, asset_class text NOT NULL, settlement_status text NOT NULL CHECK(settlement_status IN ('Settled','Pending','Failed')), settlement_date date NOT NULL);
INSERT INTO internal_trades VALUES
('T1','INDEX FUT',10,100,CURRENT_DATE-1),('T2','INDEX FUT',20,200,CURRENT_DATE-1),('T3','INDEX FUT',30,300,CURRENT_DATE-1),('T4','INDEX FUT',40,400,CURRENT_DATE-1),('T5','INDEX FUT',50,500,CURRENT_DATE-1);
INSERT INTO broker_confirms VALUES ('T1',10,100),('T2',21,200),('T3',30,301),('T4',41,401),('T6',60,600);
INSERT INTO reconciliation_breaks VALUES ('T2','INDEX FUT',200,CURRENT_DATE-15,'Open'),('T3','INDEX FUT',30,CURRENT_DATE-45,'Open'),('T4','INDEX FUT',440,CURRENT_DATE-95,'Open'),('T5','INDEX FUT',500,CURRENT_DATE-65,'Closed');
INSERT INTO settlements VALUES ('T1','Futures','Settled',CURRENT_DATE),('T2','Futures','Pending',CURRENT_DATE),('T3','Futures','Failed',CURRENT_DATE),('T4','Options','Settled',CURRENT_DATE),('T5','Options','Settled',CURRENT_DATE);
COMMIT;
