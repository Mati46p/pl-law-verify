import PlLaw.Ext

/-! DU/2001/812: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_812
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1999/1178" => .uchylony
  | "DU/1999/703" => .obowiazujacy
  | "DU/2000/1193" => .obowiazujacy
  | "DU/2000/1250" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2000/958" => .obowiazujacy
  | "DU/2001/509" => .obowiazujacy
  | "DU/2001/679" => .uchylony
  | "DU/2001/812" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2016/1948" => .obowiazujacy
  | "DU/2017/1050" => .uchylony
  | "DU/2017/1523" => .uchylony
  | "DU/2017/1926" => .obowiazujacy
  | "DU/2017/2409" => .obowiazujacy
  | "DU/2017/379" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2001/812"⟩, ⟨0, "DU/2000/718"⟩, ⟨1, "DU/2010/1228"⟩, ⟨2, "DU/2016/1948"⟩, ⟨2, "DU/2017/379"⟩, ⟨2, "DU/2017/1926"⟩, ⟨2, "DU/2017/2409"⟩, ⟨4, "DU/2010/1228"⟩, ⟨5, "DU/2016/1948"⟩, ⟨5, "DU/2017/379"⟩, ⟨5, "DU/2017/1926"⟩, ⟨5, "DU/2017/2409"⟩, ⟨7, "DU/1999/703"⟩, ⟨30, "DU/2000/958"⟩, ⟨30, "DU/2000/1193"⟩, ⟨30, "DU/2001/509"⟩, ⟨46, "DU/2000/1250"⟩, ⟨54, "DU/2000/1250"⟩, ⟨78, "DU/2016/1947"⟩, ⟨78, "DU/2000/1250"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/1523"⟩, ⟨30, "DU/1999/1178"⟩, ⟨30, "DU/2001/679"⟩, ⟨46, "DU/2017/1050"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_812
