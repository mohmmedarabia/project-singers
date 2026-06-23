<%@ Page Title="" Language="C#" MasterPageFile="~/Site2.Master" AutoEventWireup="true" CodeBehind="WebForm1.aspx.cs" Inherits="project_singers.HTML.WebForm1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <script src="Checkform.js"></script>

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
            --error-text-color: #c0392b;
        }

        body {
            background-color: var(--color-background-main) !important;
            color: var(--color-text-dark) !important;
            font-family: 'Lora', serif;
        }

        .register-container {
            background-color: var(--color-background-card);
            box-shadow: 0 4px 15px var(--color-shadow);
            border-radius: 10px;
            max-width: 850px;
            margin: 40px auto;
            padding: 30px 30px 25px;
        }

        h1 {
            font-family: 'Playfair Display', serif;
            font-size: 2.6em;
            color: var(--color-primary-dark);
            text-align: center;
            margin: 10px 0 25px;
            padding-bottom: 14px;
            border-bottom: 1px solid var(--color-border-subtle);
        }

        table {
            margin: 10px auto 20px;
            border-collapse: collapse;
            width: 100%;
            max-width: 700px;
        }

        table td {
            padding: 8px 5px;
            vertical-align: middle;
            color: var(--color-text-medium);
        }

        table tr td:first-child {
            font-weight: 500;
            width: 220px;
            text-align: right;
            padding-right: 10px;
        }

        table tr td:nth-child(2) {
            width: 320px;
        }

        input[type="text"],
        input[type="password"],
        select {
            border: 1px solid var(--color-border-subtle);
            padding: 7px 9px;
            border-radius: 5px;
            width: 100%;
            max-width: 260px;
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

        ::placeholder {
            color: #aaaaaa;
        }

        /* Inline validation fields (mUName, mFName, etc.) */
        input[id^="m"] {
            background-color: transparent !important;
            border: none !important;
            color: var(--error-text-color) !important;
            font-weight: bold;
            width: 100%;
            max-width: none;
            text-align: left;
        }

        input[id^="m"][style*="display:none"] {
            display: none !important;
        }

        span[style*="color:red"] {
            color: var(--error-text-color) !important;
            margin-left: 6px;
            font-size: 0.85em;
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
            background-color: var(--color-primary-light);
            transform: translateY(-2px);
        }

        div[style*="text-align:center"] {
            color: var(--color-primary-dark);
            font-size: 1.05em;
            margin-top: 10px;
            font-family: 'Playfair Display', serif;
        }

        @media (max-width: 768px) {
            .register-container {
                margin: 20px auto;
                padding: 20px;
                max-width: 95%;
            }
            h1 { font-size: 2.1em; }
            table { max-width: 100%; }
            table tr td:first-child {
                text-align: left;
                width: auto;
                display: block;
                padding-right: 0;
            }
            table tr td:nth-child(2),
            table tr td:nth-child(3) {
                display: block;
                width: 100%;
            }
            input[type="submit"] {
                width: 100%;
                margin-top: 10px;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="register-container">
        <h1>Register Now</h1>
        
        <table border="0">
            <tr>
                <td> Username : </td>
                <td><input type="text" id="uName" name="uName" /></td>
                <td><input type="text" id="mUName" size="30" style="display:none; background-color:silver; font-weight:bold;" disabled="disabled" /></td>
            </tr>
            <tr>
                <td> Firstname : </td>
                <td><input type="text" id="fName" name="fName" /></td>
                <td><input type="text" id="mFName" size="30" style="display:none; background-color:silver; font-weight:bold;" disabled="disabled" /></td>
            </tr>
            <tr>
                <td> Lastname : </td>
                <td><input type="text" id="lName" name="lName" /></td>
                <td><input type="text" id="mLName" size="30" style="display:none; background-color:silver; font-weight:bold;" disabled="disabled" /></td>
            </tr>
            <tr>
                <td> Email :</td>
                <td><input type="text" id="email" name="email" /></td>
                <td><input type="text" id="mEmail" size="30" style="display:none; background-color:silver; font-weight:bold;" disabled="disabled" /></td>
            </tr>
            <tr>
                <td> Gender :</td>
                <td>
                    <input type="radio" name="gender" value="male" id="genderMale" checked="checked" /><label for="genderMale">male</label>
                    &nbsp;
                    <input type="radio" name="gender" value="female" id="genderFemale" /><label for="genderFemale">female</label>
                </td>
                <td></td>
            </tr>
            <tr>
                <td> Year of birth : </td>
                <td><select name="yearBorn"><%= yrBorn %></select></td>
            </tr>
            <tr>
                <td> Phone number : </td>
                <td dir="ltr">
                    <select name="prefix">
                        <option value="050">050</option>
                        <option value="052">052</option>
                        <option value="053">053</option>
                        <option value="054">054</option>
                        <option value="055">055</option>
                        <option value="057">057</option>
                        <option value="058">058</option>
                        <option value="02">02</option>
                        <option value="03">03</option>
                        <option value="04">04</option>
                        <option value="08">08</option>
                        <option value="09">09</option>
                        <option value="077">077</option>
                    </select>
                    &nbsp;-&nbsp;
                    <input type="text" name="phone" id="phoneNum" />
                </td>
                <td>
                    <input type="text" name="mPhone" id="mPhone" size="30"
                           style="display:none; background-color:silver; font-weight: bold;"
                           disabled="disabled" />
                </td>
            </tr>
            <tr>
                <td>Residential settlement :</td>
                <td>
                    <select name="city" id="city">
                        <option value="other"> choose Residential settlement </option>
                        <option value="Haifa"> Haifa </option>
                        <option value="Nazareth"> Nazareth </option>
                        <option value="Yafia"> Yafia </option>
                        <option value="Tel-Aviv"> Tel-Aviv </option>
                        <option value="Jeruslem"> Jeruslem </option>
                        <option value="Acco"> Acco </option>
                        <option value="North"> North </option>
                        <option value="Center"> Center </option>
                        <option value="South"> South </option>
                    </select>
                </td>
                <td><input type="text" name="mCity" id="mCity" style="display:none;
                        background-color:black; color:white; font-weight:bold;" disabled="disabled" />
                </td>
            </tr>
            <tr>
                <td> Hobbies : </td>
                <td>
                    <input type="checkbox" name="hobbies" value="Football" id="hobbyFootball" /><label for="hobbyFootball">Football</label> &nbsp;
                    <input type="checkbox" name="hobbies" value="Watch F1" id="hobbyF1" /><label for="hobbyF1">Watch F1</label> &nbsp;
                    <input type="checkbox" name="hobbies" value="Video Games" id="hobbyVideoGames" /><label for="hobbyVideoGames">Video Games</label> &nbsp;
                    <input type="checkbox" name="hobbies" value="Dance" id="hobbyDance" /><label for="hobbyDance">Dance</label> &nbsp;
                    <input type="checkbox" name="hobbies" value="Music" id="hobbyMusic" /><label for="hobbyMusic">Music</label>
                </td>
                <td><input type="text" id="mHobbies" size="30" style="display:none;
                        background-color:silver; font-weight:bold;" disabled="disabled" /></td>
            </tr>
            <tr>
                <td> Password : </td>
                <td>
                    <input type="password" id="pw" name="pw" size="18" />
                    <span>* must be 6-10</span>
                </td>
                <td><input type="text" id="mPw" size="50" style="display:none; background-color:silver;
                    font-weight:bold;" disabled="disabled" /></td>
            </tr>
            <tr>
                <td>Password verification</td>
                <td><input type="password" id="rePw" name="rePw" size="10" /></td>
                <td><input type="text" id="mRePw" size="50" style="display:none; background-color:silver;
                    font-weight:bold;" disabled="disabled" /></td>
            </tr>
            <tr>
                <td colspan="2" style="text-align:center; padding-top:10px;">
                    <input type="submit" name="submit" value=" Register " onclick="return CheckForm();" />
                </td>
            </tr>
        </table>

        <br /><br />
        <div style="text-align:center;">
            <%= st %>
        </div>
    </div>
</asp:Content>
