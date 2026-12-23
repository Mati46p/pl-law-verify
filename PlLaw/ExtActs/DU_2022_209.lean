import PlLaw.Ext

/-! DU/2022/209: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_209
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2004/879" => .obowiazujacy
  | "DU/2011/1367" => .obowiazujacy
  | "DU/2018/1480" => .obowiazujacy
  | "DU/2019/1412" => .uchylony
  | "DU/2020/900" => .uchylony
  | "DU/2021/756" => .uchylony
  | "DU/2022/180" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2001/1371"⟩, ⟨110, "DU/2004/879"⟩, ⟨120, "DU/2011/1367"⟩, ⟨123, "DU/2018/1480"⟩, ⟨139, "DU/2016/1935"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/180"⟩, ⟨110, "DU/2019/1412"⟩, ⟨120, "DU/2021/756"⟩, ⟨123, "DU/2020/900"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_209
