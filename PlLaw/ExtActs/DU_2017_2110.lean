import PlLaw.Ext

/-! DU/2017/2110: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_2110
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2005/114" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2014/1138" => .obowiazujacy
  | "DU/2014/1491" => .obowiazujacy
  | "DU/2015/2198" => .obowiazujacy
  | "DU/2016/1355" => .obowiazujacy
  | "DU/2016/1638" => .uchylony
  | "DU/2016/1948" => .obowiazujacy
  | "DU/2016/2260" => .obowiazujacy
  | "DU/2017/1200" => .obowiazujacy
  | "DU/2017/1311" => .uchylony
  | "DU/2017/1938" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2004/2135"⟩, ⟨28, "DU/2005/114"⟩, ⟨29, "DU/2016/1948"⟩, ⟨29, "DU/2016/2260"⟩, ⟨29, "DU/2011/654"⟩, ⟨33, "DU/2014/1138"⟩, ⟨33, "DU/2014/1491"⟩, ⟨33, "DU/2015/2198"⟩, ⟨33, "DU/2016/1355"⟩, ⟨33, "DU/2017/1200"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/1938"⟩, ⟨28, "DU/2017/1311"⟩, ⟨29, "DU/2016/1638"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_2110
