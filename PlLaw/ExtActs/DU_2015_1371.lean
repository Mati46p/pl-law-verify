import PlLaw.Ext

/-! DU/2015/1371: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1371
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1982/147" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2012/1512" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2013/1030" => .uchylony
  | "DU/2013/707" => .uchylony
  | "DU/2014/121" => .uchylony
  | "DU/2015/349" => .obowiazujacy
  | "DU/2015/704" => .uchylony
  | "DU/2015/982" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨9, "DU/1964/93"⟩, ⟨10, "DU/1991/24"⟩, ⟨20, "DU/2000/1037"⟩, ⟨25, "DU/2000/1037"⟩, ⟨54, "DU/2015/982"⟩, ⟨124, "DU/2012/1512"⟩, ⟨124, "DU/2013/865"⟩, ⟨153, "DU/2015/349"⟩, ⟨156, "DU/2012/1529"⟩, ⟨161, "DU/2012/1529"⟩, ⟨172, "DU/2000/1037"⟩, ⟨202, "DU/1982/147"⟩, ⟨409, "DU/2012/1529"⟩, ⟨433, "DU/1964/93"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨9, "DU/2014/121"⟩, ⟨10, "DU/2015/704"⟩, ⟨20, "DU/2013/1030"⟩, ⟨202, "DU/2013/707"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1371
