import PlLaw.Ext

/-! DU/2011/903: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_903
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1993/34" => .obowiazujacy
  | "DU/1994/83" => .obowiazujacy
  | "DU/2000/271" => .uchylony
  | "DU/2000/718" => .obowiazujacy
  | "DU/2011/903" => .obowiazujacy
  | "DU/2012/1225" => .uchylony
  | "DU/2016/649" => .uchylony
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2022/1722" => .obowiazujacy
  | "DU/2022/2509" => .uchylony
  | "DU/2024/1221" => .obowiazujacy
  | "DU/2024/1222" => .obowiazujacy
  | "DU/2024/1254" => .obowiazujacy
  | "DU/2024/572" => .uchylony
  | "DU/2024/96" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2024/1222"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2011/903"⟩, ⟨1, "DU/2024/1222"⟩, ⟨8, "DU/2024/1221"⟩, ⟨9, "DU/2022/1722"⟩, ⟨9, "DU/2024/96"⟩, ⟨9, "DU/2024/1222"⟩, ⟨9, "DU/1993/34"⟩, ⟨10, "DU/2024/1221"⟩, ⟨12, "DU/2024/1221"⟩, ⟨13, "DU/2024/1221"⟩, ⟨20, "DU/1993/34"⟩, ⟨26, "DU/2024/1222"⟩, ⟨26, "DU/2024/1254"⟩, ⟨26, "DU/1994/83"⟩, ⟨28, "DU/2024/1221"⟩, ⟨39, "DU/2024/1221"⟩, ⟨40, "DU/2024/1221"⟩, ⟨43, "DU/2024/1221"⟩, ⟨52, "DU/2024/1221"⟩, ⟨53, "DU/2024/1221"⟩, ⟨54, "DU/2024/1221"⟩, ⟨67, "DU/1993/34"⟩, ⟨105, "DU/1960/168"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2016/649"⟩, ⟨26, "DU/2022/2509"⟩, ⟨30, "DU/2012/1225"⟩, ⟨30, "DU/2000/271"⟩, ⟨105, "DU/2024/572"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_903
