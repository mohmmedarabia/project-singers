<%@ Page Title="" Language="C#" MasterPageFile="~/Site2.Master" AutoEventWireup="true" CodeBehind="georgewassouf.aspx.cs" Inherits="project_singers.WebForm1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <title>george wassouf</title>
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
        <h1>george wassouf</h1>

        <div class="singer-hero-section">
            <img src="/PICS/george_wassouf.jpg" alt="george wassouf" class="singer-portrait-large" />
            <div class="singer-main-bio">
                <p>
                    A Syrian singer born in 1961 in Kafroun, known as “Sultan El Tarab” (The Sultan of Arabic Music) for his deep, soulful voice and emotional performances blending classic and modern Arabic styles.
                </p>
                <p>
                    George started singing at a very young age — around 10 years old — performing at weddings and village events.
                </p>
                <p>
                    His deep, expressive voice stood out early, and by his teenage years he was already locally famous in Syria and Lebanon.
                </p>
                <p>
                    At age 16, he was discovered by the prominent Lebanese producer George Yazbek.
                </p>
                <p>
                    He became a household name after appearing on the Lebanese talent show “Studio El-Fan” in the early 1980s, where he stunned audiences with his emotional singing.
                </p>
            </div>
        </div>

        <h2>History :</h2>
        <div class="content-block">
            <p>
                Wassouf’s first major hit was “El-Hawa Sultan” (1984), which also gave him his lifelong nickname.
            </p>
            <p>
                Over the past 40+ years, he has released more than 30 albums and sold over 60 million records across the Arab world.
            </p>
            <p>
                His music blends classical tarab with modern Arabic pop, maintaining traditional roots while appealing to new generations.
            </p>
            <p>
                Known for his powerful, smoky voice and his unique improvisational live performances, he is one of the few artists who can hold audiences for hours.
            </p>
            <p>
                Some of His Most Famous Songs:
            </p>
            <p>
                El Hawa Sultan (الحب سلطان)  
                Kalam El Nas (كلام الناس)  
                Tabeeb Gharam (طبيب غرام)  
                Kalamak Yohsini (كلامك يحسني)  
                Salaf W Dayn (سلف ودين)  
                Habayt Aini Habayt (حبيت عيني حبيت)  
                Sibni Ghali (سيبني غالي)
            </p>
            <p>
                El Hawa Sultan remains one of his most iconic songs.
            </p>
        </div>
    </div>
</asp:Content>
