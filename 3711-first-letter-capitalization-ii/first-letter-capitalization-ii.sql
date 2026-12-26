
WITH RECURSIVE cte AS
(
    -- Anchor member
    SELECT
        content_id,
        content_text,
        1 AS pos,
        1 AS word_start,

        CASE
            WHEN REGEXP_SUBSTR(content_text, '^[^ ]+')
                 REGEXP '^[A-Za-z]'
            THEN 0
            ELSE 1
        END AS preserve_word,

        CASE
            WHEN REGEXP_SUBSTR(content_text, '^[^ ]+')
                 REGEXP '^[A-Za-z]+(-[A-Za-z]+)+$'
            THEN 1
            ELSE 0
        END AS is_hyphenated

    FROM user_content

    UNION ALL

    -- Recursive member
    SELECT
        content_id,
        content_text,
        pos + 1,

        CASE
            WHEN SUBSTRING(content_text, pos, 1) = ' '
            THEN pos + 1
            ELSE word_start
        END,

        CASE
            WHEN SUBSTRING(content_text, pos, 1) = ' '
            THEN
                CASE
                    WHEN REGEXP_SUBSTR(
                        SUBSTRING(content_text, pos + 1),
                        '^[^ ]+'
                    ) REGEXP '^[A-Za-z]'
                    THEN 0
                    ELSE 1
                END
            ELSE preserve_word
        END,

        CASE
            WHEN SUBSTRING(content_text, pos, 1) = ' '
            THEN
                CASE
                    WHEN REGEXP_SUBSTR(
                        SUBSTRING(content_text, pos + 1),
                        '^[^ ]+'
                    ) REGEXP '^[A-Za-z]+(-[A-Za-z]+)+$'
                    THEN 1
                    ELSE 0
                END
            ELSE is_hyphenated
        END

    FROM cte
    WHERE pos < CHAR_LENGTH(content_text)
),

converted AS
(
    SELECT
        content_id,
        content_text,
        pos,

        CASE
            -- Preserve spaces
            WHEN SUBSTRING(content_text, pos, 1) = ' '
                THEN ' '

            -- Preserve the entire word if it starts
            -- with a special character
            WHEN preserve_word = 1
                THEN SUBSTRING(content_text, pos, 1)

            -- First character of the word
            WHEN pos = word_start
                THEN UPPER(SUBSTRING(content_text, pos, 1))

            -- Capitalize after hyphen only if the
            -- entire word is validly hyphenated
            WHEN is_hyphenated = 1
                 AND SUBSTRING(content_text, pos - 1, 1) = '-'
                THEN UPPER(SUBSTRING(content_text, pos, 1))

            -- All remaining English letters lowercase
            ELSE LOWER(SUBSTRING(content_text, pos, 1))

        END AS ch

    FROM cte
)

SELECT
    content_id,
    content_text AS original_text,
    GROUP_CONCAT(
        ch ORDER BY pos SEPARATOR ''
    ) AS converted_text

FROM converted
GROUP BY content_id, content_text;
