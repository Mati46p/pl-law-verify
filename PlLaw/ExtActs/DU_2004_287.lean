import PlLaw.Ext

/-! DU/2004/287: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2004_287
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1997/724" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2004/622" => .obowiazujacy
  | "DU/2006/1045" => .obowiazujacy
  | "DU/2006/1225" => .obowiazujacy
  | "DU/2006/127" => .obowiazujacy
  | "DU/2011/1092" => .obowiazujacy
  | "DU/2015/266" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2022/2727" => .obowiazujacy
  | "DU/2023/588" => .obowiazujacy
  | "DU/2025/1795" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨25, "DU/2006/1225"⟩, ⟨41, "DU/2015/266"⟩, ⟨59, "DU/2006/1225"⟩, ⟨77, "DU/2004/622"⟩, ⟨128, "DU/1974/141"⟩, ⟨139, "DU/1974/141"⟩, ⟨149, "DU/1974/141"⟩, ⟨161, "DU/2018/646"⟩, ⟨193, "DU/2006/127"⟩, ⟨273, "DU/1960/168"⟩, ⟨274, "DU/1960/168"⟩, ⟨290, "DU/2016/1947"⟩, ⟨314, "DU/2022/2727"⟩, ⟨357, "DU/1974/141"⟩, ⟨376, "DU/1974/141"⟩, ⟨405, "DU/1974/141"⟩, ⟨419, "DU/2015/266"⟩, ⟨434, "DU/2015/266"⟩, ⟨443, "DU/2015/266"⟩, ⟨490, "DU/2011/1092"⟩, ⟨492, "DU/2011/1092"⟩, ⟨570, "DU/2006/1225"⟩, ⟨591, "DU/2025/1795"⟩, ⟨650, "DU/2025/1795"⟩, ⟨743, "DU/1997/724"⟩, ⟨744, "DU/2006/127"⟩, ⟨745, "DU/2006/127"⟩, ⟨746, "DU/2006/127"⟩, ⟨747, "DU/2006/1045"⟩, ⟨754, "DU/2025/1795"⟩, ⟨773, "DU/2023/588"⟩, ⟨819, "DU/2001/1148"⟩, ⟨830, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2004_287
