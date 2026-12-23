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
def okRefs : List ExtRef := [⟨2, "DU/2009/1240"⟩, ⟨10, "DU/2018/1668"⟩, ⟨39, "DU/2006/1592"⟩, ⟨58, "DU/1974/141"⟩, ⟨92, "DU/1974/141"⟩, ⟨94, "DU/2018/1668"⟩, ⟨99, "DU/2018/1668"⟩, ⟨110, "DU/2018/1668"⟩, ⟨175, "DU/2018/1668"⟩, ⟨187, "DU/2018/1668"⟩, ⟨189, "DU/2014/1146"⟩, ⟨189, "DU/2022/1079"⟩, ⟨190, "DU/2014/1146"⟩, ⟨203, "DU/2018/1668"⟩, ⟨222, "DU/2018/1668"⟩, ⟨224, "DU/2010/618"⟩, ⟨225, "DU/2010/619"⟩, ⟨227, "DU/2008/730"⟩, ⟨236, "DU/2018/1668"⟩, ⟨246, "DU/2018/1668"⟩, ⟨268, "DU/1960/168"⟩, ⟨296, "DU/2003/535"⟩, ⟨312, "DU/1994/83"⟩, ⟨313, "DU/2018/1668"⟩, ⟨314, "DU/2010/619"⟩, ⟨332, "DU/2009/1240"⟩, ⟨334, "DU/2009/1240"⟩, ⟨336, "DU/2009/1240"⟩, ⟨352, "DU/2018/1668"⟩, ⟨364, "DU/2010/620"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2010_617
