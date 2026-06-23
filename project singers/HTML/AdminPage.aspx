<%@ Page Title="" Language="C#" MasterPageFile="~/Site2.Master" AutoEventWireup="true" CodeBehind="AdminPage.aspx.cs" Inherits="project_singers.HTML.AdminPage" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;700&family=Lora:wght@400;500;700&display=swap');

        :root {
            --color-primary-dark: #2c3e50;
            --color-background-main: #f5f5f5;
            --color-background-card: #ffffff;
            --color-border-subtle: #e5e5e5;
            --color-shadow: rgba(0,0,0,0.08);
        }

        body {
            background-color: var(--color-background-main) !important;
            font-family: 'Lora', serif;
            color: #333333;
        }

        .admin-container {
            max-width: 600px;
            margin: 40px auto;
            padding: 25px 25px 20px;
            background-color: var(--color-background-card);
            border-radius: 10px;
            box-shadow: 0 3px 12px var(--color-shadow);
            text-align: center;
        }

        h1 {
            font-family: 'Playfair Display', serif;
            color: var(--color-primary-dark);
            margin-top: 0;
            margin-bottom: 15px;
            padding-bottom: 10px;
            border-bottom: 1px solid var(--color-border-subtle);
        }

        .admin-container a {
            color: var(--color-primary-dark);
            text-decoration: none;
            font-weight: 600;
        }

        .admin-container a:hover {
            text-decoration: underline;
        }
    </style>
    <link href="../Style%20Sheet/StyleSheet.css" rel="stylesheet" />
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="admin-container">
        <h1>Admin Page</h1>
        <div><%= msg %></div>
    </div>
</asp:Content>
