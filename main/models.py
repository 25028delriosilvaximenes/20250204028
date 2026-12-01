from django.db import models

class Perfil(models.Model):
    naran_kompletu = models.CharField(max_length=100)
    imajen = models.ImageField(upload_to='profile/', blank=True)
    titlu = models.CharField(max_length=100)
    introdusaun = models.TextField()
    biografia = models.TextField()
    data_moris = models.DateField(blank=True, null=True)
    enderesu = models.CharField(max_length=200)
    email = models.EmailField()
    telefone = models.CharField(max_length=30)

    def __str__(self):
        return self.naran_kompletu

class Edukasaun(models.Model):
    instituisaun = models.CharField(max_length=150)
    nivel_edukasaun = models.CharField(max_length=100)
    tinan_hahu = models.PositiveIntegerField()
    tinan_remata = models.PositiveIntegerField(blank=True, null=True)

    class Meta:
        ordering = ['-tinan_hahu']

    def __str__(self):
        return f"{self.instituisaun} - {self.nivel_edukasaun}"

class Skill(models.Model):
    naran_skill = models.CharField(max_length=50)
    grau = models.PositiveIntegerField(default=80)

    def __str__(self):
        return self.naran_skill

class Projetu(models.Model):
    naran_projetu = models.CharField(max_length=50)
    deskrisaun = models.TextField()
    teknologia = models.CharField(max_length=200, blank=True, default='')
    imajen = models.ImageField(upload_to='projects/', blank=True)
    link = models.URLField(blank=True)

    def __str__(self):
        return self.naran_projetu

class Experiensia(models.Model):
    naran_kompania = models.CharField(max_length=150)
    pozisaun = models.CharField(max_length=100)
    data_hahu = models.DateField()
    data_remata = models.DateField(blank=True, null=True)
    deskrisaun = models.TextField(blank=True)
    
    class Meta():
        ordering = ['-data_hahu']
    
    def __str__(self):
        return f"{self.pozisaun} - {self.naran_kompania}"

class Kontaktu_mensajen(models.Model):
    naran = models.CharField(max_length=100)
    email = models.EmailField()
    sujeitu = models.CharField(max_length=150)
    mensajen = models.TextField()
    data_kriasaun = models.DateTimeField(auto_now_add=True)
    
    class Meta():
        ordering = ['-data_kriasaun']
        
    def __str__(self):
        return f"{self.naran} - {self.sujeitu}"