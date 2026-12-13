import PlLaw.Ext

/-! DU/1999/1256: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1999_1256
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1997/153" => .uchylony
  | "DU/1997/468" => .uchylony
  | "DU/1997/934" => .obowiazujacy
  | "DU/1998/1116" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/610" => .obowiazujacy
  | "DU/1998/651" => .uchylony
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/756" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1998/929" => .uchylony
  | "DU/1999/1236" => .uchylony
  | "DU/1999/1255" => .obowiazujacy
  | "DU/1999/439" => .uchylony
  | "DU/1999/483" => .uchylony
  | "DU/1999/636" => .obowiazujacy
  | "DU/1999/700" => .uchylony
  | "DU/1999/777" => .uchylony
  | "DU/1999/802" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1998/887"⟩, ⟨0, "DU/1998/1118"⟩, ⟨0, "DU/1999/228"⟩, ⟨0, "DU/1999/636"⟩, ⟨0, "DU/1999/875"⟩, ⟨40, "DU/1964/93"⟩, ⟨104, "DU/1998/668"⟩, ⟨104, "DU/1998/1118"⟩, ⟨104, "DU/1999/636"⟩, ⟨105, "DU/1998/756"⟩, ⟨105, "DU/1998/887"⟩, ⟨105, "DU/1998/1116"⟩, ⟨105, "DU/1999/1255"⟩, ⟨111, "DU/1997/934"⟩, ⟨111, "DU/1998/610"⟩, ⟨111, "DU/1998/668"⟩, ⟨111, "DU/1998/1118"⟩, ⟨118, "DU/1999/636"⟩, ⟨136, "DU/1964/93"⟩, ⟨137, "DU/1998/887"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1999/802"⟩, ⟨104, "DU/1998/651"⟩, ⟨105, "DU/1997/153"⟩, ⟨105, "DU/1997/468"⟩, ⟨105, "DU/1998/929"⟩, ⟨105, "DU/1999/439"⟩, ⟨105, "DU/1999/483"⟩, ⟨105, "DU/1999/700"⟩, ⟨105, "DU/1999/777"⟩, ⟨105, "DU/1999/802"⟩, ⟨105, "DU/1999/1236"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1999_1256
