-- scott
create table address (
   num     number not null,
   name    varchar2(20),
   addr    varchar2(200),
   zipcode varchar2(7),
   tel     varchar2(20),
   constraint address_pk
      primary key ( num )
         using index (
            create unique index address_pk1 on
               address (
                  num
               asc )
         ) enable
);


create sequence "SCOTT"."ADDRESS_SEQ" minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 start with 1 nocache noorder nocycle nokeep noscale global