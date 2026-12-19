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
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/417" => .obowiazujacy
  | "DU/2009/419" => .obowiazujacy
  | "DU/2011/451" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2011/696" => .obowiazujacy
  | "DU/2018/1000" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2019/447" => .obowiazujacy
  | "DU/2023/605" => .obowiazujacy
  | "DU/2025/779" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/152"⟩, ⟨6, "DU/2001/1381"⟩, ⟨41, "DU/2004/2135"⟩, ⟨44, "DU/2009/419"⟩, ⟨45, "DU/2009/417"⟩, ⟨52, "DU/2008/1570"⟩, ⟨52, "DU/2001/1381"⟩, ⟨53, "DU/2011/451"⟩, ⟨57, "DU/2019/447"⟩, ⟨58, "DU/2023/605"⟩, ⟨59, "DU/2023/605"⟩, ⟨63, "DU/2023/605"⟩, ⟨64, "DU/2025/779"⟩, ⟨64, "DU/2023/605"⟩, ⟨97, "DU/2018/1668"⟩, ⟨98, "DU/2011/654"⟩, ⟨105, "DU/2009/1240"⟩, ⟨111, "DU/2001/1381"⟩, ⟨135, "DU/1960/168"⟩, ⟨166, "DU/2009/417"⟩, ⟨188, "DU/1997/152"⟩, ⟨195, "DU/1993/211"⟩, ⟨198, "DU/2018/1000"⟩, ⟨303, "DU/2009/417"⟩, ⟨338, "DU/1960/168"⟩, ⟨403, "DU/2009/1240"⟩, ⟨435, "DU/1998/1118"⟩, ⟨446, "DU/1998/1118"⟩, ⟨496, "DU/1960/168"⟩, ⟨497, "DU/1974/141"⟩, ⟨505, "DU/2011/657"⟩, ⟨540, "DU/2009/417"⟩, ⟨557, "DU/1960/168"⟩, ⟨558, "DU/1974/141"⟩, ⟨599, "DU/1998/1118"⟩, ⟨601, "DU/2004/2135"⟩, ⟨606, "DU/2004/2135"⟩, ⟨608, "DU/2004/2135"⟩, ⟨609, "DU/2001/1381"⟩, ⟨610, "DU/2011/696"⟩, ⟨611, "DU/2004/2135"⟩, ⟨614, "DU/2011/654"⟩, ⟨621, "DU/2011/654"⟩, ⟨732, "DU/2001/1148"⟩, ⟨779, "DU/2025/779"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_605
