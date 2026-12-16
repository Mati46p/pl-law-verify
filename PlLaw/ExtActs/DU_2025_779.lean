import PlLaw.Ext

/-! DU/2025/779: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2025_779
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/417" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2017/2217" => .obowiazujacy
  | "DU/2023/605" => .obowiazujacy
  | "DU/2025/779" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨7, "DU/2004/2135"⟩, ⟨8, "DU/2017/2217"⟩, ⟨13, "DU/2004/2135"⟩, ⟨17, "DU/2004/2135"⟩, ⟨19, "DU/2011/654"⟩, ⟨20, "DU/2004/2135"⟩, ⟨21, "DU/2004/2135"⟩, ⟨22, "DU/2004/2135"⟩, ⟨23, "DU/2011/657"⟩, ⟨24, "DU/2004/2135"⟩, ⟨25, "DU/2004/2135"⟩, ⟨26, "DU/2004/2135"⟩, ⟨29, "DU/2004/2135"⟩, ⟨31, "DU/2011/654"⟩, ⟨38, "DU/2011/654"⟩, ⟨53, "DU/2011/654"⟩, ⟨81, "DU/2004/2135"⟩, ⟨195, "DU/2011/657"⟩, ⟨199, "DU/2011/657"⟩, ⟨199, "DU/2004/2135"⟩, ⟨259, "DU/1974/141"⟩, ⟨296, "DU/2009/1240"⟩, ⟨307, "DU/2009/417"⟩, ⟨331, "DU/2004/2135"⟩, ⟨334, "DU/2025/779"⟩, ⟨345, "DU/2025/779"⟩, ⟨346, "DU/2025/779"⟩, ⟨347, "DU/2011/657"⟩, ⟨348, "DU/2025/779"⟩, ⟨351, "DU/2025/779"⟩, ⟨354, "DU/2023/605"⟩, ⟨388, "DU/2004/2135"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2025_779
