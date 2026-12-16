import PlLaw.Ext

/-! DU/2023/1692: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1692
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2005/1399" => .obowiazujacy
  | "DU/2009/417" => .obowiazujacy
  | "DU/2009/418" => .uchylony
  | "DU/2009/419" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2021/97" => .obowiazujacy
  | "DU/2023/1692" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/1997/557"⟩, ⟨6, "DU/2011/654"⟩, ⟨8, "DU/2021/97"⟩, ⟨9, "DU/2011/654"⟩, ⟨10, "DU/2011/654"⟩, ⟨11, "DU/2004/2135"⟩, ⟨12, "DU/2011/654"⟩, ⟨22, "DU/2011/657"⟩, ⟨159, "DU/2011/654"⟩, ⟨174, "DU/2011/654"⟩, ⟨229, "DU/2011/654"⟩, ⟨312, "DU/2009/417"⟩, ⟨325, "DU/2011/654"⟩, ⟨365, "DU/2000/1037"⟩, ⟨366, "DU/2011/654"⟩, ⟨479, "DU/1974/141"⟩, ⟨483, "DU/2004/2135"⟩, ⟨487, "DU/2023/1692"⟩, ⟨488, "DU/2023/1692"⟩, ⟨489, "DU/2005/1399"⟩, ⟨489, "DU/2011/654"⟩, ⟨489, "DU/2009/417"⟩, ⟨489, "DU/2009/419"⟩, ⟨489, "DU/2023/1692"⟩, ⟨490, "DU/2009/417"⟩, ⟨491, "DU/2011/657"⟩, ⟨531, "DU/2004/2135"⟩, ⟨531, "DU/2009/417"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨527, "DU/2009/418"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1692
