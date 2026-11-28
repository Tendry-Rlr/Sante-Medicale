import requests
import segno
import os
from pathlib import Path
import io
from PIL import Image

def prefixeNomFichier():
    prefixFileName = "http://localhost:77/patients/"
    return prefixFileName

def generateQRCODE(url, cdn):
    try:
        reponse = requests.get(url)
        data = reponse.json()
        # print(data)
            
        prefixe = prefixeNomFichier()

        for patient in data:
            idPatientStr = str(patient.get("id"))
            path = cdn + idPatientStr
            print(path) # chemin + id
            
            if not existQRCODE(path=path):
                fileName = prefixe + idPatientStr
                # print(fileName)
                
                output_dir = Path(path + "/qrcode")
                print(output_dir)
                
                payload = f"{fileName}"
                
                # nom du fichier
                output_path = output_dir / f"{idPatientStr}_qrcode.jpeg"
                
                buffer = io.BytesIO()
                
                # generer le QR code
                contenu = ""
                qrcode = segno.make_qr(contenu)
                qrcode.save(buffer, kind = "png")
                
                buffer.seek(0)
                
                with Image.open(buffer) as img:
                    img.convert("RGB").save(output_path, format="JPEG")
                
                            
    except requests.exceptions.RequestException as e:
        print("Erreur lors de la requête :", e)  
        print("server de l'API non demarree")      

def existQRCODE(path):
    pathQR = path + "/qrcode"  
      
    if os.path.exists(path) and os.path.exists(pathQR):
        dossier = Path(pathQR)
        if dossier.is_dir() and any(entry.is_file() for entry in dossier.iterdir()):
            return True
    
    os.makedirs(pathQR, exist_ok=True)
    
    return False


url = "http://localhost:8080/Sante/api/patients"
# cdnPath = "CDN/patients/"
cdnPath = "/usr/local/CDN/patients/"

generateQRCODE(url=url, cdn=cdnPath)
