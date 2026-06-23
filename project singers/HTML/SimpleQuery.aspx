<%@ Page Title="" Language="C#" MasterPageFile="~/Site2.Master" AutoEventWireup="true" CodeBehind="SimpleQuery.aspx.cs" Inherits="project_singers.HTML.SimpleQuery" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;700&family=Lora:wght@400;500;700&display=swap');

        :root {
            --color-primary-dark: #2c3e50;
            --color-accent-gold: #b08d57;
            --color-background-main: #f5f5f5;
            --color-background-card: #ffffff;
            --color-text-dark: #333333;
            --color-text-medium: #666666;
            --color-border-subtle: #e5e5e5;
            --color-shadow: rgba(0, 0, 0, 0.08);
        }

        body {
            background-color: var(--color-background-main) !important;
            color: var(--color-text-dark);
            font-family: 'Lora', serif;
        }

        h1 {
            color: var(--color-primary-dark);
            text-align:center;
            font-family: 'Playfair Display', serif;
        }

        .query-container {
            background-color: var(--color-background-card);
            box-shadow: 0 3px 12px var(--color-shadow);
            border-radius: 10px;
            max-width: 700px;
            margin: 20px auto 25px;
            padding: 20px 25px 18px;
            text-align: center;
        }

        select,
        input[type="text"] {
            border: 1px solid var(--color-border-subtle);
            padding: 7px 9px;
            border-radius: 5px;
            font-family: 'Lora', serif;
            color: var(--color-text-dark);
            background-color: #ffffff;
            min-width: 160px;
        }

        select:focus,
        input[type="text"]:focus {
            outline: none;
            border-color: var(--color-accent-gold);
            box-shadow: 0 0 4px var(--color-accent-gold);
        }

        input[type="submit"] {
            background-color: var(--color-accent-gold);
            color: #ffffff;
            border: none;
            padding: 8px 22px;
            border-radius: 5px;
            cursor: pointer;
            font-weight: 700;
            font-size: 1em;
            letter-spacing: 0.4px;
            transition: background-color 0.25s ease, transform 0.15s ease;
        }

        input[type="submit"]:hover {
            background-color: #5a7d9a;
            transform: translateY(-2px);
        }

        h2 {
            text-align:center;
            direction:ltr;
            font-size: 0.95em;
            color: var(--color-text-medium);
        }

        h3 {
            text-align:center;
            color: var(--color-primary-dark);
        }

        table {
            border: 1px solid #ccc;
            border-collapse: collapse;
            margin: 0px auto;
            width: 95%;
            max-width: 950px;
        }

        table th,
        table td {
            border: 1px solid #ccc;
            padding: 6px 8px;
            font-size: 0.95em;
            text-align: center;
        }

        table tr:nth-child(even) {
            background-color: #fafafa;
        }

        table tr:nth-child(odd) {
            background-color: #ffffff;
        }

        table th {
            background-color: #f0f0f0;
            font-weight: 600;
        }

        a {
            color: var(--color-primary-dark);
        }

        a:hover {
            color: var(--color-accent-gold);
        }
    </style>
    <link href="../Style%20Sheet/StyleSheet.css" rel="stylesheet" />
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <h1>Users Data as required :</h1>

    <p style="text-align:center; margin-bottom:10px;">
        <a href="AdminPage.aspx">back to admin page</a>
    </p>

    <div class="query-container">
        <select name="field" id="field">
            <option>Choose :</option>
            <option value="fName">First Name</option>
            <option value="lName">Last Name</option>
            <option value="email">Email</option>
            <option value="yearBorn">Year Born</option>
            <option value="gender">Gender</option>
            <option value="prefix">Prefix</option>
            <option value="phone">Phone</option>
            <option value="city">City</option>
            <option value="Hobby">Hobby (1–5)</option>
        </select>
        &nbsp;&nbsp;
        <input type="text" name="value" id="value" placeholder="Enter value (e.g. 'male', 'Haifa', 1-5 for hobbies)" />
        &nbsp;&nbsp;
        <input type="submit" name="submit" value="Search" />
    </div>

    <h2><%= sql %></h2>
    <table>
        <%= st %>
    </table>
    <h2 style="font-size:16pt">
        <%= msg %>
    </h2>
</asp:Content>
