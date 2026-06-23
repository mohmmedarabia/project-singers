<%@ Page Title="Information" Language="C#" MasterPageFile="~/Site2.Master"
    AutoEventWireup="true" CodeBehind="Information.aspx.cs"
    Inherits="project_singers.HTML.Information" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        h1 { text-align:center; color:#891a96; }
        table.infoTable {
            border-collapse: collapse;
            margin: 0 auto;
            width: 90%;
        }
        table.infoTable th, table.infoTable td {
            border: 1px solid silver;
            padding: 6px 10px;
            text-align: left;
        }
        table.infoTable th {
            background-color: #f0f0f0;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <h1>Singers Information</h1>

    <table class="infoTable">
        <tr>
            <th>#</th>
            <th>Name</th>
            <th>Country</th>
            <th>Years</th>
            <th>Short Description</th>
            <th>More info</th>
        </tr>
        <tr>
            <td>1</td>
            <td>Wadih Alsafi</td>
            <td>Lebanon</td>
            <td>1921–2013</td>
            <td>The “Voice of Lebanon”, shaped Lebanese folk and patriotic music.</td>
            <td><a href="wadihalsafi.aspx">Open page</a></td>
        </tr>
        <tr>
            <td>2</td>
            <td>Fairuz</td>
            <td>Lebanon</td>
            <td>1934–</td>
            <td>Lebanese legend, “Voice of Lebanon”, iconic morning and patriotic songs.</td>
            <td><a href="fairuz.aspx">Open page</a></td>
        </tr>
        <tr>
            <td>3</td>
            <td>Abd al‑Haleem Hafez</td>
            <td>Egypt</td>
            <td>1929–1977</td>
            <td>“The Dark‑Skinned Nightingale”, romantic and patriotic songs.</td>
            <td><a href="abdalhalimhafez.aspx">Open page</a></td>
        </tr>
        <tr>
            <td>4</td>
            <td>Sabah Fakhri</td>
            <td>Syria</td>
            <td>1933–2021</td>
            <td>Master of Aleppo muwashahat and qudud, famous long performances.</td>
            <td><a href="sabahfakhri.aspx">Open page</a></td>
        </tr>
        <tr>
            <td>5</td>
            <td>Oum Kalthoum</td>
            <td>Egypt</td>
            <td>1898–1975</td>
            <td>“Star of the East”, unmatched vocal mastery and emotional concerts.</td>
            <td><a href="oumkalthoum.aspx">Open page</a></td>
        </tr>
        <tr>
            <td>6</td>
            <td>Melhem Barakat</td>
            <td>Lebanon</td>
            <td>1942–2016</td>
            <td>Powerful voice, blended traditional Lebanese with romantic/theatrical style.</td>
            <td><a href="melhembarakat.aspx">Open page</a></td>
        </tr>
        <tr>
            <td>7</td>
            <td>George Wassouf</td>
            <td>Syria</td>
            <td>1961–</td>
            <td>“Sultan El Tarab”, deep soulful voice mixing classic & modern Arabic.</td>
            <td><a href="georgewassouf.aspx">Open page</a></td>
        </tr>
    </table>
</asp:Content>
