import PlLaw.Ext

/-! DU/2023/1720: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1720
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1984/272" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1992/254" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/2000/948" => .obowiazujacy
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2006/1829" => .obowiazujacy
  | "DU/2006/61" => .obowiazujacy
  | "DU/2010/857" => .obowiazujacy
  | "DU/2011/1203" => .obowiazujacy
  | "DU/2011/13" => .obowiazujacy
  | "DU/2017/2361" => .obowiazujacy
  | "DU/2019/1123" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2023/967" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2011/13"⟩, ⟨9, "DU/2001/1371"⟩, ⟨12, "DU/2003/789"⟩, ⟨42, "DU/2011/1203"⟩, ⟨69, "DU/1984/272"⟩, ⟨70, "DU/2001/1353"⟩, ⟨73, "DU/1992/254"⟩, ⟨74, "DU/1997/602"⟩, ⟨75, "DU/2010/857"⟩, ⟨90, "DU/2000/948"⟩, ⟨105, "DU/1989/163"⟩, ⟨105, "DU/1994/414"⟩, ⟨106, "DU/2001/1371"⟩, ⟨111, "DU/2002/1112"⟩, ⟨120, "DU/2003/789"⟩, ⟨147, "DU/1985/60"⟩, ⟨148, "DU/2006/61"⟩, ⟨152, "DU/2000/948"⟩, ⟨155, "DU/2006/1829"⟩, ⟨158, "DU/2017/2361"⟩, ⟨159, "DU/2019/1123"⟩, ⟨182, "DU/2019/2019"⟩, ⟨183, "DU/2023/967"⟩, ⟨217, "DU/1984/272"⟩, ⟨217, "DU/2000/948"⟩, ⟨217, "DU/2003/789"⟩, ⟨217, "DU/2019/1123"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1720
