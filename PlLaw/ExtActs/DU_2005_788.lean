import PlLaw.Ext

/-! DU/2005/788: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2005_788
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1920/178" => .obowiazujacy
  | "DU/1962/49" => .uchylony
  | "DU/1974/85" => .uchylony
  | "DU/1990/385" => .uchylony
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/2000/1118" => .obowiazujacy
  | "DU/2000/960" => .uchylony
  | "DU/2001/679" => .uchylony
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2003/1175" => .uchylony
  | "DU/2003/1176" => .obowiazujacy
  | "DU/2003/1268" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/1807" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨104, "DU/2003/1176"⟩, ⟨147, "DU/1920/178"⟩, ⟨160, "DU/1991/24"⟩, ⟨161, "DU/1991/425"⟩, ⟨162, "DU/1997/152"⟩, ⟨166, "DU/2000/1118"⟩, ⟨168, "DU/2002/1270"⟩, ⟨169, "DU/2003/1268"⟩, ⟨170, "DU/2003/2255"⟩, ⟨171, "DU/2004/593"⟩, ⟨188, "DU/2004/2135"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2003/1175"⟩, ⟨150, "DU/1962/49"⟩, ⟨154, "DU/1974/85"⟩, ⟨159, "DU/1990/385"⟩, ⟨163, "DU/2000/960"⟩, ⟨167, "DU/2001/679"⟩, ⟨174, "DU/2004/1001"⟩, ⟨187, "DU/2004/1807"⟩, ⟨199, "DU/2003/1175"⟩, ⟨202, "DU/2003/1175"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2005_788
