<%@ Page Title="" Language="C#" MasterPageFile="~/Site2.Master" AutoEventWireup="true" CodeBehind="ShowTable.aspx.cs" Inherits="project_singers.HTML.ShowTable" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        @import url('https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;700&family=Lora:wght@400;500;700&display=swap');

        :root {
            --color-primary-dark: #2c3e50;
            --color-background-main: #f5f5f5;
            --color-text-dark: #333333;
            --color-border-subtle: #e5e5e5;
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
            margin-top: 15px;
            margin-bottom: 10px;
        }

        h2 {
            text-align: center;
            direction:ltr;
            font-size: 0.95em;
            color: #666666;
        }

        h3 {
            text-align: center;
            margin-top: 10px;
            color: var(--color-primary-dark);
            font-family: 'Playfair Display', serif;
        }

        table.usersTable {
            border-collapse: collapse;
            margin: 10px auto 20px;
            width: 95%;
            max-width: 1100px;
        }

        table.usersTable th,
        table.usersTable td {
            border: 1px solid var(--color-border-subtle);
            padding: 6px 8px;
            font-size: 0.95em;
            text-align: center;
        }

        table.usersTable tr:nth-child(even) {
            background-color: #fafafa;
        }

        table.usersTable tr:nth-child(odd) {
            background-color: #ffffff;
        }

        table.usersTable th {
            background-color: #f0f0f0;
            font-weight: 600;
        }

        a {
            color: var(--color-primary-dark);
            text-decoration: none;
        }

        a:hover {
            color: #b08d57;
            text-decoration: underline;
        }
    </style>
    <link href="../Style%20Sheet/StyleSheet.css" rel="stylesheet" />
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <h1>Users Table</h1>
    <p style="text-align:center; margin-bottom:5px;">
        <a href="AdminPage.aspx">back to admin page</a>
    </p>

    <h2><%= sqlSelect %></h2>

    <table class="usersTable">
        <%= st %>
    </table>

    <h3><%= msg %></h3>
</asp:Content>
