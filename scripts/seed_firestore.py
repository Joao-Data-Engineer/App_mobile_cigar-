"""
Script para cargar productos de muestra en Firebase Firestore.

Prerrequisitos:
    pip install firebase-admin

Cómo obtener serviceAccountKey.json:
    1. Ve a Firebase Console → Configuración del proyecto
    2. Pestaña "Cuentas de servicio"
    3. Clic en "Generar nueva clave privada"
    4. Descarga el JSON y colócalo como serviceAccountKey.json en esta carpeta
    IMPORTANTE: Nunca subas este archivo a git.

Uso:
    python scripts/seed_firestore.py
"""

import firebase_admin
from firebase_admin import credentials, firestore
from datetime import datetime

SERVICE_ACCOUNT_KEY = "scripts/serviceAccountKey.json"


def seed_products(db: firestore.Client) -> None:
    products = [
        {
            "nombre": "Cohiba Siglo VI",
            "descripcion": (
                "El Siglo VI es el puro más grande de la línea Siglos de Cohiba. "
                "Producido exclusivamente con hojas de la región Vuelta Abajo de Cuba, "
                "ofrece un sabor complejo con notas de cedro, cuero y especias suaves. "
                "Recomendado para ocasiones especiales."
            ),
            "precio": 45.00,
            "disponible": True,
            "imagenUrl": "",
            "categoria": "cubanos",
            "vitola": "Corona Grande",
            "pais": "Cuba",
            "marca": "Cohiba",
            "orden": 1,
        },
        {
            "nombre": "Montecristo No. 2",
            "descripcion": (
                "El icónico torpedo de Montecristo es uno de los puros más vendidos del "
                "mundo. Su construcción perfecta y su mezcla equilibrada lo convierten en "
                "una referencia obligada para cualquier aficionado. Notas de nuez y cedro."
            ),
            "precio": 38.50,
            "disponible": True,
            "imagenUrl": "",
            "categoria": "cubanos",
            "vitola": "Torpedo",
            "pais": "Cuba",
            "marca": "Montecristo",
            "orden": 2,
        },
        {
            "nombre": "Arturo Fuente Opus X",
            "descripcion": (
                "El Opus X es el puro insignia de Arturo Fuente, elaborado íntegramente "
                "en República Dominicana. Mezcla audaz con capa dominicana que aporta "
                "cuerpo completo, dulzura y complejidad únicos en el mercado."
            ),
            "precio": 52.00,
            "disponible": True,
            "imagenUrl": "",
            "categoria": "dominicanos",
            "vitola": "Robusto",
            "pais": "República Dominicana",
            "marca": "Arturo Fuente",
            "orden": 3,
        },
        {
            "nombre": "Padrón 1964 Anniversary",
            "descripcion": (
                "Creado para celebrar el 35 aniversario de la marca Padrón, el 1964 "
                "Anniversary es elaborado con tabaco añejado en barrica de bourbon. "
                "Perfil maduro con chocolate oscuro, café y cedro. Acabado largo y elegante."
            ),
            "precio": 29.00,
            "disponible": True,
            "imagenUrl": "",
            "categoria": "nicaragüenses",
            "vitola": "Torpedo",
            "pais": "Nicaragua",
            "marca": "Padrón",
            "orden": 4,
        },
        {
            "nombre": "Liga Privada No. 9",
            "descripcion": (
                "Originalmente creado como mezcla privada para Drew Estate, el Liga "
                "Privada No. 9 se convirtió en favorito por su carácter terroso y su "
                "capa oscura de Connecticut broadleaf. Notas de tierra, chocolate y pepper."
            ),
            "precio": 24.00,
            "disponible": False,
            "imagenUrl": "",
            "categoria": "nicaragüenses",
            "vitola": "Robusto",
            "pais": "Nicaragua",
            "marca": "Drew Estate",
            "orden": 5,
        },
        {
            "nombre": "Romeo y Julieta Wide Churchill",
            "descripcion": (
                "Clásico cubano de Romeo y Julieta en un vitola Wide Churchill. "
                "Construcción impecable con mezcla suave a media. Ideal para "
                "principiantes y aficionados que buscan un fumado elegante y accesible."
            ),
            "precio": 22.00,
            "disponible": True,
            "imagenUrl": "",
            "categoria": "cubanos",
            "vitola": "Churchill",
            "pais": "Cuba",
            "marca": "Romeo y Julieta",
            "orden": 6,
        },
    ]

    col = db.collection("products")
    for product in products:
        product["creadoEn"] = datetime.utcnow()
        product["actualizadoEn"] = datetime.utcnow()
        # Usar el nombre como ID para evitar duplicados al re-ejecutar
        doc_id = product["nombre"].lower().replace(" ", "-").replace(".", "")
        col.document(doc_id).set(product)
        print(f"  ✓ {product['nombre']}")

    print(f"\nTotal: {len(products)} productos cargados en Firestore.")


def main() -> None:
    print("Conectando a Firebase...")
    cred = credentials.Certificate(SERVICE_ACCOUNT_KEY)
    firebase_admin.initialize_app(cred)
    db = firestore.client()
    print("Cargando productos de muestra...")
    seed_products(db)
    print("\nListo. Abre la app para ver los productos.")


if __name__ == "__main__":
    main()
