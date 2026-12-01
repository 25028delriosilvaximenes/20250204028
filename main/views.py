from django.shortcuts import render, redirect
from django.contrib import messages
from .models import Perfil, Edukasaun, Skill, Projetu, Experiensia, Kontaktu_mensajen

def home(request):
    if request.method == 'POST':
        Kontaktu_mensajen.objects.create(
            naran=request.POST.get('naran'),
            email=request.POST.get('email'),
            sujeitu=request.POST.get('sujeitu'),
            mensajen=request.POST.get('mensajen')
        )
        messages.success(request, "Mensajen haruka ho susesu!")
        return redirect('/#contact')
    
    kontextu = {
        'perfil': Perfil.objects.first(),
        'edukasaun': Edukasaun.objects.all(),
        'skills': Skill.objects.all(),
        'projetu': Projetu.objects.all(),
        'experiensia': Experiensia.objects.all(),
    }
    return render(request, 'main/index.html', kontextu)