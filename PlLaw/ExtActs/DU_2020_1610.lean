import PlLaw.Ext

/-! DU/2020/1610: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_1610
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/351" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/2006/708" => .obowiazujacy
  | "DU/2010/523" => .obowiazujacy
  | "DU/2018/138" => .obowiazujacy
  | "DU/2019/1635" => .obowiazujacy
  | "DU/2019/1921" => .uchylony
  | "DU/2019/2020" => .obowiazujacy
  | "DU/2020/1123" => .uchylony
  | "DU/2020/305" => .uchylony
  | "DU/2020/360" => .uchylony
  | "DU/2020/384" => .uchylony
  | "DU/2020/695" => .obowiazujacy
  | "DU/2020/848" => .uchylony
  | "DU/2020/956" => .obowiazujacy
  | "DU/2020/961" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2020/956"⟩, ⟨0, "DU/1990/179"⟩, ⟨115, "DU/1990/462"⟩, ⟨188, "DU/1991/351"⟩, ⟨199, "DU/1991/400"⟩, ⟨232, "DU/2019/2020"⟩, ⟨232, "DU/2006/708"⟩, ⟨236, "DU/2010/523"⟩, ⟨244, "DU/2020/695"⟩, ⟨244, "DU/2018/138"⟩, ⟨355, "DU/2019/1635"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/360"⟩, ⟨115, "DU/2020/305"⟩, ⟨188, "DU/2020/961"⟩, ⟨199, "DU/2020/1123"⟩, ⟨232, "DU/2019/1921"⟩, ⟨236, "DU/2020/848"⟩, ⟨244, "DU/2020/384"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_1610
