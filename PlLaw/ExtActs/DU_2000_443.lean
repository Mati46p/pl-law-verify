import PlLaw.Ext

/-! DU/2000/443: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2000_443
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/439" => .obowiazujacy
  | "DU/2000/443" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2002/1824" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2010/1395" => .obowiazujacy
  | "DU/2011/676" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/1590" => .obowiazujacy
  | "DU/2019/2020" => .obowiazujacy
  | "DU/2019/2294" => .obowiazujacy
  | "DU/2019/700" => .uchylony
  | "DU/2019/730" => .obowiazujacy
  | "DU/2019/848" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2000/443"⟩, ⟨0, "DU/2000/718"⟩, ⟨1, "DU/2002/1824"⟩, ⟨2, "DU/2010/1395"⟩, ⟨3, "DU/2011/676"⟩, ⟨4, "DU/2019/109"⟩, ⟨5, "DU/2019/2020"⟩, ⟨7, "DU/2002/1824"⟩, ⟨8, "DU/2010/1395"⟩, ⟨9, "DU/2011/676"⟩, ⟨10, "DU/2019/109"⟩, ⟨11, "DU/2019/2020"⟩, ⟨17, "DU/1990/439"⟩, ⟨70, "DU/2019/730"⟩, ⟨70, "DU/2019/848"⟩, ⟨70, "DU/2019/1590"⟩, ⟨70, "DU/2019/2294"⟩, ⟨70, "DU/2005/565"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨70, "DU/2019/700"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2000_443
