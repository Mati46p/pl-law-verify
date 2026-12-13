import PlLaw.Ext

/-! DU/2017/1386: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_1386
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/75" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2015/1220" => .obowiazujacy
  | "DU/2015/693" => .obowiazujacy
  | "DU/2016/1255" => .uchylony
  | "DU/2016/1793" => .uchylony
  | "DU/2016/708" => .uchylony
  | "DU/2017/1383" => .uchylony
  | "DU/2017/38" => .obowiazujacy
  | "DU/2017/715" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2015/693"⟩, ⟨0, "DU/2015/1220"⟩, ⟨17, "DU/1998/1118"⟩, ⟨29, "DU/2017/456"⟩, ⟨29, "DU/1991/75"⟩, ⟨41, "DU/2016/2270"⟩, ⟨41, "DU/2017/38"⟩, ⟨41, "DU/2017/715"⟩, ⟨41, "DU/1994/214"⟩, ⟨42, "DU/1998/1118"⟩, ⟨47, "DU/2004/2135"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨29, "DU/2016/1255"⟩, ⟨41, "DU/2016/708"⟩, ⟨42, "DU/2017/1383"⟩, ⟨47, "DU/2016/1793"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_1386
