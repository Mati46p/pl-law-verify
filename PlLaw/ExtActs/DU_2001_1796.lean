import PlLaw.Ext

/-! DU/2001/1796: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_1796
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/153" => .uchylony
  | "DU/1997/468" => .uchylony
  | "DU/1998/1116" => .obowiazujacy
  | "DU/1998/756" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1998/929" => .uchylony
  | "DU/1999/1236" => .uchylony
  | "DU/1999/1255" => .obowiazujacy
  | "DU/1999/439" => .uchylony
  | "DU/1999/483" => .uchylony
  | "DU/1999/700" => .uchylony
  | "DU/1999/777" => .uchylony
  | "DU/1999/802" => .uchylony
  | "DU/2000/1041" => .obowiazujacy
  | "DU/2000/1311" => .uchylony
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/230" => .uchylony
  | "DU/2001/1050" => .uchylony
  | "DU/2001/1382" => .obowiazujacy
  | "DU/2001/539" => .obowiazujacy
  | "DU/2001/64" => .obowiazujacy
  | "DU/2001/961" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1998/756"⟩, ⟨0, "DU/1998/887"⟩, ⟨0, "DU/1998/1116"⟩, ⟨0, "DU/1999/1255"⟩, ⟨0, "DU/2000/136"⟩, ⟨0, "DU/2000/1041"⟩, ⟨0, "DU/2001/64"⟩, ⟨0, "DU/2001/539"⟩, ⟨0, "DU/2001/961"⟩, ⟨0, "DU/2001/1382"⟩, ⟨9, "DU/2001/961"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1997/153"⟩, ⟨0, "DU/1997/468"⟩, ⟨0, "DU/1998/929"⟩, ⟨0, "DU/1999/439"⟩, ⟨0, "DU/1999/483"⟩, ⟨0, "DU/1999/700"⟩, ⟨0, "DU/1999/777"⟩, ⟨0, "DU/1999/802"⟩, ⟨0, "DU/1999/1236"⟩, ⟨0, "DU/2000/230"⟩, ⟨0, "DU/2000/1311"⟩, ⟨0, "DU/2001/1050"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_1796
