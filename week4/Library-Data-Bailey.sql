INSERT INTO csci601.publisher (name, address, phone)
VALUES ('Ravan Publishing Co.',
        '150 Greenwich Street, 62nd Floor, New York, NY 10007',
        '8001234567')
ON CONFLICT (name) DO NOTHING;

INSERT INTO csci601.book (book_id, title, publisher_name)
VALUES ('978-3-1127-0132-8',
        'How To Be Awesome',
        'Ravan Publishing Co.')
ON CONFLICT (book_id) DO NOTHING;

INSERT INTO csci601.book_authors (book_id, author_name)
VALUES ('978-3-1127-0132-8',
        'Dr. John Ravan')
ON CONFLICT (book_id, author_name) DO NOTHING;

INSERT INTO csci601.library_branch (branch_id, branch_name, address)
VALUES ('2fa6ab1c-c220-46a8-9d86-75465377822a',
        'Citadel Branch',
        '171 Moultrie Street, Charleston, SC 29409')
ON CONFLICT (branch_id) DO NOTHING;

INSERT INTO csci601.borrower (card_no, name, address, phone)
VALUES ('6308631052859352',
        'Alex Bailey',
        '66 George Street, Charleston, SC 29424',
        '8431234567')
ON CONFLICT (card_no) DO NOTHING;

INSERT INTO csci601.book_copies (book_id, branch_id, no_of_copies)
VALUES ('978-3-1127-0132-8',
        '2fa6ab1c-c220-46a8-9d86-75465377822a',
        10)
ON CONFLICT (book_id, branch_id) DO NOTHING;

INSERT INTO csci601.book_loans (book_id, branch_id, card_no, date_out, due_date)
VALUES ('978-3-1127-0132-8',
        '2fa6ab1c-c220-46a8-9d86-75465377822a',
        '6308631052859352',
        CURRENT_DATE,
        CURRENT_DATE + INTERVAL '14 days')
ON CONFLICT (book_id, branch_id, card_no, date_out) DO NOTHING;
