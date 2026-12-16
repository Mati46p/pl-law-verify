import PlLaw.Ext

/-! DU/2023/605: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_605
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1993/211" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/417" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2011/696" => .obowiazujacy
  | "DU/2018/1000" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2025/779" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨32, "DU/2018/1668"⟩, ⟨33, "DU/2011/654"⟩, ⟨40, "DU/2009/1240"⟩, ⟨46, "DU/2001/1381"⟩, ⟨70, "DU/1960/168"⟩, ⟨101, "DU/2009/417"⟩, ⟨123, "DU/1997/152"⟩, ⟨130, "DU/1993/211"⟩, ⟨133, "DU/2018/1000"⟩, ⟨238, "DU/2009/417"⟩, ⟨273, "DU/1960/168"⟩, ⟨338, "DU/2009/1240"⟩, ⟨370, "DU/1998/1118"⟩, ⟨381, "DU/1998/1118"⟩, ⟨431, "DU/1960/168"⟩, ⟨432, "DU/1974/141"⟩, ⟨440, "DU/2011/657"⟩, ⟨475, "DU/2009/417"⟩, ⟨492, "DU/1960/168"⟩, ⟨493, "DU/1974/141"⟩, ⟨534, "DU/1998/1118"⟩, ⟨536, "DU/2004/2135"⟩, ⟨541, "DU/2004/2135"⟩, ⟨543, "DU/2004/2135"⟩, ⟨544, "DU/2001/1381"⟩, ⟨545, "DU/2011/696"⟩, ⟨546, "DU/2004/2135"⟩, ⟨549, "DU/2011/654"⟩, ⟨556, "DU/2011/654"⟩, ⟨667, "DU/2001/1148"⟩, ⟨714, "DU/2025/779"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_605
