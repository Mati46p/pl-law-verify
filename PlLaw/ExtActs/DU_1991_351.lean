import PlLaw.Ext

/-! DU/1991/351: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1991_351
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1975/106" => .uchylony
  | "DU/1989/163" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2007/590" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2013/1635" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2021/2490" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | "DU/2024/1907" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨9, "DU/2024/1907"⟩, ⟨41, "DU/1998/1118"⟩, ⟨44, "DU/1991/400"⟩, ⟨45, "DU/2018/1668"⟩, ⟨46, "DU/2009/1240"⟩, ⟨47, "DU/1991/400"⟩, ⟨48, "DU/2010/618"⟩, ⟨66, "DU/1994/414"⟩, ⟨79, "DU/1994/414"⟩, ⟨80, "DU/1994/414"⟩, ⟨82, "DU/1994/414"⟩, ⟨160, "DU/1960/168"⟩, ⟨180, "DU/1991/400"⟩, ⟨182, "DU/1994/414"⟩, ⟨187, "DU/1998/1118"⟩, ⟨277, "DU/1998/1118"⟩, ⟨280, "DU/1991/400"⟩, ⟨281, "DU/2018/1668"⟩, ⟨282, "DU/2009/1240"⟩, ⟨283, "DU/1991/400"⟩, ⟨284, "DU/2010/618"⟩, ⟨340, "DU/1960/168"⟩, ⟨380, "DU/2006/1410"⟩, ⟨396, "DU/2007/590"⟩, ⟨421, "DU/2007/590"⟩, ⟨425, "DU/2013/1635"⟩, ⟨431, "DU/2013/1635"⟩, ⟨456, "DU/2024/1221"⟩, ⟨457, "DU/1989/163"⟩, ⟨563, "DU/1991/400"⟩, ⟨584, "DU/2021/2490"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨607, "DU/1975/106"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1991_351
