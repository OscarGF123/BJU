import requests
from django.conf import settings

URL_IMPORTAR = "https://api.track123.com/gateway/open-api/tk/v2/track/import"


class Track123Error(Exception):
    pass


def registrar_guia(numero, courier="inter-rapidisimo-inter-rapidsimo"):
    item = {"trackNo": numero}
    
    item["courierCode"] = courier if courier else ""


    respuesta = requests.post(
        URL_IMPORTAR,
        json=[item],
        headers={
            "Track123-Api-Secret": settings.TRACK123_API_KEY,
            "Content-Type": "application/json",
        },
        timeout=10,
    )

    try:
        cuerpo = respuesta.json()
    except ValueError:
        cuerpo = {}

    if respuesta.status_code == 429 or str(cuerpo.get("code")) == "A0706":
        raise Track123Error("Límite de peticiones excedido")

    respuesta.raise_for_status()
    return cuerpo