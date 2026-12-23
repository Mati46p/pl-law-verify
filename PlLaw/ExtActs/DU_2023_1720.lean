import PlLaw.Ext

/-! DU/2023/1720: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1720
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1984/272" => .obowiazujacy
  | "DU/1992/254" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/2000/948" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2006/1829" => .obowiazujacy
  | "DU/2006/61" => .obowiazujacy
  | "DU/2011/13" => .obowiazujacy
  | "DU/2017/2361" => .obowiazujacy
  | "DU/2019/1123" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2023/967" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2011/13"⟩, ⟨64, "DU/1984/272"⟩, ⟨68, "DU/1992/254"⟩, ⟨69, "DU/1997/602"⟩, ⟨85, "DU/2000/948"⟩, ⟨104, "DU/2001/1371"⟩, ⟨109, "DU/2002/1112"⟩, ⟨117, "DU/2003/789"⟩, ⟨141, "DU/2006/61"⟩, ⟨145, "DU/2000/948"⟩, ⟨148, "DU/2006/1829"⟩, ⟨151, "DU/2017/2361"⟩, ⟨152, "DU/2019/1123"⟩, ⟨200, "DU/2019/2019"⟩, ⟨201, "DU/2023/967"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1720
