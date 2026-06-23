<%@ Page Title="" Language="C#" MasterPageFile="~/Site2.Master" AutoEventWireup="true" CodeBehind="fairuz.aspx.cs" Inherits="project_singers.fairuz" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <title>fairuz</title>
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
        <h1>fairuz</h1>

        <div class="singer-hero-section">
            <img src="/PICS/fairuz.jpg" alt="fairuz" class="singer-portrait-large" />
            <div class="singer-main-bio">
                <p>
                    A Lebanese legend born in 1934, whose ethereal voice and collaboration with the Rahbani Brothers made her the Voice of Lebanon and a timeless symbol of love, faith, and national pride.
                </p>
                <p>
                    Born in a modest family in the mountain village of Jabal al Arz.
                </p>
                <p>
                    Her father worked as a typesetter in a printing press.
                </p>
                <p>
                    Fairuz showed a passion for singing at an early age — she would sing at school and at church choirs.
                </p>
                <p>
                    She was discovered by Halim El Roumi, a Lebanese composer and head of Lebanese Radio, who gave her the stage name Fairuz.
                </p>
                <p>
                    She began working with the Rahbani Brothers (Assi and Mansour) — and that partnership changed Arabic music forever.
                </p>
            </div>
        </div>

        <h2>History :</h2>
        <div class="content-block">
            <p>
                During the Lebanese Civil War (1975–1990), Fairuz refused to take political sides.
            </p>
            <p>
                Yet, her songs about Lebanon became symbols of unity and peace — she sang for the people, not politicians.
            </p>
            <p>
                Her concerts abroad were emotional gatherings for the Lebanese diaspora, keeping hope alive.
            </p>
            <p>
                Her 1976 song “Bhebbak Ya Lebnan” became a national hymn during the war.      
            </p>
            <p>
                Decorated by Lebanon, Jordan, France, Tunisia, and Morocco for her cultural contributions.
            </p>
            <p>
                Honored by UNESCO and the Arab League as one of the most important Arab artists of the 20th century.
            </p>
            <p>
                Named “Ambassador to the Stars” by Lebanese media for her role in elevating Arabic art globally.
            </p>
            <p>
                In 2020, French President Emmanuel Macron personally visited her at home in Beirut to honor her.
            </p>
            <p>
                Fairuz is more than a singer — she’s a national symbol, a spiritual voice, and a cultural bridge.
            </p>
            <p>
                Her music is played in every Arab home, café, and morning radio show — especially in Lebanon, where her voice is part of the sunrise.
            </p>
            <p>
                Younger generations continue to rediscover her through remixes and film soundtracks.
            </p>
            <p>
                Her son Ziad Rahbani, a composer and pianist, continues her artistic legacy with jazz-influenced music.
            </p>
        </div>
    </div>
</asp:Content>
