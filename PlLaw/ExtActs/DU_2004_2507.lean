import PlLaw.Ext

/-! DU/2004/2507: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2004_2507
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/210" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1995/713" => .obowiazujacy
  | "DU/2007/1033" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2018/2073" => .obowiazujacy
  | "DU/2019/33" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨42, "DU/2017/1566"⟩, ⟨43, "DU/2007/1033"⟩, ⟨54, "DU/1995/713"⟩, ⟨55, "DU/2019/33"⟩, ⟨132, "DU/1974/141"⟩, ⟨176, "DU/1974/141"⟩, ⟨183, "DU/1991/444"⟩, ⟨187, "DU/1995/713"⟩, ⟨189, "DU/1982/210"⟩, ⟨189, "DU/2018/2073"⟩, ⟨189, "DU/2009/1240"⟩, ⟨242, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2004_2507
