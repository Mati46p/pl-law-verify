import PlLaw.Ext

/-! DU/2023/650: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_650
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2009/417" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2017/2217" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨9, "DU/2017/2217"⟩, ⟨10, "DU/2011/657"⟩, ⟨14, "DU/2017/2217"⟩, ⟨17, "DU/2004/2135"⟩, ⟨21, "DU/2004/2135"⟩, ⟨23, "DU/2011/654"⟩, ⟨24, "DU/2017/2217"⟩, ⟨25, "DU/2004/2135"⟩, ⟨26, "DU/2011/657"⟩, ⟨28, "DU/2004/2135"⟩, ⟨29, "DU/2004/2135"⟩, ⟨30, "DU/2004/2135"⟩, ⟨41, "DU/2011/654"⟩, ⟨46, "DU/2004/2135"⟩, ⟨82, "DU/2011/657"⟩, ⟨82, "DU/2004/2135"⟩, ⟨84, "DU/2011/657"⟩, ⟨84, "DU/2004/2135"⟩, ⟨112, "DU/1960/168"⟩, ⟨122, "DU/1960/168"⟩, ⟨123, "DU/1960/168"⟩, ⟨127, "DU/2004/2135"⟩, ⟨129, "DU/2004/2135"⟩, ⟨162, "DU/2004/2135"⟩, ⟨170, "DU/2011/657"⟩, ⟨184, "DU/2011/657"⟩, ⟨195, "DU/2004/2135"⟩, ⟨197, "DU/2011/657"⟩, ⟨208, "DU/2011/657"⟩, ⟨213, "DU/2011/657"⟩, ⟨215, "DU/2004/2135"⟩, ⟨218, "DU/2011/654"⟩, ⟨223, "DU/2011/657"⟩, ⟨224, "DU/2011/654"⟩, ⟨225, "DU/2011/654"⟩, ⟨227, "DU/2011/657"⟩, ⟨228, "DU/2011/657"⟩, ⟨230, "DU/2004/2135"⟩, ⟨233, "DU/2011/657"⟩, ⟨248, "DU/2004/2135"⟩, ⟨298, "DU/1974/141"⟩, ⟨337, "DU/2011/657"⟩, ⟨343, "DU/2009/417"⟩, ⟨347, "DU/2017/2217"⟩, ⟨353, "DU/2009/417"⟩, ⟨406, "DU/2004/2135"⟩, ⟨406, "DU/2011/657"⟩, ⟨437, "DU/2004/2135"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_650
