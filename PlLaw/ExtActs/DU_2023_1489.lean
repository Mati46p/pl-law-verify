import PlLaw.Ext

/-! DU/2023/1489: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1489
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/461" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2008/1055" => .obowiazujacy
  | "DU/2009/700" => .obowiazujacy
  | "DU/2013/628" => .obowiazujacy
  | "DU/2016/904" => .obowiazujacy
  | "DU/2018/1590" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2008/1055"⟩, ⟨4, "DU/1990/461"⟩, ⟨11, "DU/1990/462"⟩, ⟨17, "DU/2002/1112"⟩, ⟨18, "DU/2009/700"⟩, ⟨21, "DU/2013/628"⟩, ⟨22, "DU/2016/904"⟩, ⟨23, "DU/2018/1590"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1489
