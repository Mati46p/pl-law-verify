import PlLaw.Ext

/-! DU/1984/268: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1984_268
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1965/288" => .uchylony
  | "DU/1971/254" => .uchylony
  | "DU/1982/210" => .obowiazujacy
  | "DU/1982/217" => .obowiazujacy
  | "DU/1983/188" => .uchylony
  | "DU/1989/106" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2002/558" => .obowiazujacy
  | "DU/2010/619" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2014/40" => .obowiazujacy
  | "DU/2017/1529" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨5, "DU/1964/93"⟩, ⟨15, "DU/2017/1529"⟩, ⟨59, "DU/2012/1529"⟩, ⟨59, "DU/1997/926"⟩, ⟨81, "DU/1989/106"⟩, ⟨82, "DU/1982/210"⟩, ⟨83, "DU/1982/217"⟩, ⟨122, "DU/2014/40"⟩, ⟨127, "DU/2010/619"⟩, ⟨128, "DU/1997/776"⟩, ⟨132, "DU/2017/1529"⟩, ⟨163, "DU/2002/558"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨185, "DU/1965/288"⟩, ⟨186, "DU/1971/254"⟩, ⟨187, "DU/1983/188"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1984_268
