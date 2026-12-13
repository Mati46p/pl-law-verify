import PlLaw.Ext

/-! DU/2002/1674: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_1674
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1997/153" => .uchylony
  | "DU/1997/468" => .uchylony
  | "DU/1998/1116" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/756" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1998/929" => .uchylony
  | "DU/1999/1215" => .obowiazujacy
  | "DU/1999/1236" => .uchylony
  | "DU/1999/1255" => .obowiazujacy
  | "DU/1999/360" => .obowiazujacy
  | "DU/1999/439" => .uchylony
  | "DU/1999/483" => .uchylony
  | "DU/1999/700" => .uchylony
  | "DU/1999/777" => .uchylony
  | "DU/1999/802" => .uchylony
  | "DU/2000/1041" => .obowiazujacy
  | "DU/2000/118" => .obowiazujacy
  | "DU/2000/1311" => .uchylony
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/230" => .uchylony
  | "DU/2000/238" => .obowiazujacy
  | "DU/2000/26" => .obowiazujacy
  | "DU/2000/678" => .obowiazujacy
  | "DU/2000/948" => .obowiazujacy
  | "DU/2001/1050" => .uchylony
  | "DU/2001/1194" => .obowiazujacy
  | "DU/2001/1382" => .obowiazujacy
  | "DU/2001/1792" => .obowiazujacy
  | "DU/2001/1796" => .obowiazujacy
  | "DU/2001/298" => .uchylony
  | "DU/2001/539" => .obowiazujacy
  | "DU/2001/64" => .obowiazujacy
  | "DU/2001/924" => .obowiazujacy
  | "DU/2001/961" => .obowiazujacy
  | "DU/2001/968" => .obowiazujacy
  | "DU/2002/1271" => .obowiazujacy
  | "DU/2002/1673" => .obowiazujacy
  | "DU/2002/253" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2002/749" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨18, "DU/1974/141"⟩, ⟨23, "DU/1998/756"⟩, ⟨23, "DU/1998/887"⟩, ⟨23, "DU/1998/1116"⟩, ⟨23, "DU/1999/1255"⟩, ⟨23, "DU/2000/136"⟩, ⟨23, "DU/2000/1041"⟩, ⟨23, "DU/2001/64"⟩, ⟨23, "DU/2001/539"⟩, ⟨23, "DU/2001/961"⟩, ⟨23, "DU/2001/1382"⟩, ⟨23, "DU/2001/1796"⟩, ⟨23, "DU/2002/253"⟩, ⟨23, "DU/2002/676"⟩, ⟨23, "DU/2002/1271"⟩, ⟨27, "DU/1998/1118"⟩, ⟨27, "DU/1999/360"⟩, ⟨27, "DU/1999/774"⟩, ⟨27, "DU/1999/801"⟩, ⟨27, "DU/1999/1215"⟩, ⟨27, "DU/2000/26"⟩, ⟨27, "DU/2000/118"⟩, ⟨27, "DU/2000/238"⟩, ⟨27, "DU/2000/678"⟩, ⟨27, "DU/2000/948"⟩, ⟨27, "DU/2001/64"⟩, ⟨27, "DU/2001/924"⟩, ⟨27, "DU/2001/968"⟩, ⟨27, "DU/2001/1194"⟩, ⟨27, "DU/2001/1792"⟩, ⟨27, "DU/2002/676"⟩, ⟨27, "DU/2002/1673"⟩, ⟨33, "DU/2002/1673"⟩, ⟨61, "DU/1974/141"⟩, ⟨68, "DU/1964/296"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨23, "DU/1997/153"⟩, ⟨23, "DU/1997/468"⟩, ⟨23, "DU/1998/929"⟩, ⟨23, "DU/1999/439"⟩, ⟨23, "DU/1999/483"⟩, ⟨23, "DU/1999/700"⟩, ⟨23, "DU/1999/777"⟩, ⟨23, "DU/1999/802"⟩, ⟨23, "DU/1999/1236"⟩, ⟨23, "DU/2000/230"⟩, ⟨23, "DU/2000/1311"⟩, ⟨23, "DU/2001/1050"⟩, ⟨23, "DU/2002/749"⟩, ⟨27, "DU/2001/298"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_1674
