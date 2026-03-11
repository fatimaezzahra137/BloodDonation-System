def format_rows(rows):
    """Transforme une liste de tuples en liste de dictionnaires"""
    result = []
    for row in rows:
        result.append({"col1": row[0], "col2": row[1]})
    return result

