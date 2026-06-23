<%@ Page Title="" Language="C#" MasterPageFile="~/Site2.Master" AutoEventWireup="true" CodeBehind="login.aspx.cs" Inherits="project_singers.HTML.login" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <!-- LIGHT THEME FOR LOGIN PAGE -->
    <style type="text/css">
        @import url('https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;700&family=Lora:wght@400;500;700&display=swap');

        :root {
            --color-primary-dark: #2c3e50;
            --color-primary-light: #5a7d9a;
            --color-accent-gold: #b08d57;
            --color-background-main: #f5f5f5;
            --color-background-card: #ffffff;
            --color-text-dark: #333333;
            --color-text-medium: #666666;
            --color-border-subtle: #e5e5e5;
            --color-shadow: rgba(0, 0, 0, 0.08);
            --message-success: #2e8b57;
            --message-error: #c0392b;
        }

        /* Light body – matches main page */
        body {
            background-color: var(--color-background-main) !important;
            color: var(--color-text-dark) !important;
            font-family: 'Lora', serif;
        }

        /* Centered card for the login form */
        .login-container {
            background-color: var(--color-background-card);
            box-shadow: 0 4px 15px var(--color-shadow);
            border-radius: 10px;
            max-width: 480px;
            margin: 40px auto;
            padding: 30px 30px 25px;
        }

        h1 {
            font-family: 'Playfair Display', serif;
            font-size: 2.4em;
            color: var(--color-primary-dark);
            text-align: center;
            margin: 10px 0 25px;
            padding-bottom: 12px;
            border-bottom: 1px solid var(--color-border-subtle);
        }

        table {
            margin: 10px auto 20px;
            border-collapse: collapse;
            width: 100%;
            max-width: 340px;
        }

        table td {
            padding: 8px 0;
            vertical-align: middle;
            color: var(--color-text-medium);
        }

        table tr td:first-child {
            width: 110px;
            font-weight: 500;
            text-align: right;
            padding-right: 10px;
        }

        table tr td:last-child {
            text-align: left;
        }

        input[type="text"],
        input[type="password"] {
            border: 1px solid var(--color-border-subtle);
            padding: 7px 10px;
            border-radius: 5px;
            width: 100%;
            max-width: 210px;
            font-family: 'Lora', serif;
            color: var(--color-text-dark);
            background-color: #ffffff;
        }

        input[type="text"]:focus,
        input[type="password"]:focus {
            outline: none;
            border-color: var(--color-accent-gold);
            box-shadow: 0 0 4px var(--color-accent-gold);
        }

        input[type="submit"] {
            background-color: var(--color-accent-gold);
            color: #ffffff;
            border: none;
            padding: 9px 24px;
            border-radius: 5px;
            cursor: pointer;
            font-weight: 700;
            font-size: 1.05em;
            letter-spacing: 0.4px;
            transition: background-color 0.25s ease, transform 0.15s ease;
        }

        input[type="submit"]:hover {
            background-color: var(--color-primary-light);
            transform: translateY(-2px);
        }

        h3 {
            text-align: center;
            margin-top: 10px;
            font-size: 1em;
            font-family: 'Playfair Display', serif;
            color: var(--message-error);
        }

        h2 {
            text-align: center;
            margin-top: 5px;
            font-size: 0.9em;
            color: var(--message-success);
            font-family: 'Lora', serif;
            word-wrap: break-word;
        }

        @media (max-width: 600px) {
            .login-container {
                margin: 20px auto;
                padding: 20px;
                max-width: 90%;
            }
            h1 { font-size: 2em; }
            table { max-width: 100%; }
            table tr td:first-child {
                text-align: left;
                width: auto;
                display: block;
                padding-right: 0;
            }
            table tr td:last-child {
                display: block;
            }
            input[type="submit"] {
                width: 100%;
                margin-top: 10px;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="login-container">
        <h1>Log In</h1>
        <table>
            <tr>
                <td>Username :</td>
                <td><input type="text" name="uname" /></td>
            </tr>
            <tr>
                <td>Password :</td>
                <td><input type="password" name="pw" /></td>
            </tr>
            <tr>
                <td colspan="2" style="text-align:center; padding-top:10px;">
                    <input type="submit" name="submit" value=" Log In " />
                </td>
            </tr>
        </table>

        <h3><%= msg %></h3>
        <h2><%= sqlLogin %></h2>
    </div>
</asp:Content>
