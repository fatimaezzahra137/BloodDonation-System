import streamlit as st
import qrcode
import os
from fpdf import FPDF
from PIL import Image
from backend.db_connection import get_connection
from backend.utils import fetch_data
import pandas as pd

def generate_donor_card(id_don, nom, prenom, groupe, region, tel):
    # Génération du QR Code
    qr = qrcode.QRCode(
        version=1, 
        error_correction=qrcode.constants.ERROR_CORRECT_L, 
        box_size=8,
        border=2
    )
    qr.add_data(f"DONNEUR_ID:{id_don}")
    qr.make(fit=True)

    img_qr = qr.make_image(fill_color="black", back_color="white").convert('RGB')
    qr_path = f"temp_qr_{id_don}.png"
    img_qr.save(qr_path)

    # Création du PDF (Carte ID 85x55mm)
    pdf = FPDF(orientation='L', unit='mm', format=(85, 55))
    pdf.set_margins(0, 0, 0)
    pdf.set_auto_page_break(auto=False, margin=0)
    pdf.add_page()

    # Bandeau rouge
    pdf.set_fill_color(200, 0, 0)
    pdf.rect(0, 0, 85, 10, 'F')

    # ✅ Titre centré
    pdf.set_font('Arial', 'B', 7)
    pdf.set_text_color(255, 255, 255)
    pdf.cell(55, 10, "CENTRE NATIONAL DE TRANSFUSION SANGUINE", align='C')

    # Infos Donneur
    pdf.set_text_color(0, 0, 0)
    pdf.set_font('Arial', 'B', 8)
    pdf.text(5, 15, f"ID: {id_don}")

    pdf.set_font('Arial', '', 7)
    pdf.text(5, 21, f"NOM: {nom.upper()}")
    pdf.text(5, 26, f"PRENOM: {prenom}")
    pdf.text(5, 31, f"VILLE: {region}")
    pdf.text(5, 36, f"TEL: {tel}")

    # Groupe sanguin (en haut à droite)
    pdf.set_draw_color(200, 0, 0)
    pdf.rect(60, 12, 20, 10)
    pdf.set_font('Arial', 'B', 12)
    pdf.set_text_color(200, 0, 0)
    pdf.text(65, 19, groupe)

    # ✅ QR Code centré en bas
    pdf.image(qr_path, x=30, y=38, w=25)

    pdf_output = pdf.output(dest='S').encode('latin-1')

    if os.path.exists(qr_path):
        os.remove(qr_path)

    return pdf_output

def main():
    st.title("👥 Gestion des Donneurs")

    # ✅ Formulaire d'enregistrement
    st.subheader("📝 Nouvel Enregistrement")
    with st.form("form_donneur"):
        col1, col2 = st.columns(2)
        with col1:
            id_donneur = st.number_input("ID Donneur", min_value=1, step=1)
            nom = st.text_input("Nom")
            prenom = st.text_input("Prénom")
        with col2:
            groupe = st.selectbox("Groupe Sanguin", ["A+", "A-", "B+", "B-", "AB+", "AB-", "O+", "O-"])
            region = st.text_input("Région")
            tel = st.text_input("Téléphone")
        
        nb_dons = st.number_input("Nombre de dons (manuel)", min_value=0, step=1)

        submit = st.form_submit_button("Enregistrer et Générer la Carte")

    if submit:
        if not nom or not prenom:
            st.error("Champs obligatoires manquants.")
        else:
            try:
                conn = get_connection()
                cur = conn.cursor()
                cur.callproc("donneur_mgmt_pkg.register_donneur", [id_donneur, groupe, nom, region, prenom, tel])
                conn.commit()

                st.success(f"✅ Donneur {nom} enregistré !")

                pdf_bytes = generate_donor_card(id_donneur, nom, prenom, groupe, region, tel)

                st.download_button(
                    label="📥 Télécharger la Carte Donneur",
                    data=pdf_bytes,
                    file_name=f"carte_{id_donneur}.pdf",
                    mime="application/pdf"
                )

                # ✅ Carte de statut colorée
                if nb_dons >= 5:
                    st.markdown(
                        f"""
                        <div style="background-color: lightgreen; padding: 10px; border-radius: 5px;">
                            🎁 Bonus actif : 🟢 Fidèle ({nb_dons} dons)<br>
                            ✅ Priorité en cas de besoin
                        </div>
                        """,
                        unsafe_allow_html=True
                    )
                else:
                    st.markdown(
                        f"""
                        <div style="background-color: lightcoral; padding: 10px; border-radius: 5px;">
                            Donneur 🔴 Normal ({nb_dons} dons)
                        </div>
                        """,
                        unsafe_allow_html=True
                    )

            except Exception as e:
                st.error(f"Erreur Oracle : {e}")
            finally:
                if 'conn' in locals(): conn.close()

    st.divider()
    st.subheader("📋 Liste des Donneurs")
    df = fetch_data(
        "SELECT donneur_id, nom, prenom, groupe_sanguin, region FROM donneur ORDER BY donneur_id DESC",
        ["ID", "Nom", "Prénom", "Groupe", "Région"],
        "Donneurs"
    )
    if not df.empty:
        st.dataframe(df, width='stretch')

    # ✅ Recherche d'un donneur existant
    st.divider()
    st.subheader("🔍 Rechercher un Donneur")
    search_id = st.number_input("ID du donneur à rechercher", min_value=1, step=1)
    search_button = st.button("Rechercher")

    if search_button:
        try:
            conn = get_connection()
            cur = conn.cursor()
            cur.execute("SELECT donneur_id, nom, prenom, groupe_sanguin, region FROM donneur WHERE donneur_id=:id", {"id": search_id})
            result = cur.fetchone()
            conn.close()

            if result:
                st.write(f"🆔 {result[0]} | 👤 {result[1]} {result[2]} | 🩸 {result[3]} | 📍 {result[4]}")

                nb_dons_search = st.number_input("Nombre de dons pour ce donneur", min_value=0, step=1, key=f"dons_{result[0]}")

                # ✅ Carte de statut colorée
                if nb_dons_search >= 5:
                    st.markdown(
                        f"""
                        <div style="background-color: lightgreen; padding: 10px; border-radius: 5px;">
                            🎁 Bonus actif : 🟢 Fidèle ({nb_dons_search} dons)<br>
                            ✅ Priorité en cas de besoin
                        </div>
                        """,
                        unsafe_allow_html=True
                    )
                else:
                    st.markdown(
                        f"""
                        <div style="background-color: lightcoral; padding: 10px; border-radius: 5px;">
                            Donneur 🔴 Normal ({nb_dons_search} dons)
                        </div>
                        """,
                        unsafe_allow_html=True
                    )
            else:
                st.error("❌ Aucun donneur trouvé avec cet ID.")

        except Exception as e:
            st.error(f"Erreur Oracle : {e}")

if __name__ == "__main__":
    main()





