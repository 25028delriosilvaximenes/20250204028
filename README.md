# Website Portofóliu Pessoál ho Django no MySQL

Website portofóliu pessoál ne'ebé modernu, responsivu no profissional. Dezenvolve ho **Python Django** no database **MySQL** hodi aprezenta identidade, edukasaun, abilidade, projetu, esperiénsia no kontaktu.

**Autór:** Delrio Silva Ximenes
**NRE:** 20250204028

---

## Fitur Website

- **Home:** naran kompletu, fotografia perfil, títulu/profisaun ho animasaun ketik, introdusaun badak no botaun *Contact Me*.
- **About Me:** biografia, data moris, fatin moris, email no telefone.
- **Education:** istória edukasaun (instituisaun, nivel, tinan hahú no remata).
- **Skills:** abilidade teknolojia ho barra persentajen.
- **Projects:** projetu ne'ebé dezenvolve ona (naran, deskrisaun, foto, teknolojia no link).
- **Experience (opsionál):** esperiénsia servisu.
- **Contact:** formuláriu mensajen husi visitante.
- **Dark / Light mode:** tema metin no mutin ho kór *magenta neon*.
- **Admin Dashboard:** login/logout, jere perfil, edukasaun, skills, projetu, esperiénsia no haree mensajen visitante.

## Teknolojia ne'ebé Uza

| Teknolojia | Funsaun |
|---|---|
| Python | Linguajen programasaun |
| Django | Framework backend |
| HTML5 | Estrutura website |
| CSS3 | Design website |
| JavaScript | Interatividade |
| Bootstrap 5 | Responsive design |
| MySQL | Database |
| Django Admin | Administrasaun kontéudu |

## Estrutura Folder

```
├── config/          # Konfigurasaun projetu (settings.py, urls.py)
├── main/            # Aplikasaun prinsipál
│   ├── migrations/
│   ├── templates/main/index.html
│   ├── admin.py
│   ├── models.py
│   ├── urls.py
│   └── views.py
├── media/           # Foto perfil no foto projetu
├── db_portfolio/    # File database (db_portfolio.sql)
├── manage.py
└── requirements.txt
```

## Database

Database naran **`db_portfolio`** ho tabela/modelu hirak ne'e:

- `Perfil`
- `Edukasaun`
- `Skill`
- `Projetu`
- `Experiensia`
- `Kontaktu_mensajen`

## Oinsá Halao Projetu

### 1. Prepara ambiente

Instala **Python**, **MySQL** (Laragon ka XAMPP) no hatudu servisu MySQL.

### 2. Download projetu no instala pakote

```
python -m venv venv
venv\Scripts\activate
pip install -r requirements.txt
```

### 3. Kria no import database

1. Loke phpMyAdmin.
2. Kria database foun naran `db_portfolio` (collation `utf8mb4_unicode_ci`).
3. Hili database ne'e, klik tab **Import**, hili file `db_portfolio/db_portfolio.sql`, depois klik **Import**.

### 4. Konfigura database

Loke `config/settings.py` no hare bloku `DATABASES`. Troka `USER` no `PASSWORD` tuir MySQL iha ita nia komputador:

```python
DATABASES = {
    'default': {
        'ENGINE': 'django.db.backends.mysql',
        'NAME': 'db_portfolio',
        'USER': 'root',
        'PASSWORD': '',
        'HOST': 'localhost',
        'PORT': '3306',
    }
}
```

### 5. Halao servidor

```
python manage.py runserver
```

- Website: http://127.0.0.1:8000/
- Admin: http://127.0.0.1:8000/admin

Se presiza kria konta admin foun:

```
python manage.py createsuperuser
```

## Nota

- Foto perfil no foto projetu rai iha folder `media/`.
- Mensajen husi visitante sei rai iha tabela `Kontaktu_mensajen` no bele haree liu husi Django Admin.

---

Trabalho Final (individu), Desenvolvimento Website Portofóliu Pessoál Utilizando Python Django no Database MySQL.
