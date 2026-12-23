import PlLaw.Ext

/-! DU/2017/2111: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_2111
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1985/49" => .obowiazujacy
  | "DU/1993/34" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2015/1916" => .obowiazujacy
  | "DU/2016/2003" => .obowiazujacy
  | "DU/2017/1261" => .uchylony
  | "DU/2017/1414" => .uchylony
  | "DU/2017/1428" => .obowiazujacy
  | "DU/2017/1537" => .obowiazujacy
  | "DU/2017/1938" => .uchylony
  | "DU/2017/201" => .uchylony
  | "DU/2017/2110" => .obowiazujacy
  | "DU/2017/2111" => .obowiazujacy
  | "DU/2017/648" => .obowiazujacy
  | "DU/2017/768" => .obowiazujacy
  | "DU/2017/935" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨4, "DU/2017/2110"⟩, ⟨4, "DU/2004/2135"⟩, ⟨18, "DU/2015/1916"⟩, ⟨18, "DU/2016/2003"⟩, ⟨30, "DU/2017/2111"⟩, ⟨44, "DU/2017/648"⟩, ⟨44, "DU/2017/768"⟩, ⟨44, "DU/2017/935"⟩, ⟨44, "DU/2017/1428"⟩, ⟨44, "DU/2017/1537"⟩, ⟨44, "DU/1997/926"⟩, ⟨45, "DU/1985/49"⟩, ⟨46, "DU/1993/34"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨4, "DU/2017/1938"⟩, ⟨44, "DU/2017/201"⟩, ⟨45, "DU/2017/1261"⟩, ⟨46, "DU/2017/1414"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_2111
