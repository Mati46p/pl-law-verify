import PlLaw.Ext

/-! DU/2019/1824: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_1824
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2004/76" => .obowiazujacy
  | "DU/2004/872" => .uchylony
  | "DU/2007/427" => .obowiazujacy
  | "DU/2009/799" => .obowiazujacy
  | "DU/2009/975" => .uchylony
  | "DU/2015/308" => .uchylony
  | "DU/2015/349" => .obowiazujacy
  | "DU/2017/1853" => .uchylony
  | "DU/2017/2160" => .uchylony
  | "DU/2018/1312" => .uchylony
  | "DU/2018/1936" => .uchylony
  | "DU/2018/627" => .uchylony
  | "DU/2019/1149" => .uchylony
  | "DU/2019/1353" => .uchylony
  | "DU/2019/504" => .obowiazujacy
  | "DU/2019/83" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2004/76"⟩, ⟨29, "DU/2007/427"⟩, ⟨32, "DU/2019/1318"⟩, ⟨32, "DU/2009/799"⟩, ⟨45, "DU/2019/83"⟩, ⟨45, "DU/2019/504"⟩, ⟨45, "DU/2015/349"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/1853"⟩, ⟨17, "DU/2019/1149"⟩, ⟨17, "DU/2004/872"⟩, ⟨29, "DU/2018/1936"⟩, ⟨32, "DU/2017/2160"⟩, ⟨33, "DU/2019/1353"⟩, ⟨33, "DU/2009/975"⟩, ⟨34, "DU/2018/1312"⟩, ⟨34, "DU/2015/308"⟩, ⟨45, "DU/2018/627"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_1824
