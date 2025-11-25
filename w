<!DOCTYPE html>
<html lang="pl">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width,initial-scale=1.0">
  <title>Wędkarski Poradnik</title>
  <style>
    :root {
      --color-background: #fcfcf9;
      --color-surface: #fffefd;
      --color-text: #13343b;
      --color-primary: #21808d;
      --color-secondary: #5e5240;
      --color-border: #e6e6e6;
      --color-accent: #32b8c6;
    }
    html, body {
      font-family: "Segoe UI", sans-serif;
      background: var(--color-background);
      color: var(--color-text);
      margin: 0;
      padding: 0;
    }
    header {
      background: var(--color-primary);
      color: #fff;
      padding: 2rem 1rem 1.5rem 1rem;
      text-align: center;
      border-bottom: 4px solid var(--color-accent);
    }
    main {
      max-width: 1000px;
      margin: 2rem auto;
      padding: 1rem;
      background: var(--color-surface);
      border-radius: 12px;
      box-shadow: 0 2px 12px rgba(33,128,141,0.06);
      border: 1px solid var(--color-border);
    }
    h1, h2 {
      font-weight: 700;
      margin-bottom: .6em;
    }
    nav {
      display: flex;
      flex-wrap: wrap;
      justify-content: center;
      gap: 1em;
      margin: 1.5em 0 2em 0;
    }
    nav button {
      background: var(--color-primary);
      color: #fff;
      border: none;
      border-radius: 8px;
      padding: .6em 1.4em;
      font-size: 1.08em;
      cursor: pointer;
      transition: background .2s;
    }
    nav button.active,
    nav button:hover,
    nav button:focus-visible {
      background: var(--color-accent);
      color: #fff;
      outline: 2px solid var(--color-accent);
    }
    section {
      display: none;
      margin-top: 1em;
    }
    section.active {
      display: block;
    }
    figure {
      background: #f6fbfc;
      border-radius: 8px;
      border: 1px solid #dbe8e9;
      margin: 1.5em auto;
      display: flex;
      flex-direction: column;
      align-items: center;
      max-width: 450px;
      box-shadow: 0 2px 8px rgba(33,128,141,0.05);
    }
    figure img {
      max-width: 100%;
      border-radius: 6px 6px 0 0;
      object-fit: cover;
      width: 100%;
    }
    figure figcaption {
      padding: .6em .8em;
      text-align: center;
      color: var(--color-secondary);
      font-size: .98em;
      background: #f5f5fa;
      border-top: 1px solid #eee;
      border-radius: 0 0 8px 8px;
    }
    .fish-table {
      width: 100%;
      border-collapse: collapse;
      margin: 1.5em 0;
      font-size: 1em;
    }
    .fish-table th, .fish-table td {
      border: 1px solid #e6e6e6;
      padding: .6em .7em;
      text-align: left;
      background: #fff;
    }
    .fish-table th {
      background: #ccecf1;
      color: #13343b;
      font-weight: 600;
    }
    .tips-list {
      margin: 1em 0 2em 1.3em;
      padding: 0 0 0 1.1em;
      list-style: square;
      color: var(--color-primary);
    }
    .editable-section {
      margin-top: 1.7em;
      background: #f6f8f9;
      border-left: 5px solid var(--color-accent);
      padding: 1.2em .9em;
      border-radius: 0 8px 8px 0;
    }
    .editable-section label {
      display: block;
      font-weight: 500;
      color: var(--color-secondary);
      margin-bottom: .6em;
    }
    .editable-section textarea {
      width: 100%;
      min-height: 85px;
      border-radius: 7px;
      border: 1px solid #d1d6db;
      font-size: 1em;
      padding: .7em 1em;
      margin-bottom: .7em;
      background: #fff;
      color: var(--color-text);
      resize: vertical;
    }
    .editable-section button {
      background: var(--color-accent);
      color: #fff;
      border: none;
      border-radius: 7px;
      font-size: .98em;
      padding: .6em 1.7em;
      cursor: pointer;
      transition: background .2s;
      margin-bottom: .6em;
    }
    @media (max-width: 650px) {
      main {padding: .4em 0.2em;}
      h1 {font-size: 1.45em;}
      .fish-table th, .fish-table td {font-size: .97em;}
    }
  </style>
</head>
<body>
  <header>
    <h1>Wędkarski Poradnik – Najlepsze Pory, Przynęty i Gatunki Ryb</h1>
    <p>Sprawdź kiedy warto iść na ryby, poznaj skuteczne przynęty oraz popularne gatunki ryb w Polsce.</p>
    <p style="font-size: 0.9em; margin-top: 1em; opacity: 0.95;">
      <strong>Link do strony:</strong>
    </p>
    <div style="background: rgba(255,255,255,0.15); padding: 0.8em 1em; border-radius: 6px; margin: 0.5em 0; display: flex; align-items: center; gap: 0.8em; flex-wrap: wrap;">
      <input type="text" value="https://ppl-ai-code-interpreter-files.s3.amazonaws.com/web/direct-files/f0e28c614795396ad6b38d1f91e85a5c/88c943bb-e467-44a4-9a8c-f002fd033fc3/canvas-app/index.html" readonly style="flex: 1; min-width: 250px; padding: 0.6em 0.8em; border: 1px solid rgba(255,255,255,0.3); border-radius: 4px; background: rgba(255,255,255,0.05); color: #fff; font-size: 0.9em; font-family: monospace;">
      <button onclick="copyLink()" style="background: #fff; color: #21808d; border: none; border-radius: 4px; padding: 0.6em 1.2em; font-weight: 600; cursor: pointer; transition: background 0.2s;">Skopiuj</button>
    </div>
  </header>
  <main>
    <nav>
      <button type="button" data-tab="timetable" class="active">Najlepsze pory na połów</button>
      <button type="button" data-tab="baits">Najlepsze przynęty</button>
      <button type="button" data-tab="fish">Gatunki ryb</button>
      <button type="button" data-tab="tips">Porady</button>
    </nav>

    <!-- Najlepsze pory na połów -->
    <section id="timetable" class="active">
      <h2>Najlepsze pory dnia i pory roku na łowienie ryb</h2>
      <figure>
        <img src="https://pplx-res.cloudinary.com/image/upload/v1764070916/search_images/21f6e0e4c86cfeb9ba453fd79b37e68eeab6b992.jpg" alt="Wędkowanie o świcie – rybak nad jeziorem w porannej mgle">
        <figcaption>Wędkowanie o świcie – jeden z najlepszych momentów na udane połowy</figcaption>
      </figure>
      <h3>Pory dnia</h3>
      <ul class="tips-list">
        <li><strong>Świt (4:00–8:00)</strong>: Najskuteczniejsza pora! Ryby szukają pożywienia po nocy – bardzo aktywne są: <b>szczupaki, okonie, pstrągi</b> i płocie. Woda jest najspokojniejsza.</li>
        <li><strong>Wieczór (18:00–22:00):</strong> Druga najlepsza pora! Ryby wychodzą z kryjówek na żerowisko – aktywne: <b>karpy, sandacze, leszczy, szczupaki</b>.</li>
        <li><strong>Noc (21:00–4:00):</strong> Szczególnie karpy, sandacze i leszczy żerują intensywnie. Wymagana doświadczenie i cierpliwość.</li>
        <li><strong>Popołudnie (12:00–16:00):</strong> Najgorsza pora – ryby chowają się w cieniu. Łów możliwy jedynie w ciemnych dniach lub głębokich kryjówkach.</li>
      </ul>
      <h3>Najlepsze pory roku</h3>
      <ul class="tips-list">
        <li><strong>Wiosna (marzec–maj):</strong> Idealne – ryby wybudzają się z zimowego stanu i żerują aktywnie. Szczupaki, pstrągi i leszczy są najaktywniejsze. Temperatura rosnąca = lepsze brania.</li>
        <li><strong>Lato (czerwiec–sierpień):</strong> Trudne – upały powodują senność ryb. Łów w nocy, wczesnym rankiem lub w burach. Karpy żerują głównie nocą.</li>
        <li><strong>Jesień (wrzesień–listopad):</strong> Doskonałe – drugi najlepszy sezon! Ryby gromadzą energię na zimę. Wszystkie gatunki są aktywne, zwłaszcza przed pierwszymi mrozami.</li>
        <li><strong>Zima (grudzień–luty):</strong> Trudne, ale możliwe – ryby są w letargu pod lodem, ale szukają pożywienia. Wymaga cierpliwości. Najlepsze przy zmianach pogody.</li>
      </ul>
      <div class="editable-section" data-edit="timetable">
        <label for="timetable-text">Edytuj opis pory połowów:</label>
        <textarea id="timetable-text">Najlepsze godziny na połów to świt i wieczór – wtedy większość ryb jest najbardziej aktywna i najchętniej żeruje.</textarea>
        <button onclick="saveEditable('timetable')">Zapisz opis</button>
        <div id="timetable-msg" role="status" style="color: #21808d; font-weight:400;"></div>
      </div>
    </section>

    <!-- Najlepsze przynęty -->
    <section id="baits">
      <h2>Najlepsze przynęty wędkarskie</h2>
      <figure>
        <img src="https://pplx-res.cloudinary.com/image/upload/v1764070916/search_images/89c7ae364d4a6730996385594d6932f8f2c71a6e.jpg" alt="Przynęty na szczupaka – różne rodzaje i kolory">
        <figcaption>Skuteczne przynęty na szczupaka (sprawdź: woblery, gumy rybki, błystki obrotowe)</figcaption>
      </figure>
      
      <h3>Gumy i przynęty miękkie</h3>
      <table class="fish-table">
        <thead>
          <tr><th>Rodzaj</th><th>Rozmiar</th><th>Kolory</th><th>Zastosowanie</th><th>Zdjęcie</th></tr>
        </thead>
        <tbody>
          <tr>
            <td><b>Guma rybka (Shad)</b></td>
            <td>7–15 cm</td>
            <td>Srebrny, naturalne, czarny, fluo</td>
            <td>Szczupak, sandacz, okoń</td>
            <td><img src="https://pplx-res.cloudinary.com/image/upload/v1764070916/search_images/22c7ae364d4a6730996385594d6932f8f2c71a6e.jpg" style="max-width:80px;" alt="Guma rybka"></td>
          </tr>
          <tr>
            <td><b>Twister</b></td>
            <td>5–10 cm</td>
            <td>Fluo, naturalne, metaliczne</td>
            <td>Okoń, sandacz, mniejsze szczupaki</td>
            <td><img src="https://pplx-res.cloudinary.com/image/upload/v1764070916/search_images/e069d9a7875133667a5ca02edfe346e1e4e0dcc4.jpg" style="max-width:80px;" alt="Twister"></td>
          </tr>
          <tr>
            <td><b>Ripper</b></td>
            <td>8–12 cm</td>
            <td>Oliwa, brąz, srebro</td>
            <td>Sandacz, szczupak, okoń</td>
            <td><img src="https://pplx-res.cloudinary.com/image/upload/v1764070916/search_images/31f6e0e4c86cfeb9ba453fd79b37e68eeab6b992.jpg" style="max-width:80px;" alt="Ripper"></td>
          </tr>
        </tbody>
      </table>

      <h3>Woblery i przynęty twardsze</h3>
      <table class="fish-table">
        <thead>
          <tr><th>Typ</th><th>Długość</th><th>Waga</th><th>Głębokość</th><th>Zastosowanie</th></tr>
        </thead>
        <tbody>
          <tr>
            <td><b>Wobbler pływający</b></td>
            <td>5–12 cm</td>
            <td>5–15 g</td>
            <td>0–0,5 m</td>
            <td>Szczupak, sandacz na płytkiach</td>
          </tr>
          <tr>
            <td><b>Wobbler nurkujący</b></td>
            <td>7–15 cm</td>
            <td>8–20 g</td>
            <td>1–5 m</td>
            <td>Sandacz, szczupak w głębokich wodach</td>
          </tr>
          <tr>
            <td><b>Błystka obrotowa (Mepps)</b></td>
            <td>6–12 cm</td>
            <td>3–15 g</td>
            <td>Uniwersalna</td>
            <td>Szczupak, okoń, pstrąg – wszystkie ryby</td>
          </tr>
        </tbody>
      </table>

      <h3>Przynęty naturalne i specjalne</h3>
      <table class="fish-table">
        <thead>
          <tr><th>Przynęta</th><th>Rozmiar</th><th>Sezon</th><th>Ryby docelowe</th><th>Szczegóły</th></tr>
        </thead>
        <tbody>
          <tr>
            <td><b>Boilies (na karpia)</b></td>
            <td>14–25 mm</td>
            <td>maj–wrzesień</td>
            <td>Karp</td>
            <td>Smaki: czekolada, ananasem, kokos, makowiec. Topnienie: 24–48 godz.</td>
          </tr>
          <tr>
            <td><b>Gumy karpiowe (waftersy)</b></td>
            <td>12–20 mm</td>
            <td>kwiecień–październik</td>
            <td>Karp, leszcz</td>
            <td>Kolory: brązowe, żółte, naturalne. Lepsze przyczepienie do dna.</td>
          </tr>
          <tr>
            <td><b>Ziarna (kukurydza, słonecznik)</b></td>
            <td>pojedyncze</td>
            <td>maj–październik</td>
            <td>Karp, leszcz</td>
            <td>Gotowanie: 30–60 min. Zapachy: karmelowe, owocowe.</td>
          </tr>
          <tr>
            <td><b>Robaki (białe, czerwone)</b></td>
            <td>2–5 cm</td>
            <td>przez cały rok</td>
            <td>Pstrąg, okoń, leszcz</td>
            <td>Uniwersalne, żywe. Przechowywanie w piasku lub trocinach.</td>
          </tr>
          <tr>
            <td><b>Żywe rybki</b></td>
            <td>5–15 cm</td>
            <td>przez cały rok</td>
            <td>Szczupak, sandacz</td>
            <td>Najskuteczniejsze – ryby naturalne. Haczyk nr 4–6.</td>
          </tr>
        </tbody>
      </table>

      <figure>
        <img src="https://pplx-res.cloudinary.com/image/upload/v1764070916/search_images/a84e21ec088eef181edbdae1ae9b4ef874795f53.jpg" alt="Przynęta karpiowa – kulki proteinowe, ziarna">
        <figcaption>Najlepsze przynęty na karpia: ziarna, kulki proteinowe, kukurydza</figcaption>
      </figure>
      <figure>
        <img src="https://pplx-res.cloudinary.com/image/upload/v1764070916/search_images/5896a463c345070e8b976fbc8cfa6dd4b5e684c5.jpg" alt="Przynęty na okonia">
        <figcaption>Kolorowe gumy i wirówki skuteczne na okonia</figcaption>
      </figure>
      <div class="editable-section" data-edit="baits">
        <label for="baits-text">Edytuj opis przynęt:</label>
        <textarea id="baits-text">
Dopasuj przynętę do ryby i warunków – np. w słońcu wybieraj błyszczące i jasne kolory, w pochmurne dni bardziej jaskrawe lub naturalne barwy. Żywa przynęta (białe robaki, rosówki) zawsze działa!
        </textarea>
        <button onclick="saveEditable('baits')">Zapisz opis</button>
        <div id="baits-msg" role="status" style="color: #21808d; font-weight:400;"></div>
      </div>
    </section>

    <!-- Gatunki ryb -->
    <section id="fish">
      <h2>Popularne gatunki ryb w Polsce</h2>
      <table class="fish-table">
        <thead>
          <tr><th>Gatunek</th><th>Opis</th><th>Zdjęcie</th></tr>
        </thead>
        <tbody>
          <tr>
            <td><b>Szczupak</b></td>
            <td>
              <b>"Król polskich wód"</b> – drapieżny, wytrzymały, żeruje głównie na mniejsze ryby. Długość: 30–100 cm. Żaden miesiąc nie jest zły, ale <b>najlepsze sezony to wiosna (marzec–kwiecień)</b> po zmiękczeniu lodu, <b>jesień (sierpień–październik)</b> oraz <b>zimę (listopad–styczeń)</b>. Szczupaki aktywnie żerują o <b>świcie (5:00–8:00)</b> i <b>wieczorem (18:00–22:00)</b>. W lecie ukrywają się w cieniu trzcin i głębokich dziurach. <b>Przynęty:</b> woblery, gumy rybki (10–15 cm), błystki Mepps, żywe rybki. <b>Sprzęt:</b> wędka 2,4–2,7 m, żyłka 0,25–0,35 mm, haczyki nr 6–8.
            </td>
            <td><img src="https://pplx-res.cloudinary.com/image/upload/v1764070916/search_images/5b4b8d7a49e975aad062b3bf76d063f7b873a65c.jpg" style="max-width:100px;" alt="Szczupak"></td>
          </tr>
          <tr>
            <td><b>Sandacz</b></td>
            <td>
              Preferuje <b>głębokie, czyste wody</b> – najczęściej na 3–8 metrach. Długość: 20–50 cm. <b>Sezony:</b> <b>wiosna (kwiecień–maj)</b>, <b>jesień (wrzesień–październik)</b> – najbardziej aktywny. Lato: żeruje głównie w nocy i wczesnym rankiem. <b>Najlepsze pory:</b> wieczór (18:00–1:00 w nocy) i świt. Brania są słabe w upalny dzień. <b>Przynęty:</b> gumy rybki ripper (7–12 cm), twistery, małe wobelki naturalnych kolorów (srebro, oliwa, brąz). <b>Sprzęt:</b> wędka 2,4–2,7 m, żyłka 0,20–0,28 mm, system wodzików.
            </td>
            <td><img src="https://pplx-res.cloudinary.com/image/upload/v1764070916/search_images/206a46f08df6c7a48d3ac7ff5a48e6fe3f3bfda8.jpg" style="max-width:100px;" alt="Sandacz"></td>
          </tr>
          <tr>
            <td><b>Pstrąg potokowy</b></td>
            <td>
              <b>Ryba zimnych, czystych wód</b> – strefy górskie i podgórskie. Długość: 15–40 cm. <b>Sezony:</b> najlepszy <b>wiosną i jesienią (marzec–maj, wrzesień–listopad)</b> – wtedy pstrągi są najbardziej aktywne. Latem chowają się w głębokich jamach potoków. <b>Pory:</b> wczesny ranek (5:00–9:00) i wieczór (17:00–22:00). <b>Przynęty naturalne:</b> białe robaki, larwy chrząszczy, małe żywe rybki, owady wodne. <b>Fly fishing:</b> sztuczne muchy sezonowe. <b>Sprzęt:</b> wędka 1,8–2,1 m, żyłka cienka 0,12–0,18 mm, haczyki małe nr 12–16.
            </td>
            <td><img src="https://pplx-res.cloudinary.com/image/upload/v1764070916/search_images/bba4fdee5432d6f5e24228f97f877ce6b69f5f13.jpg" style="max-width:100px;" alt="Pstrąg potokowy"></td>
          </tr>
          <tr>
            <td><b>Karp</b></td>
            <td>
              <b>Ryba jeszcze bardziej przezorna niż myślimy</b> – wymaga cierpliwości i dobrej obsady. Długość: 40–120 cm. <b>Sezony:</b> najlepszy <b>maj–czerwiec i sierpień–wrzesień</b> – karpy żerują najbardziej aktywnie. Lato: bardzo aktywne nocą i wczesnym rankiem. Zima: słabsze brania. <b>Pory:</b> świt (4:00–8:00) i zmierzch (19:00–2:00 w nocy). <b>Przynęty:</b> boilies, ziarna (kukurydza, słonecznik), zbożowe kulki proteinowe, zbite z gliny kokosy. Mieszanki: czekolada, sztuczne owoce, makowiec. <b>Sprzęt:</b> wędka 3–3,6 m, żyłka 0,30–0,40 mm, haczyki nr 2–4, podbierak.
            </td>
            <td><img src="https://pplx-res.cloudinary.com/image/upload/v1764070917/search_images/67e5024bf8746a29fa38812a53bc6f717e0707dc.jpg" style="max-width:100px;" alt="Karp"></td>
          </tr>
          <tr>
            <td><b>Leszcz</b></td>
            <td>
              <b>Ryba stadna żerująca przy dnie</b> – szuka pożywienia w mulach i piaskach. Długość: 20–50 cm. <b>Sezony:</b> <b>wiosna i jesień</b> są najlepsze – brania intensywne. Lato: zmniejszona aktywność, żeruje głównie w nocy. <b>Pory:</b> przedzmierzchek (17:00–21:00), świt (5:00–8:00), po burzy. Przy niskim ciśnieniu brania się intensyfikuje. <b>Przynęty:</b> robaki (białe, czerwone), pęczki glistów, larwy owadów wodnych, zbożowe kulki, makuch. <b>Sprzęt:</b> wędka 3–3,6 m, żyłka 0,18–0,25 mm, haczyki nr 10–14, paletka zanęty.
            </td>
            <td><img src="https://pplx-res.cloudinary.com/image/upload/v1764070916/search_images/871aea88f0252ced6bd69ed3ef8dfc13ff486d18.jpg" style="max-width:100px;" alt="Leszcz"></td>
          </tr>
        </tbody>
      </table>
      <div class="editable-section" data-edit="fish">
        <label for="fish-text">Edytuj opis gatunków ryb:</label>
        <textarea id="fish-text">Najpopularniejsze gatunki w Polsce to szczupak, sandacz, pstrąg potokowy, karp i leszcz. Każda z nich ma inne zwyczaje – poznaj je, by zwiększyć szanse na udany połów!</textarea>
        <button onclick="saveEditable('fish')">Zapisz opis</button>
        <div id="fish-msg" role="status" style="color: #21808d; font-weight:400;"></div>
      </div>
    </section>

    <!-- Porady -->
    <section id="tips">
      <h2>Wędkarskie porady i sprzęt</h2>
      <ul class="tips-list">
        <li>Dobierz sprzęt do łowiska – na jezioro użyj dłuższej wędki niż na rzekę.</li>
        <li>Zawsze sprawdzaj pogodę! Przy niskim ciśnieniu i stabilnej pogodzie szansa na brania rośnie.</li>
        <li>Na początek wybierz uniwersalną żyłkę 0,20–0,30 mm – sprawdzi się przy większości połowów.</li>
        <li>Wędkuj w cichych miejscach – hałas może odstraszyć ryby.</li>
        <li>Sprawdzaj lokalne przepisy dotyczące połowu oraz ochrony ryb.</li>
      </ul>
      <div class="editable-section" data-edit="tips">
        <label for="tips-text">Edytuj własną poradę:</label>
        <textarea id="tips-text">
Najlepszy wędkarz to taki, który szanuje naturę! Zawsze zbieraj śmieci po sobie i wypuszczaj małe ryby.
        </textarea>
        <button onclick="saveEditable('tips')">Zapisz poradę</button>
        <div id="tips-msg" role="status" style="color: #21808d; font-weight:400;"></div>
      </div>
    </section>
  </main>
  <script>
    // Tab navigation
    const navBtns = document.querySelectorAll("nav button");
    const sections = document.querySelectorAll("main > section");
    navBtns.forEach(btn => {
      btn.addEventListener("click", () => {
        navBtns.forEach(b => b.classList.remove("active"));
        btn.classList.add("active");
        const tab = btn.dataset.tab;
        sections.forEach(sec => sec.classList.toggle("active", sec.id === tab));
      });
    });

    function saveEditable(tab) {
      const textarea = document.querySelector('[data-edit="'+tab+'"] textarea');
      const msg = document.getElementById(tab+"-msg");
      const val = textarea.value.trim();
      if(val.length === 0) {
        msg.textContent = "Opis nie może być pusty!";
        msg.style.color = "#c0152f";
        return;
      }
      msg.textContent = "Zapisano!";
      msg.style.color = "#21808d";
      setTimeout(() => { msg.textContent = ""; }, 1800);
    }
  </script>
</body>
</html>
