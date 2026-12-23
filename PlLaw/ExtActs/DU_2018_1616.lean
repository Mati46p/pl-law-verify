import PlLaw.Ext

/-! DU/2018/1616: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_1616
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2004/94" => .uchylony
  | "DU/2007/493" => .obowiazujacy
  | "DU/2009/975" => .uchylony
  | "DU/2013/455" => .obowiazujacy
  | "DU/2017/1054" => .uchylony
  | "DU/2017/2138" => .uchylony
  | "DU/2018/1310" => .uchylony
  | "DU/2018/810" => .obowiazujacy
  | "DU/2018/954" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2018/810"⟩, ⟨47, "DU/2007/493"⟩, ⟨53, "DU/2013/455"⟩, ⟨91, "DU/2013/455"⟩, ⟨92, "DU/2013/455"⟩, ⟨93, "DU/2013/455"⟩, ⟨94, "DU/2013/455"⟩, ⟨95, "DU/2013/455"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/2138"⟩, ⟨0, "DU/2004/94"⟩, ⟨47, "DU/2018/954"⟩, ⟨48, "DU/2017/1054"⟩, ⟨48, "DU/2009/975"⟩, ⟨53, "DU/2018/1310"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_1616
