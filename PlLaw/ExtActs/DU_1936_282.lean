import PlLaw.Ext

/-! DU/1936/282: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1936_282
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1924/926" => .uchylony
  | "DU/1934/509" => .uchylony
  | "DU/1936/282" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2016/160" => .uchylony
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2020/1041" => .uchylony
  | "DU/2020/1740" => .uchylony
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2021/1655" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2021/1655"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/1936/282"⟩, ⟨1, "DU/2021/1655"⟩, ⟨24, "DU/2020/2320"⟩, ⟨24, "DU/2021/1509"⟩, ⟨24, "DU/1964/93"⟩, ⟨69, "DU/2020/2320"⟩, ⟨69, "DU/2012/1529"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2016/160"⟩, ⟨24, "DU/2020/1740"⟩, ⟨69, "DU/2020/1041"⟩, ⟨167, "DU/1924/926"⟩, ⟨170, "DU/1934/509"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1936_282
