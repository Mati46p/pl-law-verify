import PlLaw.Ext

/-! DU/2015/1485: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1485
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1990/297" => .uchylony
  | "DU/2000/718" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2013/397" => .uchylony
  | "DU/2014/1327" => .obowiazujacy
  | "DU/2015/1485" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/631" => .uchylony
  | "DU/2020/344" => .uchylony
  | "DU/2021/1491" => .obowiazujacy
  | "DU/2021/2052" => .obowiazujacy
  | "DU/2021/735" => .uchylony
  | "DU/2022/655" => .obowiazujacy
  | "DU/2022/974" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2022/655"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2015/1485"⟩, ⟨1, "DU/2022/655"⟩, ⟨25, "DU/2022/655"⟩, ⟨25, "DU/2022/974"⟩, ⟨28, "DU/2002/1204"⟩, ⟨53, "DU/2021/1491"⟩, ⟨53, "DU/2021/2052"⟩, ⟨53, "DU/1960/168"⟩, ⟨150, "DU/2014/1327"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2019/631"⟩, ⟨28, "DU/2020/344"⟩, ⟨53, "DU/2021/735"⟩, ⟨150, "DU/2013/397"⟩, ⟨150, "DU/1990/297"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1485
