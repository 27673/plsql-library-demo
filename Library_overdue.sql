   SET SERVEROUTPUT ON
declare
  -- 1. RECORD definition
   type borrower_rec is record (
         member_id    number,
         member_name  varchar2(40),
         book_title   varchar2(80),
         days_overdue number
   );

  -- 2. COLLECTION (associative array indexed by member_id)
   type overdue_list_type is
      table of borrower_rec index by pls_integer;
   overdue_list overdue_list_type;
   idx          pls_integer;
begin
   overdue_list(7).member_id := 7;
   overdue_list(7).member_name := 'Mrs. Jane Smith';
   overdue_list(7).book_title := 'Birdwatching in the Countryside';
   overdue_list(7).days_overdue := 4;
   overdue_list(12).member_id := 12;
   overdue_list(12).member_name := ' Timothy ';
   overdue_list(12).book_title := 'The Secret Railway';
   overdue_list(12).days_overdue := 42;   -- very late!

   overdue_list(3).member_id := 3;
   overdue_list(3).member_name := 'Mr. John Doe';
   overdue_list(3).book_title := 'Mending Fences and Gates';
   overdue_list(3).days_overdue := 9;

  -- Edge case: no one late?
   if overdue_list.count = 0 then
      goto all_returned_on_time;
   end if;
   dbms_output.put_line('=== Weekly Overdue Reminder ===');
   dbms_output.put_line(' ');
   idx := overdue_list.first;
   while idx is not null loop

    -- Extreme case: more than 30 days → special handling
      if overdue_list(idx).days_overdue > 30 then
         goto serious_reminder;
      end if;
      dbms_output.put_line(overdue_list(idx).member_name
                           || ' – "'
                           || overdue_list(idx).book_title
                           || '" – '
                           || overdue_list(idx).days_overdue
                           || ' days late – Fine: '
                           || overdue_list(idx).days_overdue * 5 || ' cents');

      goto continue_loop;
      << serious_reminder >> dbms_output.put_line('*** URGENT *** '
                                                  || overdue_list(idx).member_name
                                                  || ' is '
                                                  || overdue_list(idx).days_overdue
                                                  || ' days late with "'
                                                  || overdue_list(idx).book_title || '" → Please visit the library today!');

      << continue_loop >> idx := overdue_list.next(idx);
   end loop;

   goto final_section;
   << all_returned_on_time >> dbms_output.put_line('Wonderful news! Every book was returned on time this week!');
   << final_section >> dbms_output.put_line(' ');
   dbms_output.put_line('Total overdue borrowers today: ' || overdue_list.count);
end;
/