import PlLaw.Ext

/-! DU/2015/1795: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1795
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1982/147" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2001/1229" => .uchylony
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2013/1030" => .uchylony
  | "DU/2013/707" => .uchylony
  | "DU/2014/121" => .uchylony
  | "DU/2015/1590" => .obowiazujacy
  | "DU/2015/1642" => .obowiazujacy
  | "DU/2015/349" => .obowiazujacy
  | "DU/2015/469" => .uchylony
  | "DU/2015/704" => .uchylony
  | "DU/2015/982" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨9, "DU/1964/93"⟩, ⟨10, "DU/1991/24"⟩, ⟨11, "DU/2015/1590"⟩, ⟨11, "DU/2015/1642"⟩, ⟨22, "DU/2000/1037"⟩, ⟨27, "DU/2000/1037"⟩, ⟨48, "DU/2015/982"⟩, ⟨108, "DU/2015/349"⟩, ⟨110, "DU/2012/1529"⟩, ⟨114, "DU/2012/1529"⟩, ⟨126, "DU/2000/1037"⟩, ⟨145, "DU/1982/147"⟩, ⟨263, "DU/2012/1529"⟩, ⟨285, "DU/1964/93"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨9, "DU/2014/121"⟩, ⟨10, "DU/2015/704"⟩, ⟨11, "DU/2015/469"⟩, ⟨11, "DU/2001/1229"⟩, ⟨22, "DU/2013/1030"⟩, ⟨145, "DU/2013/707"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1795
