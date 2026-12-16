import PlLaw.Ext

/-! DU/2006/1411: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2006_1411
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1994/591" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2006/1411" => .obowiazujacy
  | "DU/2006/1775" => .obowiazujacy
  | "DU/2014/1662" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/1655" => .obowiazujacy
  | "DU/2020/288" => .obowiazujacy
  | "DU/2021/187" => .obowiazujacy
  | "DU/2021/217" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2006/1411"⟩, ⟨0, "DU/2006/1775"⟩, ⟨0, "DU/2000/718"⟩, ⟨1, "DU/2014/1662"⟩, ⟨2, "DU/2019/1655"⟩, ⟨2, "DU/2020/288"⟩, ⟨2, "DU/2021/187"⟩, ⟨4, "DU/2006/1411"⟩, ⟨4, "DU/2006/1775"⟩, ⟨5, "DU/2014/1662"⟩, ⟨6, "DU/2019/1655"⟩, ⟨6, "DU/2020/288"⟩, ⟨6, "DU/2021/187"⟩, ⟨79, "DU/1994/591"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨79, "DU/2021/217"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2006_1411
