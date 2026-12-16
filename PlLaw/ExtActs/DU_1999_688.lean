import PlLaw.Ext

/-! DU/1999/688: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1999_688
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1999/688" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2011/112" => .obowiazujacy
  | "DU/2014/498" => .obowiazujacy
  | "DU/2017/1223" => .uchylony
  | "DU/2017/1523" => .uchylony
  | "DU/2018/1000" => .obowiazujacy
  | "DU/2018/1349" => .obowiazujacy
  | "DU/2018/1544" => .obowiazujacy
  | "DU/2018/4" => .obowiazujacy
  | "DU/2018/754" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1999/688"⟩, ⟨0, "DU/2000/718"⟩, ⟨1, "DU/2014/498"⟩, ⟨2, "DU/2018/4"⟩, ⟨4, "DU/2014/498"⟩, ⟨5, "DU/2018/4"⟩, ⟨33, "DU/2018/1000"⟩, ⟨33, "DU/2018/1349"⟩, ⟨33, "DU/2011/112"⟩, ⟨56, "DU/2018/1544"⟩, ⟨56, "DU/2014/498"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/1523"⟩, ⟨33, "DU/2018/754"⟩, ⟨56, "DU/2017/1223"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1999_688
