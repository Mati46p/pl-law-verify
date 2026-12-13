import PlLaw.Ext

/-! DU/2015/1813: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1813
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1982/147" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2013/707" => .uchylony
  | "DU/2013/885" => .uchylony
  | "DU/2014/121" => .uchylony
  | "DU/2015/1536" => .uchylony
  | "DU/2015/349" => .obowiazujacy
  | "DU/2015/351" => .uchylony
  | "DU/2015/415" => .obowiazujacy
  | "DU/2015/672" => .uchylony
  | "DU/2015/704" => .uchylony
  | "DU/2015/765" => .obowiazujacy
  | "DU/2015/982" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨7, "DU/1964/93"⟩, ⟨8, "DU/1991/24"⟩, ⟨109, "DU/1960/168"⟩, ⟨121, "DU/2009/1240"⟩, ⟨131, "DU/1982/147"⟩, ⟨159, "DU/2015/415"⟩, ⟨159, "DU/2015/765"⟩, ⟨192, "DU/2015/982"⟩, ⟨309, "DU/2015/349"⟩, ⟨318, "DU/2012/1529"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨7, "DU/2014/121"⟩, ⟨8, "DU/2015/704"⟩, ⟨121, "DU/2013/885"⟩, ⟨131, "DU/2013/707"⟩, ⟨151, "DU/2015/351"⟩, ⟨151, "DU/2015/672"⟩, ⟨151, "DU/2015/1536"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1813
