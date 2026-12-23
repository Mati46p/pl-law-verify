import PlLaw.Ext

/-! DU/2021/1626: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_1626
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/939" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2020/1896" => .uchylony
  | "DU/2021/1163" => .obowiazujacy
  | "DU/2021/1243" => .obowiazujacy
  | "DU/2021/1598" => .obowiazujacy
  | "DU/2021/685" => .uchylony
  | "DU/2021/694" => .obowiazujacy
  | "DU/2021/802" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2021/694"⟩, ⟨0, "DU/2021/802"⟩, ⟨0, "DU/2021/1163"⟩, ⟨0, "DU/2021/1243"⟩, ⟨0, "DU/2021/1598"⟩, ⟨0, "DU/2004/535"⟩, ⟨33, "DU/1997/939"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/685"⟩, ⟨33, "DU/2020/1896"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_1626
