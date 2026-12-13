import PlLaw.Ext

/-! DU/2003/1609: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_1609
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/282" => .uchylony
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1994/36" => .obowiazujacy
  | "DU/1996/283" => .uchylony
  | "DU/1997/934" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/1255" => .obowiazujacy
  | "DU/2001/298" => .uchylony
  | "DU/2002/108" => .uchylony
  | "DU/2002/1230" => .uchylony
  | "DU/2002/1271" => .obowiazujacy
  | "DU/2002/1363" => .uchylony
  | "DU/2002/1399" => .uchylony
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2002/1761" => .uchylony
  | "DU/2002/58" => .uchylony
  | "DU/2002/676" => .obowiazujacy
  | "DU/2002/693" => .uchylony
  | "DU/2003/1070" => .obowiazujacy
  | "DU/2003/1188" => .uchylony
  | "DU/2003/1380" => .obowiazujacy
  | "DU/2003/391" => .uchylony
  | "DU/2003/498" => .obowiazujacy
  | "DU/2003/844" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1998/887"⟩, ⟨24, "DU/2002/1271"⟩, ⟨24, "DU/2002/1679"⟩, ⟨27, "DU/1990/179"⟩, ⟨28, "DU/1990/462"⟩, ⟨29, "DU/2002/1271"⟩, ⟨29, "DU/2003/516"⟩, ⟨29, "DU/1991/400"⟩, ⟨30, "DU/2002/676"⟩, ⟨30, "DU/2003/498"⟩, ⟨30, "DU/1994/36"⟩, ⟨85, "DU/1994/214"⟩, ⟨141, "DU/2003/844"⟩, ⟨141, "DU/2003/1380"⟩, ⟨142, "DU/1997/934"⟩, ⟨143, "DU/1998/1118"⟩, ⟨156, "DU/1999/1255"⟩, ⟨165, "DU/2002/676"⟩, ⟨165, "DU/2003/844"⟩, ⟨165, "DU/2003/1070"⟩, ⟨171, "DU/1998/887"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨24, "DU/2002/693"⟩, ⟨24, "DU/2002/1363"⟩, ⟨24, "DU/1974/282"⟩, ⟨27, "DU/2002/58"⟩, ⟨28, "DU/2002/1399"⟩, ⟨29, "DU/2002/1230"⟩, ⟨30, "DU/2002/108"⟩, ⟨141, "DU/2002/1761"⟩, ⟨141, "DU/1996/283"⟩, ⟨162, "DU/2001/298"⟩, ⟨165, "DU/2003/1188"⟩, ⟨166, "DU/2003/391"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_1609
