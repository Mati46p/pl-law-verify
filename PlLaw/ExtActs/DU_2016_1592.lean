import PlLaw.Ext

/-! DU/2016/1592: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_1592
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2007/1379" => .obowiazujacy
  | "DU/2010/404" => .obowiazujacy
  | "DU/2013/1160" => .obowiazujacy
  | "DU/2015/143" => .obowiazujacy
  | "DU/2016/1389" => .uchylony
  | "DU/2016/266" => .obowiazujacy
  | "DU/2016/704" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2007/1379"⟩, ⟨10, "DU/2010/404"⟩, ⟨10, "DU/2016/266"⟩, ⟨15, "DU/2013/1160"⟩, ⟨28, "DU/2015/143"⟩, ⟨29, "DU/2016/266"⟩, ⟨30, "DU/2015/143"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2016/704"⟩, ⟨15, "DU/2016/1389"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_1592
