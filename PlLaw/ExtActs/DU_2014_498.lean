import PlLaw.Ext

/-! DU/2014/498: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2014_498
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1933/162" => .uchylony
  | "DU/1960/168" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2013/732" => .uchylony
  | "DU/2014/498" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/2294" => .obowiazujacy
  | "DU/2019/756" => .uchylony
  | "DU/2020/1057" => .uchylony
  | "DU/2020/1298" => .obowiazujacy
  | "DU/2020/256" => .uchylony
  | "DU/2020/695" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2019/2294"⟩, ⟨0, "DU/2020/695"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2014/498"⟩, ⟨1, "DU/2019/2294"⟩, ⟨1, "DU/2020/695"⟩, ⟨4, "DU/2003/873"⟩, ⟨15, "DU/2003/873"⟩, ⟨16, "DU/2003/873"⟩, ⟨75, "DU/2003/873"⟩, ⟨86, "DU/2003/873"⟩, ⟨110, "DU/2020/695"⟩, ⟨110, "DU/2020/1298"⟩, ⟨110, "DU/1960/168"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2019/756"⟩, ⟨4, "DU/2020/1057"⟩, ⟨110, "DU/2020/256"⟩, ⟨133, "DU/2013/732"⟩, ⟨133, "DU/1933/162"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2014_498
