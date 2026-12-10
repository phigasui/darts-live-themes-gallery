using SQLite

DB_FILE_NAME = "DartsLive.sqlite"

# スクレイピングで得た外部データを HTML に埋め込むため、& < > " ' をエスケープする
function htmlescape(value)
    io = IOBuffer()
    for c in string(value)
        if c == '&'
            write(io, "&amp;")
        elseif c == '<'
            write(io, "&lt;")
        elseif c == '>'
            write(io, "&gt;")
        elseif c == '"'
            write(io, "&quot;")
        elseif c == '\''
            write(io, "&#39;")
        else
            write(io, c)
        end
    end
    String(take!(io))
end

db = SQLite.DB(DB_FILE_NAME)

get_themes_query = "SELECT * FROM themes"

open("view.html", "w") do io
    write(io, "<table>")

    for row in SQLite.DBInterface.execute(db, get_themes_query)
        table_row = """
            <tr>
            <td><img src="images/$(htmlescape(row[4]))"/></td>
            <td>$(htmlescape(row[2]))</td>
            <td><a href="$(htmlescape(row[3]))">$(htmlescape(row[3]))</a></td>
            <td>$(htmlescape(row[5]))</td>
            </tr>
        """
        write(io, table_row)
    end

    write(io, "</table>")
end
