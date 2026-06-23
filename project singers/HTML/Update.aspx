<%@ Page Title="" Language="C#" MasterPageFile="~/Site2.Master" AutoEventWireup="true" CodeBehind="Update.aspx.cs" Inherits="project_singers.HTML.Update" %>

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

        .update-container {
            background-color: var(--color-background-card);
            box-shadow: 0 4px 15px var(--color-shadow);
            border-radius: 10px;
            max-width: 800px;
            margin: 40px auto;
            padding: 30px 30px 25px;
        }

        h1 {
            text-align: center;
            color: var(--color-primary-dark);
            font-family: 'Playfair Display', serif;
            font-size: 2.4em;
            margin: 0 0 25px;
            padding-bottom: 14px;
            border-bottom: 1px solid var(--color-border-subtle);
        }

        table {
            margin: 0 auto;
            width: 100%;
            max-width: 700px;
            border-collapse: collapse;
        }

        td {
            padding: 8px 5px;
            vertical-align: middle;
            color: var(--color-text-medium);
        }

        td:first-child {
            width: 210px;
            text-align: right;
            padding-right: 10px;
            font-weight: 500;
        }

        td:nth-child(2) input[type="text"],
        td:nth-child(2) input[type="password"],
        td:nth-child(2) select {
            width: 100%;
            max-width: 260px;
        }

        input[type="text"],
        input[type="password"],
        select {
            border: 1px solid var(--color-border-subtle);
            border-radius: 5px;
            padding: 7px 9px;
            font-family: 'Lora', serif;
            color: var(--color-text-dark);
            background-color: #ffffff;
        }

        input[type="text"]:focus,
        input[type="password"]:focus,
        select:focus {
            outline: none;
            border-color: var(--color-accent-gold);
            box-shadow: 0 0 4px var(--color-accent-gold);
        }

        input[type="radio"],
        input[type="checkbox"] {
            width: auto;
            margin-right: 4px;
        }

        .cbhob {
            padding-right: 10px;
            white-space: nowrap;
        }

        input[disabled] {
            background-color: #f2f2f2;
        }

        input[type="submit"] {
            background-color: var(--color-accent-gold);
            color: #ffffff;
            border: none;
            padding: 9px 26px;
            border-radius: 5px;
            cursor: pointer;
            font-weight: 700;
            font-size: 1.05em;
            letter-spacing: 0.4px;
            transition: background-color 0.25s ease, transform 0.15s ease;
        }

        input[type="submit"]:hover {
            background-color: #5a7d9a;
            transform: translateY(-2px);
        }

        h3 {
            text-align: center;
            margin-top: 15px;
            color: var(--color-primary-dark);
            font-family: 'Playfair Display', serif;
        }

        @media (max-width: 768px) {
            .update-container {
                margin: 20px auto;
                padding: 20px;
                max-width: 95%;
            }
            table td:first-child {
                text-align: left;
                width: auto;
                display: block;
                padding-right: 0;
            }
            table td:nth-child(2),
            table td:nth-child(3) {
                display: block;
                width: 100%;
            }
            input[type="submit"] {
                width: 100%;
                margin-top: 10px;
            }
        }
    </style> 
    <link href="../Style%20Sheet/StyleSheet.css" rel="stylesheet" />
    <script src="Scipts/Checkform.js"></script>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="update-container">
        <h1>Update Details</h1>
        
        <table border="0">
            <tr>
                <td> Username :</td>
                <td>
                    <input type="text" name="uName" disabled="disabled" value="<%= uName %>" />
                </td>
            </tr>
            <tr>
                <td> Firstname :</td>
                <td>
                    <input type="text" id="FName" name="fName" value="<%= fName %>" />
                </td>
                <td>
                    <input type="text" id="mFName" name="mFName" size="30"
                        style="display:none; background-color:silver; font-weight:bold;" disabled="disabled" />
                </td>
            </tr>
            <tr>
                <td> Lastname :</td>
                <td>
                    <input type="text" id="LName" name="lName" value="<%= lName %>" />
                </td>
                <td>
                    <input type="text" id="mLName" name="mLName" size="30"
                        style="display:none; background-color:silver; font-weight:bold;" disabled="disabled" />
                </td>
            </tr>
            <tr>
                <td> Email :</td>
                <td>
                    <input type="text" id="email" name="email" value="<%= email %>" />
                </td>
                <td>
                    <input type="text" id="mEmail" name="mEmail" size="30"
                        style="display:none; background-color:silver; font-weight:bold;" disabled="disabled" />
                </td>
            </tr>
            <tr>
                <td> Gender :</td>
                <td>
                    <% if (gender == "male") {  %>
                        <input type="radio" name="gender" value="male" checked="checked" /> male
                        <input type="radio" name="gender" value="female" /> female
                    <% } else { %>
                        <input type="radio" name="gender" value="male" /> male
                        <input type="radio" name="gender" value="female" checked="checked" /> female
                    <% } %>
                </td>
                <td></td>
            </tr>
            <tr>
                <td> Year of birth :</td>
                <td>
                    <select name="yearBorn">
                        <%= yearBorn %>
                    </select>
                </td>
            </tr>
            <tr>
                <td>Phone number :</td>
                <td>
                    <div style="display: flex; align-items: center; gap: 5px;">
                        <select name="prefix" id="prefix">
                            <% if (prefix == "02") { %><option value="02" selected="selected">02</option><% } else { %><option value="02">02</option><% } %>
                            <% if (prefix == "03") { %><option value="03" selected="selected">03</option><% } else { %><option value="03">03</option><% } %>
                            <% if (prefix == "04") { %><option value="04" selected="selected">04</option><% } else { %><option value="04">04</option><% } %>
                            <% if (prefix == "08") { %><option value="08" selected="selected">08</option><% } else { %><option value="08">08</option><% } %>
                            <% if (prefix == "09") { %><option value="09" selected="selected">09</option><% } else { %><option value="09">09</option><% } %>
                            <% if (prefix == "077") { %><option value="077" selected="selected">077</option><% } else { %><option value="077">077</option><% } %>
                            <% if (prefix == "050") { %><option value="050" selected="selected">050</option><% } else { %><option value="050">050</option><% } %>
                            <% if (prefix == "052") { %><option value="052" selected="selected">052</option><% } else { %><option value="052">052</option><% } %>
                            <% if (prefix == "053") { %><option value="053" selected="selected">053</option><% } else { %><option value="053">053</option><% } %>
                            <% if (prefix == "054") { %><option value="054" selected="selected">054</option><% } else { %><option value="054">054</option><% } %>
                            <% if (prefix == "055") { %><option value="055" selected="selected">055</option><% } else { %><option value="055">055</option><% } %>
                            <% if (prefix == "057") { %><option value="057" selected="selected">057</option><% } else { %><option value="057">057</option><% } %>
                            <% if (prefix == "058") { %><option value="058" selected="selected">058</option><% } else { %><option value="058">058</option><% } %>
                        </select>
                        
                        <span>-</span>
                        
                        <input type="text" name="phone" id="phoneNum" size="10" value="<%= phone %>" style="width: 100px; display: inline-block;" />
                    </div>
                </td>
            </tr> 
            <tr>
                <td> Residential settlement :</td>
                <td>
                    <select name="city">
                        <%= cityStr %>
                    </select>
                </td>
                <td></td>
            </tr>

            <tr>
                <td> Hobbies :</td>
                <td>
                    <table style="width:100%;">
                        <tr>
                            <td class="cbhob">
                                <% if (hob1 == "T") { %>
                                    <input type="checkbox" name="hobby" value="1" checked="checked" />
                                <% } else { %>
                                    <input type="checkbox" name="hobby" value="1" />
                                <% } %> football
                            </td>
                            <td class="cbhob">
                                <% if (hob2 == "T") { %>
                                    <input type="checkbox" name="hobby" value="2" checked="checked" />
                                <% } else { %>
                                    <input type="checkbox" name="hobby" value="2" />
                                <% } %> Watch F1
                            </td>
                            <td class="cbhob">
                                <% if (hob3 == "T") { %>
                                    <input type="checkbox" name="hobby" value="3" checked="checked" />
                                <% } else { %>
                                    <input type="checkbox" name="hobby" value="3" />
                                <% } %> Video games
                            </td>
                            <td class="cbhob">
                                <% if (hob4 == "T") { %>
                                    <input type="checkbox" name="hobby" value="4" checked="checked" />
                                <% } else { %>
                                    <input type="checkbox" name="hobby" value="4" />
                                <% } %> Dance
                            </td>
                            <td class="cbhob">
                                <% if (hob5 == "T") { %>
                                    <input type="checkbox" name="hobby" value="5" checked="checked" />
                                <% } else { %>
                                    <input type="checkbox" name="hobby" value="5" />
                                <% } %> Music
                            </td>
                        </tr>
                    </table>
                </td>
            </tr>

            <tr>
                <td> Password :</td>
                <td>
                    <input type="password" id="pw" name="pw" value="<%= pw %>" maxlength="8" />
                </td>
                <td>
                    <input type="text" id="mPw" size="50"
                        style="display:none; background-color:silver; font-weight:bold;" disabled="disabled" />
                </td>
            </tr>
            <tr>
                <td> Password Verification :</td>
                <td>
                    <input type="password" id="rePw" name="rePw" value="<%= pw %>" maxlength="8" />
                </td>
                <td>
                    <input type="text" id="mRePw" size="50"
                        style="display:none; background-color:silver; font-weight:bold;" disabled="disabled" />
                </td>
            </tr>
            <tr>
                <td colspan="2" style="text-align:center; padding-top:10px;">
                    <input type="submit" name="submit" value=" Update " onclick="return CheckForm();" />
                </td>
            </tr>
        </table>

        <h3><%= msg %></h3>
    </div>
</asp:Content>
