import PlLaw.Ext

/-! DU/2010/617: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2010_617
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1994/83" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2008/730" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2010/619" => .obowiazujacy
  | "DU/2010/620" => .obowiazujacy
  | "DU/2014/1146" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2022/1079" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/2009/1240"⟩, ⟨11, "DU/2018/1668"⟩, ⟨40, "DU/2006/1592"⟩, ⟨59, "DU/1974/141"⟩, ⟨93, "DU/1974/141"⟩, ⟨95, "DU/2018/1668"⟩, ⟨100, "DU/2018/1668"⟩, ⟨111, "DU/2018/1668"⟩, ⟨176, "DU/2018/1668"⟩, ⟨188, "DU/2018/1668"⟩, ⟨190, "DU/2014/1146"⟩, ⟨190, "DU/2022/1079"⟩, ⟨191, "DU/2014/1146"⟩, ⟨204, "DU/2018/1668"⟩, ⟨223, "DU/2018/1668"⟩, ⟨225, "DU/2010/618"⟩, ⟨226, "DU/2010/619"⟩, ⟨228, "DU/2008/730"⟩, ⟨237, "DU/2018/1668"⟩, ⟨247, "DU/2018/1668"⟩, ⟨269, "DU/1960/168"⟩, ⟨297, "DU/2003/535"⟩, ⟨314, "DU/1994/83"⟩, ⟨315, "DU/2018/1668"⟩, ⟨316, "DU/2010/619"⟩, ⟨335, "DU/2009/1240"⟩, ⟨337, "DU/2009/1240"⟩, ⟨339, "DU/2009/1240"⟩, ⟨355, "DU/2018/1668"⟩, ⟨366, "DU/2010/620"⟩, ⟨368, "DU/2025/631"⟩, ⟨371, "DU/2010/620"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2010_617
