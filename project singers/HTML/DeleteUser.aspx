<%@ Page Title="" Language="C#" MasterPageFile="~/Site2.Master" AutoEventWireup="true" CodeBehind="DeleteUser.aspx.cs" Inherits="project_singers.HTML.DeleteUser" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        h1 { text-align: center; color: blueviolet; }
        table { margin: 20px auto; border-collapse: collapse; }
        th { background-color: #f2f2f2; font-weight: bold; }
        td, th { padding: 8px; }
        .delete-box { text-align: center; margin: 30px auto; padding: 15px; border: 1px solid red; width: 400px; background-color: #fff5f5; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <h1 style="text-align:center;">Admin Management: Registered Users</h1>

    <div style="text-align: center; color: red; font-weight: bold; margin-top: 10px;">
        <%= msg %>
    </div>

    <% if (Session["admin"] != null && Session["admin"].ToString() == "yes" && !string.IsNullOrEmpty(st)) { %>
        <table style="border: 1px solid black;">
            <%= st %>
        </table>

        <div class="delete-box">
            <h3>Delete a User Account</h3>
            <div style="margin-bottom: 10px;">
                Enter Username: <input type="text" name="userToDelete" id="userToDelete" style="width: 150px;" />
            </div>
            <input type="submit" name="btnDelete" value="Permanently Delete" style="background-color: red; color: white; border: none; padding: 5px 10px; cursor: pointer; font-weight: bold;" />
        </div>
    <% } %>
</asp:Content>