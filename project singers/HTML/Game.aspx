<%@ Page Title="Tarab Game" Language="C#" MasterPageFile="~/Site2.Master" AutoEventWireup="true" CodeBehind="Game.aspx.cs" Inherits="project_singers.Game" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;700&family=Lora:wght@400;500;700&display=swap');

        :root {
            --color-primary-dark: #2c3e50;
            --color-accent: #8D021F;
            --color-background-main: #f5f5f5;
            --color-background-card: #ffffff;
            --color-text-dark: #333333;
            --color-border-subtle: #e5e5e5;
            --color-shadow: rgba(0,0,0,0.08);
        }

        body {
            background-color: var(--color-background-main) !important;
            color: var(--color-text-dark);
            font-family: 'Lora', serif;
        }

        .game-container {
            max-width: 700px;
            margin: 30px auto;
            background-color: var(--color-background-card);
            border-radius: 10px;
            box-shadow: 0 4px 15px var(--color-shadow);
            padding: 25px 25px 20px;
        }

        .game-container h2 {
            font-family: 'Playfair Display', serif;
            color: var(--color-primary-dark);
            margin-top: 0;
            margin-bottom: 15px;
        }

        .game-question-title {
            font-family: 'Playfair Display', serif;
            color: var(--color-accent);
        }

        .btn {
            background-color: var(--color-primary-dark);
            color: #ffffff;
            border: none;
            padding: 8px 22px;
            border-radius: 5px;
            cursor: pointer;
            font-weight: 600;
            font-size: 1em;
            letter-spacing: 0.3px;
            transition: background-color 0.25s ease, transform 0.15s ease;
        }

        .btn:hover {
            background-color: var(--color-accent);
            transform: translateY(-2px);
        }

        .game-options {
            margin-top: 10px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    
    <div class="game-container">
        <!-- Mode Selection Panel -->
        <asp:Panel ID="pnlSelectMode" runat="server" style="text-align: center; margin-top: 10px;">
            <h2>Select a Game Mode</h2>
            <asp:DropDownList ID="ddlModes" runat="server" Font-Size="Large" 
                style="padding: 8px; border-radius: 5px; border: 1px solid #ccc;">
                <asp:ListItem Value="1">Mode 1: Match the Masterpiece (Guess the Singer)</asp:ListItem>
                <asp:ListItem Value="2">Mode 2: Complete the Lyric</asp:ListItem>
                <asp:ListItem Value="3">Mode 3: Who Am I? (Biography Challenge)</asp:ListItem>
            </asp:DropDownList>
            <br /><br />
            <asp:Button ID="btnStart" runat="server" Text="Start Game" CssClass="btn" OnClick="btnStart_Click" />
        </asp:Panel>

        <!-- Game Question Panel -->
        <asp:Panel ID="pnlGame" runat="server" Visible="false" style="text-align: center; margin-top: 10px;">
            <h3 class="game-question-title">
                <asp:Label ID="lblQuestion" runat="server" Text="Question goes here"></asp:Label>
            </h3>
            
            <div style="display: inline-block; text-align: left; margin-top: 15px;" class="game-options">
                <asp:RadioButtonList ID="rblOptions" runat="server" Font-Size="Large" CellPadding="8">
                </asp:RadioButtonList>
            </div>
            <br /><br />
            
            <asp:Button ID="btnSubmit" runat="server" Text="Submit Answer" CssClass="btn" OnClick="btnSubmit_Click" />
            <br /><br />
            
            <asp:Label ID="lblResult" runat="server" Font-Bold="true" Font-Size="Large" 
                style="margin-top: 15px; display: block;"></asp:Label>
            <br /><br />
            
            <asp:Button ID="btnNext" runat="server" Text="Next Question" CssClass="btn" 
                OnClick="btnNext_Click" Visible="false" />
            &nbsp;&nbsp;
            <asp:Button ID="btnBackToMenu" runat="server" Text="Back to Menu" CssClass="btn" 
                OnClick="btnBackToMenu_Click" Visible="false" />
        </asp:Panel>
    </div>

</asp:Content>
