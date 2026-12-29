import PlLaw.Ext

/-! DU/1997/779: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_779
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/230" => .obowiazujacy
  | "DU/1991/234" => .obowiazujacy
  | "DU/1994/195" => .uchylony
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1999/549" => .obowiazujacy
  | "DU/2011/13" => .obowiazujacy
  | "DU/2013/628" => .obowiazujacy
  | "DU/2019/125" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨80, "DU/2019/125"⟩, ⟨81, "DU/1997/602"⟩, ⟨86, "DU/2011/13"⟩, ⟨140, "DU/1997/555"⟩, ⟨144, "DU/1982/230"⟩, ⟨154, "DU/2013/628"⟩, ⟨155, "DU/2013/628"⟩, ⟨156, "DU/2013/628"⟩, ⟨157, "DU/2013/628"⟩, ⟨167, "DU/1999/549"⟩, ⟨169, "DU/2013/628"⟩, ⟨172, "DU/2013/628"⟩, ⟨173, "DU/2013/628"⟩, ⟨198, "DU/1974/141"⟩, ⟨242, "DU/1991/234"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨255, "DU/1994/195"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_779
