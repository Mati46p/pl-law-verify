import PlLaw.Ext

/-! DU/2022/1713: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_1713
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2021/1933" => .uchylony
  | "DU/2022/1079" => .obowiazujacy
  | "DU/2022/1301" => .obowiazujacy
  | "DU/2022/1459" => .obowiazujacy
  | "DU/2022/1488" => .obowiazujacy
  | "DU/2022/1512" => .obowiazujacy
  | "DU/2022/807" => .obowiazujacy
  | "DU/2022/813" => .uchylony
  | "DU/2022/835" => .obowiazujacy
  | "DU/2022/872" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2022/835"⟩, ⟨4, "DU/2022/835"⟩, ⟨4, "DU/2022/1079"⟩, ⟨4, "DU/2022/1301"⟩, ⟨4, "DU/2022/1488"⟩, ⟨4, "DU/2016/1947"⟩, ⟨5, "DU/2022/807"⟩, ⟨5, "DU/2022/872"⟩, ⟨5, "DU/2022/1459"⟩, ⟨5, "DU/2022/1512"⟩, ⟨5, "DU/2016/2259"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨4, "DU/2022/813"⟩, ⟨5, "DU/2021/1933"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_1713
