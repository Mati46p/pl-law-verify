import PlLaw.Ext

/-! DU/2018/2399: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_2399
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/461" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/779" => .obowiazujacy
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2003/1176" => .obowiazujacy
  | "DU/2006/708" => .obowiazujacy
  | "DU/2006/709" => .obowiazujacy
  | "DU/2010/523" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2018/138" => .obowiazujacy
  | "DU/2018/729" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1990/179"⟩, ⟨6, "DU/1990/462"⟩, ⟨13, "DU/1990/461"⟩, ⟨16, "DU/1997/555"⟩, ⟨17, "DU/1997/779"⟩, ⟨25, "DU/2001/1353"⟩, ⟨34, "DU/2002/676"⟩, ⟨43, "DU/2003/1176"⟩, ⟨46, "DU/2006/709"⟩, ⟨49, "DU/2006/708"⟩, ⟨61, "DU/2010/523"⟩, ⟨65, "DU/2013/1650"⟩, ⟨69, "DU/2018/138"⟩, ⟨80, "DU/2018/729"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_2399
