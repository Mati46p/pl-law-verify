import PlLaw.Ext

/-! DU/2003/507: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_507
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/398" => .uchylony
  | "DU/1993/34" => .obowiazujacy
  | "DU/1995/487" => .uchylony
  | "DU/1997/604" => .obowiazujacy
  | "DU/1998/1060" => .obowiazujacy
  | "DU/1998/602" => .uchylony
  | "DU/2000/488" => .obowiazujacy
  | "DU/2000/544" => .uchylony
  | "DU/2001/1114" => .uchylony
  | "DU/2001/1802" => .obowiazujacy
  | "DU/2001/497" => .obowiazujacy
  | "DU/2001/499" => .uchylony
  | "DU/2001/786" => .uchylony
  | "DU/2001/857" => .uchylony
  | "DU/2001/971" => .obowiazujacy
  | "DU/2002/1089" => .obowiazujacy
  | "DU/2002/1271" => .obowiazujacy
  | "DU/2002/128" => .uchylony
  | "DU/2002/1806" => .obowiazujacy
  | "DU/2002/220" => .obowiazujacy
  | "DU/2002/253" => .obowiazujacy
  | "DU/2002/517" => .obowiazujacy
  | "DU/2002/632" => .obowiazujacy
  | "DU/2002/922" => .obowiazujacy
  | "DU/2002/984" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨20, "DU/2001/1802"⟩, ⟨20, "DU/2002/1089"⟩, ⟨20, "DU/2002/1271"⟩, ⟨23, "DU/1998/1060"⟩, ⟨23, "DU/2001/497"⟩, ⟨23, "DU/2001/971"⟩, ⟨23, "DU/2002/220"⟩, ⟨23, "DU/2002/632"⟩, ⟨23, "DU/2002/922"⟩, ⟨23, "DU/2002/1089"⟩, ⟨23, "DU/2002/1806"⟩, ⟨305, "DU/2002/253"⟩, ⟨305, "DU/2002/517"⟩, ⟨305, "DU/1993/34"⟩, ⟨439, "DU/2002/1271"⟩, ⟨441, "DU/2002/1271"⟩, ⟨442, "DU/2001/1802"⟩, ⟨442, "DU/2002/1089"⟩, ⟨442, "DU/1997/604"⟩, ⟨448, "DU/2001/1802"⟩, ⟨448, "DU/2002/1089"⟩, ⟨448, "DU/2002/1271"⟩, ⟨459, "DU/2000/488"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨20, "DU/2001/499"⟩, ⟨20, "DU/2001/786"⟩, ⟨20, "DU/2002/128"⟩, ⟨20, "DU/2002/984"⟩, ⟨23, "DU/1998/602"⟩, ⟨23, "DU/2002/984"⟩, ⟨305, "DU/2001/1114"⟩, ⟨439, "DU/2000/544"⟩, ⟨439, "DU/2002/984"⟩, ⟨439, "DU/1990/398"⟩, ⟨441, "DU/2000/544"⟩, ⟨441, "DU/2002/984"⟩, ⟨441, "DU/1990/398"⟩, ⟨442, "DU/2001/857"⟩, ⟨448, "DU/2001/499"⟩, ⟨448, "DU/2001/786"⟩, ⟨448, "DU/2002/128"⟩, ⟨448, "DU/2002/984"⟩, ⟨459, "DU/1995/487"⟩, ⟨459, "DU/2002/984"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_507
