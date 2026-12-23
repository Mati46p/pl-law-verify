import PlLaw.Ext

/-! DU/1982/230: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1982_230
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1959/434" => .uchylony
  | "DU/1960/168" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1225" => .obowiazujacy
  | "DU/2009/417" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2015/1916" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2022/24" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨14, "DU/2015/1916"⟩, ⟨29, "DU/2015/1916"⟩, ⟨99, "DU/1960/168"⟩, ⟨100, "DU/1960/168"⟩, ⟨115, "DU/2022/24"⟩, ⟨116, "DU/2022/24"⟩, ⟨117, "DU/2000/1037"⟩, ⟨161, "DU/1966/151"⟩, ⟨168, "DU/1997/926"⟩, ⟨182, "DU/2011/887"⟩, ⟨188, "DU/2004/2135"⟩, ⟨216, "DU/2005/565"⟩, ⟨217, "DU/1960/168"⟩, ⟨218, "DU/1960/168"⟩, ⟨225, "DU/2022/24"⟩, ⟨226, "DU/2022/24"⟩, ⟨301, "DU/1992/86"⟩, ⟨301, "DU/1991/350"⟩, ⟨302, "DU/1997/926"⟩, ⟨354, "DU/1974/141"⟩, ⟨378, "DU/2006/1225"⟩, ⟨379, "DU/2005/565"⟩, ⟨424, "DU/2005/565"⟩, ⟨428, "DU/2011/887"⟩, ⟨429, "DU/2018/646"⟩, ⟨432, "DU/1960/168"⟩, ⟨433, "DU/1960/168"⟩, ⟨439, "DU/2005/565"⟩, ⟨441, "DU/2022/24"⟩, ⟨619, "DU/2009/417"⟩, ⟨639, "DU/1997/555"⟩, ⟨708, "DU/1998/1118"⟩, ⟨711, "DU/1960/168"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨765, "DU/1959/434"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1982_230
