import PlLaw.Ext

/-! DU/2017/2282: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_2282
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2000/1118" => .obowiazujacy
  | "DU/2007/1280" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2014/1392" => .uchylony
  | "DU/2015/1274" => .obowiazujacy
  | "DU/2017/1459" => .uchylony
  | "DU/2017/2206" => .uchylony
  | "DU/2017/60" => .obowiazujacy
  | "DU/2017/858" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2015/1274"⟩, ⟨0, "DU/2017/60"⟩, ⟨0, "DU/2017/858"⟩, ⟨0, "DU/2000/1118"⟩, ⟨52, "DU/2007/1280"⟩, ⟨53, "DU/2013/1650"⟩, ⟨66, "DU/2017/858"⟩, ⟨69, "DU/2017/858"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2014/1392"⟩, ⟨52, "DU/2017/1459"⟩, ⟨53, "DU/2017/2206"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_2282
