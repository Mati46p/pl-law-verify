import PlLaw.Ext

/-! DU/2011/408: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_408
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/83" => .obowiazujacy
  | "DU/2000/306" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2005/114" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/617" => .obowiazujacy
  | "DU/2011/408" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/2136" => .obowiazujacy
  | "DU/2022/2509" => .uchylony
  | "DU/2023/120" => .uchylony
  | "DU/2023/1270" => .uchylony
  | "DU/2023/1465" => .uchylony
  | "DU/2023/153" => .uchylony
  | "DU/2023/1598" => .obowiazujacy
  | "DU/2023/295" => .obowiazujacy
  | "DU/2023/742" => .uchylony
  | "DU/2023/96" => .uchylony
  | "DU/2024/104" => .uchylony
  | "DU/2024/1089" => .obowiazujacy
  | "DU/2024/1222" => .obowiazujacy
  | "DU/2024/1254" => .obowiazujacy
  | "DU/2024/226" => .uchylony
  | "DU/2024/232" => .obowiazujacy
  | "DU/2024/236" => .uchylony
  | "DU/2024/288" => .obowiazujacy
  | "DU/2024/572" => .uchylony
  | "DU/2024/619" => .obowiazujacy
  | "DU/2024/854" => .obowiazujacy
  | "DU/2024/858" => .obowiazujacy
  | "DU/2024/859" => .obowiazujacy
  | "DU/2024/863" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2024/1089"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2011/408"⟩, ⟨1, "DU/2024/1089"⟩, ⟨23, "DU/2024/1222"⟩, ⟨23, "DU/2018/646"⟩, ⟨39, "DU/2024/878"⟩, ⟨39, "DU/2024/1222"⟩, ⟨39, "DU/1974/141"⟩, ⟨49, "DU/2005/114"⟩, ⟨54, "DU/1974/141"⟩, ⟨55, "DU/2019/2136"⟩, ⟨55, "DU/2000/306"⟩, ⟨116, "DU/2009/1240"⟩, ⟨127, "DU/2018/1668"⟩, ⟨127, "DU/2010/617"⟩, ⟨129, "DU/2009/1240"⟩, ⟨143, "DU/2023/295"⟩, ⟨143, "DU/2023/1598"⟩, ⟨143, "DU/2024/619"⟩, ⟨143, "DU/1994/591"⟩, ⟨156, "DU/2024/288"⟩, ⟨156, "DU/1994/163"⟩, ⟨163, "DU/2024/1222"⟩, ⟨163, "DU/2024/1254"⟩, ⟨163, "DU/1994/83"⟩, ⟨164, "DU/2024/232"⟩, ⟨164, "DU/2024/854"⟩, ⟨164, "DU/2024/858"⟩, ⟨164, "DU/2024/859"⟩, ⟨164, "DU/2024/863"⟩, ⟨164, "DU/1991/350"⟩, ⟨166, "DU/1974/141"⟩, ⟨176, "DU/1994/163"⟩, ⟨178, "DU/1960/168"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/96"⟩, ⟨23, "DU/2024/236"⟩, ⟨39, "DU/2023/1465"⟩, ⟨49, "DU/2024/104"⟩, ⟨116, "DU/2023/1270"⟩, ⟨127, "DU/2023/742"⟩, ⟨127, "DU/2023/153"⟩, ⟨143, "DU/2023/120"⟩, ⟨163, "DU/2022/2509"⟩, ⟨164, "DU/2024/226"⟩, ⟨178, "DU/2024/572"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_408
