import PlLaw.Ext

/-! DU/2016/1202: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_1202
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2000/306" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2007/331" => .obowiazujacy
  | "DU/2016/1202" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/1655" => .obowiazujacy
  | "DU/2019/1798" => .obowiazujacy
  | "DU/2019/1885" => .uchylony
  | "DU/2019/2136" => .obowiazujacy
  | "DU/2019/2181" => .uchylony
  | "DU/2019/2217" => .obowiazujacy
  | "DU/2019/623" => .uchylony
  | "DU/2020/1076" => .uchylony
  | "DU/2020/1086" => .obowiazujacy
  | "DU/2020/1320" => .uchylony
  | "DU/2020/1458" => .obowiazujacy
  | "DU/2020/284" => .obowiazujacy
  | "DU/2020/288" => .obowiazujacy
  | "DU/2020/30" => .uchylony
  | "DU/2020/413" => .obowiazujacy
  | "DU/2020/471" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | "DU/2020/65" => .uchylony
  | "DU/2020/735" => .uchylony
  | "DU/2020/782" => .obowiazujacy
  | "DU/2020/875" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2016/1202"⟩, ⟨1, "DU/2019/1655"⟩, ⟨1, "DU/2020/288"⟩, ⟨2, "DU/2019/2217"⟩, ⟨3, "DU/2020/284"⟩, ⟨5, "DU/2019/1655"⟩, ⟨5, "DU/2020/288"⟩, ⟨6, "DU/2019/2217"⟩, ⟨7, "DU/2020/284"⟩, ⟨20, "DU/2020/284"⟩, ⟨20, "DU/2020/875"⟩, ⟨20, "DU/1996/561"⟩, ⟨31, "DU/2019/1798"⟩, ⟨31, "DU/2019/2217"⟩, ⟨31, "DU/2005/1539"⟩, ⟨32, "DU/2016/2259"⟩, ⟨33, "DU/2020/284"⟩, ⟨33, "DU/2020/471"⟩, ⟨33, "DU/2020/782"⟩, ⟨33, "DU/1997/741"⟩, ⟨89, "DU/2020/1086"⟩, ⟨89, "DU/2007/331"⟩, ⟨91, "DU/2016/2259"⟩, ⟨98, "DU/2007/331"⟩, ⟨114, "DU/1974/141"⟩, ⟨129, "DU/2007/331"⟩, ⟨136, "DU/2019/2136"⟩, ⟨136, "DU/2000/306"⟩, ⟨142, "DU/2020/413"⟩, ⟨142, "DU/2020/568"⟩, ⟨142, "DU/2020/1086"⟩, ⟨142, "DU/2020/1458"⟩, ⟨142, "DU/1997/555"⟩, ⟨143, "DU/2000/306"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2019/1885"⟩, ⟨20, "DU/2019/2181"⟩, ⟨31, "DU/2019/623"⟩, ⟨32, "DU/2020/735"⟩, ⟨33, "DU/2020/65"⟩, ⟨89, "DU/2020/1076"⟩, ⟨114, "DU/2020/1320"⟩, ⟨142, "DU/2020/30"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_1202
