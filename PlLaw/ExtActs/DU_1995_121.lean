import PlLaw.Ext

/-! DU/1995/121: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1995_121
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1984/97" => .obowiazujacy
  | "DU/1995/121" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2002/1271" => .obowiazujacy
  | "DU/2016/2260" => .obowiazujacy
  | "DU/2016/40" => .uchylony
  | "DU/2017/1055" => .uchylony
  | "DU/2017/1523" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1995/121"⟩, ⟨0, "DU/2000/718"⟩, ⟨1, "DU/2002/1271"⟩, ⟨2, "DU/2007/768"⟩, ⟨3, "DU/2007/1029"⟩, ⟨4, "DU/2016/2260"⟩, ⟨6, "DU/2002/1271"⟩, ⟨7, "DU/2007/768"⟩, ⟨8, "DU/2007/1029"⟩, ⟨9, "DU/2016/2260"⟩, ⟨24, "DU/1996/561"⟩, ⟨73, "DU/1984/97"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/1523"⟩, ⟨24, "DU/2017/1055"⟩, ⟨73, "DU/2016/40"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1995_121
