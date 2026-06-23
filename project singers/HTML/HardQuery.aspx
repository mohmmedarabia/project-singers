<%@ Page Title="Hard Query" Language="C#" MasterPageFile="~/Site2.Master" AutoEventWireup="true" CodeBehind="HardQuery.aspx.cs" Inherits="project_singers.HTML.HardQuery" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <link href="../Css.Staly.Pages/StylePage.css" rel="stylesheet" />
    <script src="../JavaScript/AdminHardQuery.js"></script>
    <script src="../JavaScript/AdminSimpleQuery.js"></script>

    <style>
        @import url('https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;700&family=Lora:wght@400;500;700&display=swap');

        :root {
            --color-primary-dark: #2c3e50;
            --color-accent-gold: #b08d57;
            --color-background-main: #f5f5f5;
            --color-background-card: #ffffff;
            --color-text-dark: #333333;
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
            margin-top: 15px;
            margin-bottom: 10px;
        }

        h2, h3 {
            text-align:center;
            direction:ltr;
        }

        .hardquery-container {
            background-color: var(--color-background-card);
            box-shadow: 0 3px 12px var(--color-shadow);
            border-radius: 10px;
            max-width: 900px;
            margin: 20px auto 25px;
            padding: 20px 25px 18px;
        }

        .hardquery-container table {
            width: 100%;
            border-collapse: collapse;
        }

        .hardquery-container td {
            border: 0;
            padding: 6px;
        }

        select,
        input[type="text"] {
            border: 1px solid var(--color-border-subtle);
            padding: 6px 8px;
            border-radius: 5px;
            font-family: 'Lora', serif;
            color: var(--color-text-dark);
            background-color: #ffffff;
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
            padding: 7px 20px;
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

        table.tableDB {
            border: 1px solid var(--color-border-subtle);
            margin:0px auto;
            border-collapse: collapse;
            width: 95%;
            max-width: 1100px;
        }

        table.tableDB th,
        table.tableDB td {
            border: 1px solid var(--color-border-subtle);
            padding: 6px 8px;
            font-size: 0.95em;
            text-align: center;
        }

        table.tableDB tr:nth-child(even) {
            background-color: #fafafa;
        }

        table.tableDB tr:nth-child(odd) {
            background-color: #ffffff;
        }

        table.tableDB th {
            background-color: #f0f0f0;
            font-weight: 600;
        }
    </style>

</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <h1>Users Data as required :</h1>
       
    <div class="hardquery-container">
        <table style="height:auto; width:100%; margin: 0 auto;">
            <tr style="border:0px;">
                <td style="border:0px;width:44%;text-align:right">
                    <select name="field" id="field" onchange="DetectField();">
                        <option value="">Choose :</option>
                        <option value="fName">First Name</option>
                        <option value="lName">Last Name</option>
                        <option value="email">Email</option>
                        <option value="yearBorn">Year Born</option>
                        <option value="gender">Gender</option>
                        <option value="prefix">Prefix</option>
                        <option value="phone">Phone</option>
                        <option value="city">City</option>
                        <option value="Hobby">Hobby</option>
                    </select>
                </td>
                <td style="border:0px;width:12%;text-align:center">
                    <input type="radio" name="or_and" value="and" checked="checked" /> AND
                    <input type="radio" name="or_and" value="or" /> OR
                </td>
                <td style="border:0px;width:44%;text-align:left">
                    <select name="secfield" id="secfield" onchange="detectField();">
                        <option value="">Choose :</option>
                        <option value="fName">First Name</option>
                        <option value="lName">Last Name</option>
                        <option value="email">Email</option>
                        <option value="yearBorn">Year Born</option>
                        <option value="gender">Gender</option>
                        <option value="prefix">Prefix</option>
                        <option value="phone">Phone</option>
                        <option value="city">City</option>
                        <option value="Hobby">Hobby</option>
                    </select>
                </td>
            </tr>
            <tr style="border:0px;">
                <td style="border:0px;width:44%;text-align:right">
                    <div id="query"></div>
                </td>
                <td style="border:0px;width:12%; text-align:center;">
                      <input type="submit" name="submit" value="Search" />
                </td>
                <td style="border:0px;width:44%;text-align:left">
                    <div id="secquery"></div>
                </td>
            </tr>
        </table>
    </div>
     
    <h2 style="text-align:center;"><%= sql %></h2>
    <table class="tableDB">
        <%= st %>
    </table>
    <h2 style="font-size:16pt; text-align:center;">
        <%=  msg %>
    </h2>

</asp:Content>
