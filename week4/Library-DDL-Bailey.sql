CREATE SCHEMA IF NOT EXISTS csci601;

CREATE TABLE IF NOT EXISTS csci601.publisher (
            name        VARCHAR(255) PRIMARY KEY,
            address     VARCHAR(255),
            phone       VARCHAR(10)
);

-- book_id is an ISBN-13 with dashes
CREATE TABLE IF NOT EXISTS csci601.book (
            book_id          VARCHAR(17) PRIMARY KEY,
            title            VARCHAR(255) NOT NULL,
            publisher_name   VARCHAR(255) NOT NULL,

            CONSTRAINT ck_book_isbn_format
                CHECK (book_id ~ '^[0-9]{3}-[0-9]-[0-9]{4}-[0-9]{4}-[0-9]$'),

            CONSTRAINT fk_book_publisher
                FOREIGN KEY (publisher_name)
                    REFERENCES csci601.publisher(name)
                    ON UPDATE CASCADE
                    ON DELETE RESTRICT
);

CREATE TABLE IF NOT EXISTS csci601.book_authors (
            book_id      VARCHAR(17) NOT NULL,
            author_name  VARCHAR(255) NOT NULL,

            CONSTRAINT pk_book_authors
                PRIMARY KEY (book_id, author_name),

            CONSTRAINT fk_book_authors_book
                FOREIGN KEY (book_id)
                    REFERENCES csci601.book(book_id)
                    ON UPDATE CASCADE
                    ON DELETE CASCADE
);

-- branch_id is a UUID
CREATE TABLE IF NOT EXISTS csci601.library_branch (
            branch_id     VARCHAR(36) PRIMARY KEY,
            branch_name   VARCHAR(255) NOT NULL,
            address       VARCHAR(255) NOT NULL,

            CONSTRAINT uq_library_branch_name UNIQUE (branch_name)
);

CREATE TABLE IF NOT EXISTS csci601.borrower (
            card_no   CHAR(16) PRIMARY KEY,
            name      VARCHAR(255) NOT NULL,
            address   VARCHAR(255) NOT NULL,
            phone     VARCHAR(10),

            CONSTRAINT ck_card_no_16_digits
                CHECK (card_no ~ '^[0-9]{16}$')
);

CREATE TABLE IF NOT EXISTS csci601.book_copies (
           book_id        VARCHAR(17) NOT NULL,
           branch_id      VARCHAR(36) NOT NULL,
           no_of_copies   INTEGER NOT NULL DEFAULT 0,

           CONSTRAINT pk_book_copies
               PRIMARY KEY (book_id, branch_id),

           CONSTRAINT ck_book_copies_nonneg
               CHECK (no_of_copies >= 0),

           CONSTRAINT fk_book_copies_book
               FOREIGN KEY (book_id)
                   REFERENCES csci601.book(book_id)
                   ON UPDATE CASCADE
                   ON DELETE CASCADE,

           CONSTRAINT fk_book_copies_branch
               FOREIGN KEY (branch_id)
                   REFERENCES csci601.library_branch(branch_id)
                   ON UPDATE CASCADE
                   ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS csci601.book_loans (
          book_id     VARCHAR(17) NOT NULL,
          branch_id   VARCHAR(36) NOT NULL,
          card_no     CHAR(16) NOT NULL,
          date_out    DATE NOT NULL DEFAULT CURRENT_DATE,
          due_date    DATE NOT NULL,

          CONSTRAINT pk_book_loans
              PRIMARY KEY (book_id, branch_id, card_no, date_out),

          CONSTRAINT ck_book_loans_due_after_out
              CHECK (due_date >= date_out),

          CONSTRAINT fk_book_loans_book
              FOREIGN KEY (book_id)
                  REFERENCES csci601.book(book_id)
                  ON UPDATE CASCADE
                  ON DELETE CASCADE,

          CONSTRAINT fk_book_loans_branch
              FOREIGN KEY (branch_id)
                  REFERENCES csci601.library_branch(branch_id)
                  ON UPDATE CASCADE
                  ON DELETE CASCADE,

          CONSTRAINT fk_book_loans_borrower
              FOREIGN KEY (card_no)
                  REFERENCES csci601.borrower(card_no)
                  ON UPDATE CASCADE
                  ON DELETE RESTRICT
);
