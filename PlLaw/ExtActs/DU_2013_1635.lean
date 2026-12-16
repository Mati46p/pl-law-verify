import PlLaw.Ext

/-! DU/2013/1635: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2013_1635
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1991/351" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/2004/1800" => .uchylony
  | "DU/2004/593" => .obowiazujacy
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2007/590" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2022/2705" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | "DU/2024/1222" => .obowiazujacy
  | "DU/2024/731" => .obowiazujacy
  | "DU/2025/637" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/2024/1221"⟩, ⟨63, "DU/1991/351"⟩, ⟨69, "DU/2007/590"⟩, ⟨74, "DU/1997/553"⟩, ⟨84, "DU/2024/731"⟩, ⟨136, "DU/2024/1221"⟩, ⟨137, "DU/1989/163"⟩, ⟨139, "DU/2024/1221"⟩, ⟨195, "DU/2006/1410"⟩, ⟨195, "DU/2022/2705"⟩, ⟨196, "DU/2004/593"⟩, ⟨215, "DU/2004/593"⟩, ⟨237, "DU/2024/1221"⟩, ⟨250, "DU/2006/1410"⟩, ⟨263, "DU/1964/296"⟩, ⟨268, "DU/2008/1570"⟩, ⟨338, "DU/2024/1222"⟩, ⟨341, "DU/2025/637"⟩, ⟨343, "DU/2024/731"⟩, ⟨357, "DU/1991/351"⟩, ⟨359, "DU/2006/1410"⟩, ⟨360, "DU/1990/179"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨358, "DU/2004/1800"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2013_1635
