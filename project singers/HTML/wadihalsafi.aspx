<%@ Page Title="" Language="C#" MasterPageFile="~/Site2.Master" AutoEventWireup="true" CodeBehind="wadihalsafi.aspx.cs" Inherits="project_singers.wadihalsafi" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <title>wadih alsafi</title>
    <link href="../Style%20Sheet/StyleSheet.css" rel="stylesheet" />

    <style type="text/css">
        @import url('https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;700&family=Lora:wght@400;500;700&display=swap');
        :root {
            --color-primary-light: #6a0e1a;
            --color-secondary-accent: #c09f80;
            --color-background-main: #fcfaf5;
            --color-background-section: #ffffff;
            --color-text-dark: #3a3a3a;
            --color-text-medium: #6c6c6c;
            --color-border-light: #e0d9d3;
            --color-shadow: rgba(0, 0, 0, 0.1);
        }
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body {
            background-color: var(--color-background-main) !important;
            font-family: 'Lora', serif;
            line-height: 1.6;
            color: var(--color-text-dark);
            direction: ltr;
            text-align: left;
        }
        .master-container {
            background-color: var(--color-background-section);
            box-shadow: 0 5px 15px var(--color-shadow);
            padding: 30px;
            border-radius: 10px;
            max-width: 900px;
            margin: 30px auto;
        }
        h1 {
            font-family: 'Playfair Display', serif;
            font-size: 3.2em;
            color: var(--color-primary-light);
            text-align: center;
            margin: 20px 0 35px;
            padding-bottom: 18px;
            border-bottom: 2px solid var(--color-secondary-accent);
            text-shadow: 1px 1px 3px rgba(0,0,0,0.1);
        }
        .singer-hero-section {
            display: flex;
            flex-wrap: wrap;
            align-items: flex-start;
            gap: 30px;
            margin-bottom: 40px;
        }
        .singer-portrait-large {
            width: 280px;
            height: 360px;
            object-fit: cover;
            border-radius: 8px;
            border: 4px solid var(--color-secondary-accent);
            box-shadow: 0 8px 20px var(--color-shadow);
            flex-shrink: 0;
        }
        .singer-main-bio {
            flex-grow: 1;
            color: var(--color-text-dark);
            font-size: 1.1em;
            line-height: 1.7;
            background-color: var(--color-background-section);
            padding: 22px;
            border-radius: 8px;
            box-shadow: 0 2px 10px var(--color-shadow);
        }
        .singer-main-bio p { margin-bottom: 1em; }

        h2 {
            font-family: 'Playfair Display', serif;
            font-size: 2.2em;
            color: var(--color-primary-light);
            margin-top: 45px;
            margin-bottom: 20px;
            padding-bottom: 10px;
            border-bottom: 1px solid var(--color-border-light);
        }
        .content-block {
            background-color: var(--color-background-section);
            padding: 25px;
            border-radius: 8px;
            box-shadow: 0 2px 10px var(--color-shadow);
            color: var(--color-text-dark);
            font-size: 1.1em;
            line-height: 1.7;
            margin-bottom: 30px;
        }
        .content-block p { margin-bottom: 1em; }

        @media (max-width: 768px) {
            .master-container { margin: 20px auto; padding: 20px; max-width: 95%; }
            h1 { font-size: 2.5em; margin-bottom: 30px; }
            .singer-hero-section { flex-direction: column; align-items: center; gap: 20px; }
            .singer-portrait-large { width: 80%; height: auto; max-width: 280px; }
            .singer-main-bio, .content-block { padding: 20px; font-size: 1em; }
            h2 { font-size: 1.8em; margin-top: 35px; }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="master-container">
        <h1>wadih alsafi</h1>

        <div class="singer-hero-section">
            <img src="/PICS/wadih_alsafi.jpg" alt="wadih alsafi" class="singer-portrait-large" />
            <div class="singer-main-bio">
                <p>
                    A Lebanese singer and composer (1921–2013), called “The Voice of Lebanon” for his deep, powerful vocals and his role in shaping Lebanese folk and patriotic music.
                </p>
                <p>
                    Born in a small village in Niha, in southern Lebanon, into a Maronite Christian family.
                </p>
                <p>
                    Began singing as a child, showing exceptional vocal talent.
                </p>
                <p>
                    At 17 years old, he won a national singing contest held by Lebanese Radio (1938) — chosen as the best voice among hundreds of contestants.
                </p>
                <p>
                    This victory launched his musical career that would span over 75 years.
                </p>
            </div>
        </div>

        <h2>History :</h2>
        <div class="content-block">
            <p>
                Wadih El Safi’s music embodied Lebanon’s mountains, villages, and spirit.
            </p>
            <p>
                He sang of love for the homeland, faith, and human dignity — messages that transcended religion and politics.
            </p>
            <p>
                During the Lebanese Civil War (1975–1990), his voice united people and offered hope.
            </p>
            <p>
                He is remembered as the musical ambassador of Lebanon to the world.
            </p>
            <p>
                Decorated by the Lebanese President, the Pope, and UNESCO.
            </p>
            <p>
                Received numerous lifetime achievement awards for his contribution to Arabic music.
            </p>
            <p>
                Recognized as one of the most important Arab vocalists of the 20th century.
            </p>
            <p>
                Known for his humility, humor, and wisdom.
            </p>
            <p>
                His music carried messages of peace, unity, and gratitude.
            </p>
            <p>
                Even late in life, he continued to perform worldwide — from Lebanon to Europe, the Americas, and the Gulf.
            </p>
            <p>
                When he passed away in 2013, Lebanon declared national mourning.
                Thousands attended his funeral, calling him “Abu El-Ghina El-Lubnani” — The Father of Lebanese Song.
            </p>
        </div>
    </div>
</asp:Content>
