import PlLaw.Ext

/-! DU/2021/2490: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_2490
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1989/104" => .obowiazujacy
  | "DU/1991/351" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2002/1674" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/504" => .obowiazujacy
  | "DU/2011/1241" => .obowiazujacy
  | "DU/2014/616" => .obowiazujacy
  | "DU/2023/658" => .obowiazujacy
  | "DU/2024/1692" => .obowiazujacy
  | "DU/2024/1907" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨1, "DU/1989/104"⟩, ⟨6, "DU/1991/351"⟩, ⟨7, "DU/1991/400"⟩, ⟨44, "DU/1974/141"⟩, ⟨57, "DU/1974/141"⟩, ⟨62, "DU/2006/1410"⟩, ⟨64, "DU/2006/1410"⟩, ⟨64, "DU/1991/400"⟩, ⟨68, "DU/1974/141"⟩, ⟨70, "DU/1991/351"⟩, ⟨79, "DU/2014/616"⟩, ⟨80, "DU/2002/1674"⟩, ⟨86, "DU/1991/351"⟩, ⟨89, "DU/2023/658"⟩, ⟨90, "DU/1991/400"⟩, ⟨100, "DU/1991/351"⟩, ⟨101, "DU/2002/1679"⟩, ⟨113, "DU/1998/1118"⟩, ⟨124, "DU/1991/351"⟩, ⟨149, "DU/1960/168"⟩, ⟨168, "DU/1994/214"⟩, ⟨172, "DU/1998/1118"⟩, ⟨178, "DU/1998/1118"⟩, ⟨191, "DU/1997/553"⟩, ⟨193, "DU/1991/400"⟩, ⟨258, "DU/1991/351"⟩, ⟨267, "DU/2009/1240"⟩, ⟨273, "DU/2009/504"⟩, ⟨293, "DU/1989/104"⟩, ⟨298, "DU/1991/351"⟩, ⟨345, "DU/2024/1907"⟩, ⟨346, "DU/2024/1692"⟩, ⟨354, "DU/2011/1241"⟩, ⟨355, "DU/1991/351"⟩, ⟨356, "DU/1994/214"⟩, ⟨357, "DU/1997/348"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_2490
