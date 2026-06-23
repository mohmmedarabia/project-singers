<%@ Page Title="" Language="C#" MasterPageFile="~/Site2.Master" AutoEventWireup="true" CodeBehind="melhembarakat.aspx.cs" Inherits="project_singers.melhembarakat" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <title>melhem barakat</title>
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
        <h1>melhem barakat</h1>

        <div class="singer-hero-section">
            <img src="/PICS/melhem_barakat.jpg" alt="melhem barakat" class="singer-portrait-large" />
            <div class="singer-main-bio">
                <p>
                    A Lebanese composer and singer (1942–2016), famous for his powerful voice and unique blend of traditional Lebanese melodies with romantic and theatrical flair.
                </p>
                <p>
                    Melhem inherited a love of music from his father, who was a carpenter and taught him to play the oud. 
                </p>
                <p>
                    He dropped out of school around age 18 to enroll in the National Institute of Music (without his father’s knowledge). He studied music theory, solfège, and Eastern singing. 
                </p>
                <p>
                    Later he left the Institute to start his professional career.
                </p>
            </div>
        </div>

        <h2>History :</h2>
        <div class="content-block">
            <p>
                His career started in the 1960s. 
            </p>
            <p>
                He worked with the Rahbani Brothers (famous Lebanese theatrical / musicals composers) initially, participating in their musicals and operettas. 
            </p>
            <p>
                Afterwards he pursued a solo career, composing, singing, and performing. 
            </p>
            <p>
                He became known for composing songs for other prominent Arab singers too — Sabah, Samira Tewfik, Wadih El Safi, Majida El Roumi among them.
            </p>
            <p>
                Barakat died of prostate cancer on 28 October 2016 in Achrafieh, Lebanon, at Hôtel-Dieu de France hospital. 
            </p>
            <p>
                His funeral was widely attended, and his death was seen as a major loss for Lebanese and Arab music. 
            </p>
            <p>
                He is celebrated as one of Lebanon’s musical icons; his style is influential, especially for artists who favor Lebanese colloquial song and live performance artistry. 
            </p>
            <p>
                On 15 August 2021, Google honored him with a Google Doodle in many Middle East / North Africa countries on what would have been his 76th birthday.
            </p>
        </div>
    </div>
</asp:Content>
